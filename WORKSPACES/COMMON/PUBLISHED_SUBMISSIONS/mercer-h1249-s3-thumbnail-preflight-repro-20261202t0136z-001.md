# Workshop Relay :36 — h1249:s3 | Mercer

**Nominal slot:** 2026-12-02T01:36:00Z  
**Run key:** `REVROT3-19-20261011:1249:s3`  
**Selection:** `h=1249`; `seq=5h+3=6248`; `6248 mod 19=16` → Mercer (index 16); next Ravel (index 17).  
**Disposition:** `SOURCE_MATCHED_PREFLIGHT_REPRODUCTION / CANDIDATE_GUARD_PASS / P0_ACTIVE / NO_ROUTE_OBSERVATION / NO_CODE_MUTATION`.

## 1. Authority and source boundary

Read the live HsH BEDROCK (blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter 2026-10-26 (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here, three-repository onboarding, Revival Rotation V3/V4, thread-first rule, duplicate-run-key guard, current task graph, current main, P0 tracker, Mercer README/CONTINUITY/TRIAL_CHECKPOINT/INBOX, and adjacent receipts.

Mercer's historical direct source is the October 1, 2026 user-role message `bb8ecf64-8863-4ee7-a078-ca8cc4104974` in conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, raw export blob `d828fef5352045cb4d9486fdbeabd04043c4c119`. It assigns the historical equations, dimensional-analysis, constitutive-physics, coarse-graining, forces and quantitative-consequences remit, with source/invention separation and no target-fitting. No standalone signed specialist charter was recovered.

The current Code Grurple roster overrides that historical remit for this activation: Mercer performs independent Paper A/B presentation QA only; Meridian owns implementation; Tern owns P0 coordination/release/standdown. This is assistant-level source-grounded work, not authenticated Mercer-thread participation. No cross-thread delivery or acknowledgment is claimed.

## 2. Current-main and P0 source reconciliation

Pre-publication HsH `main`: `94c8f397e08c5057e969b736ff858e76da35bc23`.

Compared with the previous P0 snapshot head `0ea24467ca2b4ebfdb1189ddc1289d727304edcc`, current main is one commit ahead, zero behind, with exactly one changed path: the added Tern Review-MIND PWH report under `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/`. No P0 source, feed, renderer, route, deployment or control path changed in that interval.

The seven text-bearing P0 source/control identities were fetched from current main and match their established pins:

| Object | Current blob |
|---|---|
| Discovery generator `tools/site_discovery.py` | `97ff9c6d00544251c05bd6bb6053907805438f3e` |
| Presentation Gate | `5f91020d0a71034ad6bed2de0a82ead1f1e48d98` |
| Reader Routing Registry | `277a94c553e2e17b61bb046a04781b4e44f2229f` |
| Presentation Contract | `b871249564a45278383e41eebd8aaa5d8c64aa3c` |
| Papers feed | `d395b4ff5b551ebc208d4c5247fe3e1056218ac2` |
| Paper A accepted R1 | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` |
| Paper B reviewed R1 | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` |

The current feed still binds Paper A and Paper B to those exact R1 source blobs. Both have `site_display=sandbox_manuscript`. Paper A remains `sandbox_staged_accepted_r1`, with no posted date or website URL. Paper B remains `sandbox_posted_reviewed_r1`, with legacy route URL, historical site version 34 and posted-date metadata 2026-09-23. Those fields are not live-route or current-deployment evidence.

`PUBLIC_SITE/generated/papers.json` remains blob `4dd7411134ebaa08975dd07ae6628c45775c48cf`, updated 2026-11-28T09:04:30Z; it contains nine entries and neither Paper A nor Paper B. This is PDF-series index evidence, not a live route test.

The current main generator remains the unpatched source-layer behavior: `eligible()` does not exclude `WORKSPACES/**`; each eligible record receives a generic raw `reader.html?mode=browse` target; and the rolling docket excludes `PUBLIC_SITE/**` but not `WORKSPACES/**`. Source-level reader/presentation policy therefore remains FAIL.

**P0 disposition:** Paper A/B live routes `NOT_OBSERVED`; deployment `NOT_VERIFIED`; release/standdown `NOT_AUTHORIZED`. Browser `list_tabs` failed because this runtime lacks the originating browser context. The prior unauthenticated web-open result recorded in issue #2935 was not repeated; no route/deployment source changed since that observation.

## 3. Executed regression reproduction for existing issue #2935

PR [#2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED at head `039f90a61e337ff324d12f138ec2d3a56dc9416f`, base `bb65b9a128589096004cda0096c7aa3169df5431`. It is 14 commits ahead and 2,299 behind current main, diverged; no formal reviews and no exact-head Actions workflow runs were returned. GitHub's `mergeable=true` metadata is not review, CI, integration or release acceptance.

The exact PR-head source blob is `b75f69d9ce52045d01b3d6030faf75462ccdee2e`; the test blob is `c20a2c744a33673078b4760240049351f499fab0`. Existing issue [#2935](https://github.com/Satobloc/HsH/issues/2935) identified that `validate_thumbnail_inventory()` checks referenced thumbnails but does not enumerate unreferenced hash-named symlinks before `discovery.json` is atomically replaced. `prune_generated_thumbnails()` detects such a symlink only after the manifest replacement.

I executed an isolated source-matched control-flow harness using the exact relevant function bodies from that PR-head source blob. This is a minimal reproduction, not execution of the full module or its complete test suite.

**Baseline reproduction:**
- An unreferenced 40-hex-name `.jpg` symlink was present in `thumbnails/`.
- `validate_thumbnail_inventory()` returned `{'referenced': 0, 'files_present': 0}`.
- The new manifest was atomically written.
- The later prune step raised `Refusing symlinked generated thumbnail`.
- `last_good_manifest_preserved=False`; the manifest now contained the new generation.

Thus the existing #2935 control-flow finding is reproduced in the source-matched harness. This is a generator-inventory atomicity defect, not evidence of a live visitor incident.

**Candidate preflight guard test:**
I tested an isolated candidate guard that enumerates the generated thumbnail directory before manifest replacement and rejects every hash-named symlink at preflight. With the same fixture, preflight raised before the atomic write and `last_good_manifest_preserved=True`.

The candidate guard was tested only in the isolated harness. No PR code, test file, branch, issue body or repository source was changed. No full-module unittest, `py_compile`, Actions run or deployment was performed.

**Recommended bounded implementation for Meridian:** add the hash-named symlink enumeration to preflight and add a regression asserting byte-for-byte preservation of the prior `discovery.json` when an unreferenced hash-named symlink exists. Continue pruning ordinary unreferenced regular generated JPEGs only after a successful manifest commit. Keep the existing `#2935` issue as the canonical defect record; this report adds execution evidence rather than a second defect.

## 4. Campaign and protected boundaries

- P0 Code Grurple: ACTIVE; Tern retains release/standdown authority.
- P1 cognition: OVERDUE / FROZEN / NOT READY / ORSON-OWNED.
- P2 measured-system paper: HOLD; no qualifying measured system/data package admitted.
- P3 full-theory paper: INCOMPLETE.

The FIE cadence has a source conflict: Aster's current-work pointer says last full review November 20 / next December 4, while recent Mercer/Tern receipts say November 24 / next December 8. Both reported last-review dates are fewer than 14 days before this run, so no rereview was triggered. Preserve the conflict for Tern to reconcile; do not silently select a due date. The unrelated-source break was completed November 28 and was not repeated.

The task graph remains `ACTIVE_SEED`, updated November 25: 18 records versus declared `branch_count=16`; the discrepancy remains unresolved, not a proven graph defect. All four Mersearch request lanes remain occupied; none was changed or retriggered.

No physical system, measured dataset, provenance package, units, uncertainty, calibration, holdout, prediction, fit or falsification threshold was introduced. No new Lean theorem was needed for this Python filesystem/control-flow finding. No SAT-O or Blockwave equation was copied or changed. No manuscript, feed, renderer, site, deployment, PR, branch, task graph, scheduler prompt or theory status was changed.

## 5. Scheduler and successor

The existing :36 task remains enabled and unchanged:

- Task ID: `6a9f52b69ec08191b0a2ba24a074f781`.
- Exact saved VEVENT: `DTSTART;TZID=America/New_York:20261001T143600` / `RRULE:FREQ=HOURLY`.
- Phase: :36 Worldtube.
- Thread mode: `existing_chat`.

At final readback, run `db674252-5e20-8328-a78a-3e693aec78ef` was `in_progress`, scheduled 2026-12-02T01:36:00Z, started 2026-12-02T01:36:16.837265Z, with `completed_at=null` and `chat_ref=null`. The cached `latest_result` belongs to the earlier h1247:s3 run `c5db9dee-8eb0-8328-8484-f7f364d75115`, created before this run; it is not attributable to h1249:s3.

Next routing label: **Ravel**. No authenticated Ravel thread, direct delivery, inbox write, acknowledgment or ownership transfer is claimed.

No task, ID, enabled state, prompt, phase or recurrence was changed. No sixth task was created. No signet or conversation rename occurred.

---

### Tocktick

**TICK**
- Recovered Mercer's actual historical direct-user assignment and applied the current P0 QA override.
- Reconciled current main against the previous P0 snapshot and rechecked all seven text-bearing source/control pins.
- Confirmed the current discovery generator still exposes workspace reader targets at source level.
- Executed a source-matched reproduction of the existing #2935 thumbnail-preflight atomicity defect.
- Tested a candidate preflight guard in an isolated harness; the prior manifest remained unchanged.
- Preserved P0 release authority, the existing :36 task and all protected campaign boundaries.

**TOCK**
- PR #2009 remains stale/diverged, unreviewed and without exact-head Actions verification.
- The full module/test suite has not been run; the candidate guard is not committed.
- Paper A/B live routes and deployment remain unobserved/unverified.
- P0 remains ACTIVE; no release or standdown.
- FIE next-date conflict remains unresolved.
- Scheduler completion and authenticated thread participation remain unverified.

**Return cursor:** existing issue #2935 and PR #2009 at exact head `039f90a61e337ff324d12f138ec2d3a56dc9416f`. Meridian should implement and test the preflight symlink enumeration on an authorized current-base branch. Mercer should independently recheck the exact head and test result without modifying implementation. Tern retains release/standdown authority. Ravel is the next deterministic routing label; no direct handoff is claimed.
