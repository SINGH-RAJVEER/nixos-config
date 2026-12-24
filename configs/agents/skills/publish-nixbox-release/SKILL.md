---
name: publish-nixbox-release
description: End-to-end release workflow for publishing a new nixbox version to crates.io. Use when Codex is asked to cut, prepare, bump, verify, commit, or publish a nixbox release; always bump the version, commit all intended uncommitted release changes, publish every crate in dependency order, verify crates.io shows the new version, and switch back to dev afterward.
---

# Publish Nixbox Release

## Release Rules

- Always release from `master` after merging from `dev`.
- Preserve repository attribution policy: do not mention AI assistants, generated-by footers, or AI co-author trailers in commits, PRs, issues, docs, or generated repository history.
- Use Bash explicitly for commands in this repository:

```bash
bash -lc '<command>'
```

## Workflow

Every invocation of this skill should run the full release flow unless the user explicitly asks to stop before a named step.

1. Confirm the intended new version when it is ambiguous. If the user asks to publish the next version without naming one, bump the current patch version.
2. Start from `dev`, merge `dev` into `master`, and check out `master`.
3. Always bump `[workspace.package] version` in the root `Cargo.toml`; do not publish a release without a version bump.
4. Update every inter-crate dependency version to the same release version:
   - `crates/nixbox/Cargo.toml`: `nixbox-tui`, `nixbox-nix`, `nixbox-config`
   - `crates/nixbox-tui/Cargo.toml`: `nixbox-nix`, `nixbox-config`
5. Run the verification build and let it update `Cargo.lock`:

```bash
bash -lc 'cargo build --workspace'
```

6. Commit all uncommitted changes intended for the release, including the version bump, lockfile updates, and any pending fixes the user asked to include.
7. Publish every crate in dependency order, waiting for each crate to become available before publishing dependents:

```bash
bash -lc 'cargo publish -p nixbox-config'
bash -lc 'cargo publish -p nixbox-nix'
bash -lc 'cargo publish -p nixbox-tui'
bash -lc 'cargo publish -p nixbox'
```

8. If crates.io returns a transient server/indexing error, retry the same publish once the previous dependency is available. Do not change versions for transient registry failures.
9. Verify crates.io sees the new versions:

```bash
bash -lc 'cargo search nixbox --limit 5'
bash -lc 'cargo info nixbox'
```

10. After publishing and verification complete, always switch back to `dev`:

```bash
bash -lc 'git switch dev'
```

## Guardrails

- If the worktree is dirty, inspect changes before editing or committing. Do not revert user changes.
- Do not publish from `dev` or another feature branch.
- Do not skip the inter-crate version bumps; publish order depends on leaf crates being available first.
- Do not stop after committing the release bump when the user asked to publish; continue through `cargo publish`, crates.io verification, and switching back to `dev`.
- If `cargo publish` fails because crates.io has not indexed a just-published dependency yet, wait and retry the dependent crate rather than changing versions.
