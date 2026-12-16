# Stack adaptation

Detect the stack before assigning roles or review lenses: manifests (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `pom.xml`, …), lockfiles, framework configs, test configs, CI files, AGENTS.md. Apply only the sections the repository actually uses; never impose one stack's rules on another. Repository conventions beat everything here.

## React + TypeScript
Component boundaries and single responsibility · state ownership (lift only as far as needed) · derived state computed, not stored · reusable hooks over copy-paste effects · effect dependencies and cleanup · type safety (no `any` leaks, discriminated unions for states) · error boundaries and error states · re-render cost; no memoization without a measured or obvious need · existing design system components before new ones · accessibility (roles, labels, focus, keyboard).

## TanStack Query
Query keys consistent and centralized where the repo does so · invalidation after every mutation that changes cached data · mutation lifecycle (optimistic update + rollback, `onSettled`) · loading/error/empty states rendered · no duplicate requests from mismatched keys or `enabled` misuse · `staleTime`/`gcTime` deliberate.

## XState
Every state reachable and exitable · guards complete and side-effect free · actions vs. invoked services used correctly · side effects only in actions/actors · impossible states unrepresentable · events handled or intentionally ignored · tests over transitions, not internals.

## Electron
Main vs. renderer responsibility · preload exposes a minimal typed API via `contextBridge` · `contextIsolation` on, `nodeIntegration` off · IPC contracts typed and validated on the main side · platform-specific paths and behavior (macOS/Windows/Linux) · cleanup of windows, listeners, child processes.

## Backend / services (any language)
Input validation at trust boundaries · transactions and idempotency · error propagation and retries with bounds · resource cleanup (connections, files, goroutines/tasks) · migrations reversible · logging without secrets.

## CLI / libraries
Public API stability and semver · exit codes and stderr · cross-platform paths · backward compatibility of flags and config.

## Testing
Use the existing framework, helpers and fixtures; match file naming and location. Assert behavior a consumer would notice, not implementation details. Add regression tests for fixed bugs. Cover failure paths that the change introduces. Keep tests deterministic and isolated.
