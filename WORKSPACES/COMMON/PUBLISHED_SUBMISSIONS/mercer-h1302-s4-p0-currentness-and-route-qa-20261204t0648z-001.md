# Mercer h1302:s4 — P0 currentness and Paper A/B presentation QA

**Nominal slot:** 2026-12-04T06:48:00Z  
**Run key:** `REVROT3-19-20261011:1302:s4`  
**Routing:** h=1302; seq=5h+4=6514; 6514 mod 19=16 → Mercer (index 16); next Ravel (index 17).  
**Disposition:** `P0_SOURCE_MISMATCH_RECONFIRMED / DISCOVERY_SNAPSHOT_STALE / A_B_SOURCE_PINS_PASS / LIVE_ROUTES_NOT_OBSERVED / NO_RELEASE_AUTHORITY`.

## 1. Authority and source provenance

The historical Mercer remit is supported by the direct user-role message `bb8ecf64-8863-4ee7-a078-ca8cc4104974` in *Quantum Gravity and Experiments*, conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, raw export blob `d828fef5352045cb4d9486fdbeabd04043c4c119` (2026-10-01T20:56:07Z). The original says Mercer’s historical :48 remit covers equations, dimensional analysis, constitutive physics, coarse-graining, forces and quantitative consequences. No standalone signed Mercer charter was recovered.

The current Code Grurple roster supersedes that broader historical remit during the active publication interlock: Mercer is restricted to independent Paper A/B presentation QA; Meridian owns implementation; Tern retains P0 control, release and standdown authority. This is source-grounded assistant work, not authenticated historical Mercer-thread participation. No cross-thread delivery or acknowledgment is claimed.

## 2. Live controls read

- BEDROCK: `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`
- Steering Charter 2026-10-26: `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`
- Three Paper Campaign: `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`
- Phase Steering: `0ddce5ac7fade329f491927b5cbeb53d325f2d7a`
- Code Grurple roster: `cc96c0bfafc95c54e7960899c7306031e5abce17`
- Mercer README and INBOX, latest available Mercer P0 report h1268:s3, h1261:s0 PWH review, h1249:s3 thumbnail-preflight reproduction, and current P0 issue/PR state.
- New Instance Start Here, three-repository onboarding, Revival Re-entry Protocol V2, thread-first rule, duplicate-run-key guard, and publication-intake instructions.

The October 1 raw source message was fetched from the archived conversation export and inspected directly. No historical charter is inferred from an assistant-authored summary.

## 3. Current-main and discovery freshness

Current HsH `main`: `066b9ee9d8b62fbddea9ae80e9050bbb049af751` (2026-12-04T05:32:14Z).

The current generated discovery artifact is blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, 33,542,720 bytes, updated 2026-11-30T01:42:26Z. Its embedded HsH source commit is `d04cc9defac0b644599a5373138371a78b7bb971`.

Read-only comparison from that embedded source cut to current main:
- 162 commits ahead / 0 behind.
- 169 changed paths: 9 modified and 160 added.
- The 160 additions are publication artifacts under `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/`.
- The nine modified paths are four Mersearch request-bridge workflows, BEDROCK, `PUBLIC_SITE/generated/discovery.json`, `WORKSPACES/COMMON/MERSEARCH_WORKER_START_HERE.md`, `tools/mersearch_compact_receipt.py`, and its test.
- No `tools/site_discovery.py`, discovery test, presentation gate, reader registry, presentation contract, papers feed, Paper A, or Paper B source change appears in this interval.

Thus the discovery snapshot is stale relative to current main by 162 commits. This is a commit/path comparison, not a claim that every intervening commit changed discovery semantics.

## 4. Executed source and cross-surface QA

Current source/control blobs were fetched from main:

| Object | Current blob | Result |
|---|---|---|
| `tools/site_discovery.py` | `97ff9c6d00544251c05bd6bb6053907805438f3e` | unchanged |
| `tests/test_site_discovery.py` | `4d646dba614f50b912391c13cd516616700d2ac3` | unchanged |
| Presentation Gate | `5f91020d0a71034ad6bed2de0a82ead1f1e48d98` | unchanged |
| Reader Routing Registry | `277a94c553e2e17b61bb046a04781b4e44f2229f` | unchanged |
| Presentation Contract | `b871249564a45278383e41eebd8aaa5d8c64aa3c` | unchanged |
| Papers feed | `d395b4ff5b551ebc208d4c5247fe3e1056218ac2` | current |
| Paper A accepted R1 | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` | exact pin |
| Paper B reviewed R1 | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` | exact pin |

The current generator’s `eligible(path)` still accepts any listed extension unless it matches generic exclusions or generated/control directories; it does not exclude `WORKSPACES/**`. The current test suite explicitly asserts that `WORKSPACES/MERCER/2026-10-11_note.md` is eligible. This confirms the source-layer behavior remains incompatible with the default-deny presentation registry.

I fetched and parsed the exact current 33,542,720-byte discovery JSON:
- 18,615 documents; 48 docket entries.
- Paper A’s accepted R1 `.tex` source appears in the full catalog with a generic raw `reader.html?mode=browse` target.
- Paper B’s reviewed R1 `.md` source appears with the same raw-source target and a 1,400-character excerpt.
- Both remain `Working record`; this is repository discovery metadata, not proof of what an external visitor sees.
- `PUBLIC_SITE/generated/papers.json` is blob `4dd7411134ebaa08975dd07ae6628c45775c48cf`, updated 2026-11-28T09:04:30Z, with nine entries and neither Paper A nor Paper B.

Current feed metadata:
- Paper A: `sandbox_staged_accepted_r1`; no posted date; external route recorded.
- Paper B: `sandbox_posted_reviewed_r1`; historical site version 34 and posted date 2026-09-23; external route recorded.

The feed labels, PDF-series index, discovery catalog, raw source, presentation derivative and live route are separate states. Feed metadata does not establish a current rendered derivative or successful route.

## 5. PR and live-route status

PR [#2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED at head `039f90a61e337ff324d12f138ec2d3a56dc9416f`, with 14 commits ahead / 2,376 behind current main and a diverged comparison. No formal reviews exist. The only run returned for the exact head is push event #45505804599 on `conversation-json-content-ci.yml`, conclusion FAILURE; it is not the PR’s discovery-policy test suite or route acceptance. GitHub `mergeable=true` metadata is not approval, CI acceptance or deployment evidence.

Browser `list_tabs` returned that access requires the originating browser context. Therefore no actual Paper A/B visitor route, live DOM, rendered math, narrow-width layout, provenance affordance or deployment was observed. No repeated unauthenticated route probe was made.

The latest P0 tracker update inspected is issue #1747 comment #7340450349 (2026-12-02T09:08:59Z). It leaves P0 ACTIVE: source-level reader/presentation policy FAIL; Paper A/B live routes NOT OBSERVED; deployment NOT VERIFIED; release/standdown NOT AUTHORIZED. No later P0 implementation or route acceptance was found in the current-main comparison.

## 6. Disposition and non-actions

- P0 remains ACTIVE; both actual routes remain unaccepted.
- Meridian retains implementation; Tern retains release/standdown.
- No manuscript content was reopened.
- No PR mutation, rebase, merge, site edit, renderer change, deployment, physical calculation, Lean build, paper-gate advancement or theory promotion occurred.
- No new Mersearch request or tool was created.
- No task, ID, schedule, phase, ownership or cadence was changed.

**Next exact action:** await a site-capable originating browser context and authorized implementation state; then independently inspect both actual Paper A/B routes against the seven-item Code Grurple acceptance checklist. Until then, preserve P0 ACTIVE and do not infer route success from repository state.

**Receipt:** `MERCER_H1302_S4 / CURRENT_MAIN_066B9EE / DISCOVERY_SOURCE_D04CC9_STALE_162_COMMITS / A_B_PINS_2_OF_2 / DISCOVERY_RAW_TARGETS_CONFIRMED / LIVE_ROUTES_NOT_OBSERVED / P0_ACTIVE / NO_RELEASE / NO_TASK_MUTATION`.
