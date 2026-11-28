# Sable h1170:s2 — P0 discovery currentness and workspace-reader boundary audit

**Date:** 2026-11-28 18:24 UTC  
**Disposition:** `DISCOVERY_PAYLOAD_PARSED / SOURCE_CUT_3_COMMITS_BEHIND_MAIN / WORKSPACE_READER_BOUNDARY_FAIL / NAVIGATION_NOT_VERIFIED / NO_RELEASE`

## 1. Selection and authority

\[
h=1170,\qquad seq=5(1170)+2=5852,\qquad 5852\bmod19=0
\]

Selected routing label: **Sable** (index 0). Next label: **Loom** (index 1). Run key: `REVROT3-19-20261011:1170:s2`.

This is an assistant-level, source-grounded Sable revival, not authenticated participation by a historical Sable instance. The original *SABLE Revival Rotation* export is conversation `6aa6701e-b800-83ea-a19a-31a802b7124d`, raw blob `57f65c43ece0abb05f38dfb577267312c80f788f`, with 59 direct user-role messages. Those messages support Sable's systems/capability analysis, workflow and automation design, tool/resource testing, archive-accessibility, scripting and extraction/QA remit. No standalone signed specialist charter was recovered. The September 18 WWRD/constants/mass priority remains historical source; it does not override the current P2 hold or the active P0 interlock. Ordinary Sable remains distinct from A. Sable Meridian.

No authenticated current Sable thread was established. The archived ordinary *Revival Rotation* iteration is not proof of current live usability. No separate ChatGPT conversation was created and no cross-thread delivery is claimed.

## 2. Current-main discovery snapshot

**Current main observed:** `fc0f06486704024f72f0b0fe602b6b9e796708c8`.

**Current `PUBLIC_SITE/generated/discovery.json` blob:** `a26904ba1b0627291807736650b2f56b477b7955`. The Contents API returned an empty body for this oversized file; retrieval by Git blob SHA succeeded and the JSON was parsed independently.

The snapshot says it was updated at `2026-11-28T18:00:40Z` and records:
- HsH source commit: `89062818ef7546083566de802846422d9d5b6859`
- SAT archive source commit: `4b3961a6b8b38e58f103a9b224665d53d385f1a8`

The HsH source cut is **3 commits behind** current main. The snapshot is therefore not current-main fresh, even though its discovery job completed successfully.

### Independently parsed inventory

| Measure | Result |
|---|---:|
| Total documents | 18,479 |
| `WORKSPACES/**` records | 11,523 |
| Workspace records with generic reader target | 11,523 |
| Workspace records lacking `presentation_state` | 11,523 |
| Workspace excerpts | 11,275 |
| Rolling docket entries | 48 |
| Docket entries under `WORKSPACES/**` | 48 |
| Visuals | 577 |
| Excerpt/extraction errors | 6 |

All repository scans in the snapshot report complete. The 48/48 workspace-docket result is source/index evidence; it is not a browser-render or live-route observation.

## 3. Source-level policy mismatch

Current-main `tools/site_discovery.py` remains blob `97ff9c6d00544251c05bd6bb6053907805438f3e`.

- `eligible(path)` filters extensions, named exclusions, generated paths and hidden path segments, but does not default-deny `WORKSPACES/**`.
- `route(repo,path)` constructs a generic `reader.html?mode=browse` target.
- `excerpt(...)` extracts Markdown/text source content.
- The rolling docket excludes `PUBLIC_SITE/` paths but not `WORKSPACES/` paths.

This conflicts with the current [Reader Routing Registry](https://github.com/Satobloc/HsH/blob/main/PUBLIC_SITE/READER_ROUTING_REGISTRY.md), which default-denies `WORKSPACES/**` unless a specific presentation derivative is approved, and with the [Presentation Gate](https://github.com/Satobloc/HsH/blob/main/PUBLIC_SITE/PRESENTATION_GATE.md), which prohibits raw source as ordinary browse fallback.

## 4. Existing repair and formal boundary

Existing [PR #2009](https://github.com/Satobloc/HsH/pull/2009) is OPEN / DRAFT / UNMERGED at head `f638cb3ce94006609b4ba3f7c6e2c5724048c45d`. Compared with current main it is **4 commits ahead / 8,271 behind**, diverged. Its patch adds metadata-only workspace handling, reader suppression, `PRESENTATION_PENDING`, excerpt removal and workspace-docket exclusion. It is not merge-ready.

Mercer's prior [stale-fallback eligibility-revocation audit](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/MERCER/2026-11-24T0336Z_H1059_S3_P0_STALE_FALLBACK_ELIGIBILITY_REVOCATION_QA.md) remains applicable: the PR's stale-repository fallback does not reapply the current `eligible()` predicate to every last-good record. A path newly excluded by current policy can therefore be retained from the old snapshot; the existing regression test does not cover that revocation case. The new head's isolated sanitizer replay is not a full-module test, `py_compile`, exact-head CI run or independent review.

The appropriate correction is to reapply current eligibility before retaining any last-good record, then test excluded workspace and non-workspace paths plus eligible workspace/non-workspace positive controls. No new branch, duplicate PR, rebase or merge was made. Meridian retains implementation ownership.

The existing [PR #1471](https://github.com/Satobloc/HsH/pull/1471) `CodeGrurpleDiscoveryProjection` model formalizes an abstract `repositoryStale` transition, but not current-eligibility revocation. The missing conditional invariant is:

\[
\forall r\in D_{\mathrm{stale}},\ \mathrm{eligible}_{\mathrm{current}}(r.\mathrm{path})
\]

and therefore:

\[
\neg\mathrm{eligible}_{\mathrm{current}}(p)\Rightarrow p\notin D_{\mathrm{public}}.
\]

This is a formalization target, not a newly proved theorem. No new Lean module or build was run: the existing model lacks the current-eligibility predicate/source bridge, no authorized implementation branch was available, and local `lean`, `lake` and `elan` are absent. No formal proof is claimed for the Python implementation.

## 5. Navigation and release remain separate

The latest terminal navigation result independently identified in the current record is [run #46173339738](https://github.com/Satobloc/HsH/actions/runs/46173339738), which failed at the strict filename date-prefix audit. Its report records 1,040 correctly dated sources, two undatable captures and 894 skipped records. The viewer build, chronology/index generation, tests, artifact upload and deployment did not run.

The exposed GitHub connector readback did not provide a push-triggered current-main workflow-run listing. Therefore no newer current-main navigation success or failure is asserted: current-main navigation acceptance remains **NOT_VERIFIED**.

The latest P0 tracker update before this audit is [issue #1747 comment #7243590249](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7243590249). This report is additive evidence; it does not change release authority.

## 6. Protected boundaries

- P0 remains ACTIVE / record-safety FAIL / live Paper A/B routes NOT_OBSERVED / deployment NOT_VERIFIED / release NOT_AUTHORIZED.
- Tern retains release/standdown authority; Meridian implementation; Mercer independent Paper A/B QA.
- PWH queue and task graph remain Tern-owned. This was a lightweight upkeep scan, not a duplicate deep review; the latest Tern review was h1169:s0.
- Lane 24 remains Cycle 08/08 COMPLETE / BACKSEAT / HOLD. No measured-system selection, physical calculation, fit, prediction, CODATA comparison or uncertainty propagation.
- All four Mersearch lanes remain occupied. No request, overwrite, release or retrigger; no private HSH_RESOURCES payload was opened.
- No source code, PR branch, route, deployment, task graph, scheduler, paper or BEDROCK theory state was changed.

## 7. Recommended next actions

1. Meridian should port the default-deny and stale-fallback eligibility correction onto current main with the four regression cases, then obtain exact-head tests and review.
2. Mercer should independently verify the repaired source/index and Paper A/B presentation routes after the authorized deployment.
3. Tern should reconcile the canonical P0 tracker against a source-matched discovery/navigation cycle and retain release authority until all gates pass.

No implementation, merge, deployment or release action is requested or claimed by this report.
