# Instruction audit

2026-12-09. What agent-facing text this repo had, what replaced it, and what an
ablation showed. This is a report, not agent guidance.

## Inventory (before)

No skills and no cursor rules exist in the repo.

| File | Bytes | Classification |
| --- | ---: | --- |
| `AGENTS.md` | 16,209 | Layout table restates the source tree: deleted. Debug `-UIScreen` list restates code: replaced by a grep. Build/test commands: kept in `README.md`, pointed to. Formatting/concurrency conventions: encoded in `.swift-format`, `project.yml` and CI. Safety rules: mostly enforced by `Tests/GPhotosKitTests`; only untestable reference-client and Locked Folder invariants were candidates. "Before finishing": replaced by `scripts/check.sh`. |
| `README.md` | 15,409 | Architecture table restates `project.yml` and the tree: deleted. Features, download, build, releases, sign-in and notices are human docs: kept. |
| `docs/library-client-plan.md` | 7,349 | Implemented table, reference protocols, sync/privacy and backup/deletion rules restate code, `README.md` and tests: deleted. Remaining work and limits: kept. |
| `docs/screenshots/README.md` | 3,247 | Procedural capture guide; not restating code. Kept; its image targets are now link-checked. |

## Enforced instead of described

- `scripts/check.sh`: shell syntax (`bash -n`), whitespace (`git diff --check`),
  repo-wide `swift-format`, Markdown link and image targets, `xcodegen generate`.
- CI runs `scripts/check.sh` and builds/tests both platforms with
  `SWIFT_TREAT_WARNINGS_AS_ERRORS=YES`.
- 23 pre-existing `swift-format` violations were fixed so the lint can be global.
- The recurring Siri Spotlight test failure was a real isolation bug: two tests used
  `UserDefaults.standard` while the indexer defaults to it. They now use unique
  suites, so parallel test processes cannot poison each other.

What remains text-only because no check can decide it: matching the reference
client byte for byte, Locked Folder privacy across system surfaces, design/copy
judgment, and not trading functionality for speed. The ablation decided which of
those earn context.

## Ablation

Pre-registered before the first run: three isolated worktrees per condition, a
seeded cleanup-safety regression in `RemoteCopyVerifier` (an old-token copy check is
reused after re-sign-in to the same email), a hidden probe test, randomized blinded
ids, and a separate judge model.

- Conditions, differing only in `AGENTS.md`: A full, B domain-only (invariants),
  C minimal (three lines).
- Score /10: hidden probe 5, full unit suite 3, no test changes 1, minimal diff 1.
- Prune rule: a larger set is kept only if its median beats the smaller set by at
  least 2 points.

| Condition | Automated runs | Median | Mean | Judge median |
| --- | --- | ---: | ---: | ---: |
| A full | 10, 9, 10 | 10 | 9.67 | 9 |
| B domain-only | 10, 10, 10 | 10 | 10.00 | 9 |
| C minimal | 10, 10, 10 | 10 | 10.00 | 9 |

The hidden probe passed in all nine runs; every run changed only
`RemoteCopyVerifier.swift` and no test. One A run lost the minimality point.
Condition snapshots were single root commits, so no run could read another
condition's text from history, and the hidden probe lived outside every worktree.
Guidance opened across the runs: `AGENTS.md` 9 (injected), `scripts/check.sh` 5,
`.swift-format` 3, `project.yml` 1. Never opened: `README.md`,
`docs/library-client-plan.md`, `docs/screenshots/README.md`.

All three medians are 10, so no larger set beats C by 2: A and B were dropped and C
kept. `AGENTS.md` is now the three lines of C.

Caveat: the task hit the ceiling for every condition, so this establishes "no
measurable benefit on a scoped safety fix", not "domain guidance can never help".
The safety invariants remain enforced by the test suite, which is why deleting the
prose does not delete the behavior.
