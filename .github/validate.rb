# frozen_string_literal: true

# Repository checks only. This file is not part of the installed plugin.
require 'json'
require 'open3'
require 'tmpdir'
require 'yaml'

ROOT = File.expand_path('..', __dir__)
CATALOG = '.omp-plugin/marketplace.json'
MANIFEST = 'omp/.omp-plugin/plugin.json'
SKILLS = %w[team team-brainstorm team-research team-implement team-review].freeze
AGENTS = %w[architect implementer researcher tester].freeze
REPORTS = {
  'implementer' => 'team-implement/references/implementation.schema.json',
  'tester' => 'team-implement/references/test.schema.json',
  'researcher' => 'team-research/references/research.schema.json'
}.freeze

def check(condition, message)
  abort message unless condition
end

def catalog_entry(text)
  catalog = JSON.parse(text)
  plugins = catalog.fetch('plugins').select { |p| p['name'] == 'team-skills' }
  check(catalog['name'] == 'maoryadin' && plugins.size == 1, 'Expected exactly one team-skills@maoryadin')
  plugins.first
end

def check_release
  plugin = catalog_entry(File.read(CATALOG))
  manifest = JSON.parse(File.read(MANIFEST))
  version = plugin.fetch('version')
  check(plugin['source'] == './omp' && plugin['name'] == manifest['name'], 'Unexpected OMP plugin name or source')
  check(version == manifest['version'] && version.match?(/\A(?:0|[1-9]\d*)(?:\.(?:0|[1-9]\d*)){2}\z/),
        'Both manifests must declare the same MAJOR.MINOR.PATCH version')

  base = ENV.fetch('BASE_SHA', '')
  unless base.empty? || base == '0' * 40
    check(base.match?(/\A[0-9a-f]{40}\z/), 'Invalid BASE_SHA')
    previous, status = Open3.capture2('git', 'show', "#{base}:#{CATALOG}")
    check(status.success?, 'Cannot read the base marketplace catalog')
    old = catalog_entry(previous)
    unchanged = system('git', 'diff', '--quiet', base, '--', 'omp/')
    check([0, 1].include?($?.exitstatus), 'Cannot compare the base package')
    if !unchanged || plugin != old
      check(Gem::Version.new(version) > Gem::Version.new(old.fetch('version')),
            "OMP package changed: bump both versions above #{old['version']}")
    end
  end
  version
end

def frontmatter(path, name)
  match = File.read(path).match(/\A---\r?\n(.+?)^---\r?\n(.+)\z/m)
  check(match && !match[2].strip.empty?, "#{path}: missing frontmatter or instructions")
  data = YAML.safe_load(match[1])
  check(name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) && data.fetch('name') == name, "#{path}: invalid name")
  check(data['description'].is_a?(String) && !data['description'].strip.empty?, "#{path}: missing description")
  data
end

def check_resources
  skills = Dir.children('omp/skills').sort
  agents = Dir.glob('omp/agents/*.md').map { |f| File.basename(f, '.md') }.sort
  check((SKILLS - skills).empty? && (AGENTS - agents).empty?, 'A public skill or agent is missing')
  skills.each do |name|
    path = "omp/skills/#{name}/SKILL.md"
    check(frontmatter(path, name)['disable-model-invocation'] == true, "#{path}: must be manual-only")
  end
  config = YAML.safe_load(File.read('omp/config.example.yml'))
  aliases = config.fetch('modelRoles')
  agents.each do |name|
    data = frontmatter("omp/agents/#{name}.md", name)
    role = data.fetch('model').delete_prefix('@')
    check(data['model'] == "@#{role}" && aliases.key?(role), "#{name}: missing example role alias")
    next unless data.key?('output') || REPORTS.key?(name)

    schema = JSON.parse(File.read("omp/skills/#{REPORTS.fetch(name)}"))
    check(data['output'] == schema, "#{name}: output and reference schema differ")
  end
  Dir.glob('omp/skills/**/*.schema.json').each do |path|
    schema = JSON.parse(File.read(path))
    check(schema['type'] == 'object' && schema['additionalProperties'] == false &&
          schema.fetch('required').sort == schema.fetch('properties').keys.sort, "#{path}: invalid report contract")
  end
  [skills, agents]
end

def smoke_test(version, skills, agents)
  Dir.mktmpdir('omp-validate-') do |home|
    home = File.realpath(home)
    env = { 'HOME' => home, 'PATH' => ENV.fetch('PATH'), 'OMP_PROFILE' => 'default',
            'PI_CODING_AGENT_DIR' => "#{home}/.omp/agent", 'LANG' => 'en_US.UTF-8' }
    omp = lambda do |*args|
      out, err, status = Open3.capture3(env, 'omp', *args, chdir: home, unsetenv_others: true)
      check(status.success?, "omp #{args.join(' ')} failed: #{err}\n#{out}")
      out.strip
    end
    check(omp.call('config', 'path') == env['PI_CODING_AGENT_DIR'], 'Refusing to use a non-test profile')
    omp.call('plugin', 'marketplace', 'add', ROOT)
    omp.call('plugin', 'install', 'team-skills@maoryadin')
    installed = JSON.parse(omp.call('plugin', 'list', '--json')).fetch('marketplace').fetch(0)
    entry = installed.fetch('entries').fetch(0)
    check(entry['scope'] == 'user' && entry['version'] == version, 'Wrong installed scope or version')
    listing = JSON.parse(omp.call('skill', 'list', '--json'))
    check(listing['warnings'].empty?, listing['warnings'].inspect)
    names = listing.fetch('skills').map do |s|
      path = File.join(entry.fetch('installPath'), 'skills', s.fetch('name'), 'SKILL.md')
      check(s['hide'] && s['filePath'] == path, "Unexpected discovery path or visibility: #{s['name']}")
      s['name']
    end
    check(names.sort == skills, 'Discovered names differ from packaged skills')
    roster = omp.call('render-system', '--tool', 'task')
    agents.each { |name| check(roster.include?("`#{name}` ("), "Agent not discovered: #{name}") }
    links = Dir.glob('omp/{skills,agents}/**/*.md').flat_map do |path|
      File.read(path).scan(%r{skill://[a-z0-9-]+(?:/[\w./-]+)?})
    end
    links.uniq.each do |uri|
      relative = uri.delete_prefix('skill://')
      relative += '/SKILL.md' unless relative.include?('/')
      target = File.join(entry['installPath'], 'skills', relative)
      check(omp.call('read', uri).include?(target), "Unresolved resource: #{uri}")
    end
    puts "OMP #{version}: #{names.size} skills, #{agents.size} agents, #{links.uniq.size} distinct resource links OK"
  end
end

Dir.chdir(ROOT) do
  version = check_release
  skills, agents = check_resources
  smoke_test(version, skills, agents)
end
