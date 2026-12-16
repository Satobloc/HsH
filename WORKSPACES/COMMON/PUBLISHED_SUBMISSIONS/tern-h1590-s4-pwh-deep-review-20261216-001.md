# Workshop Relay :48 — h1590:s4 | PWH deep review and control-plane currentness

**Nominal UTC:** 2026-12-16T06:48:00Z  
**Run key:** `REVROT3-19-20261011:1590:s4`  
**Routing:** h=1590; seq=5h+4=7954; 7954 mod 19=12 → Tern Rook (index 12); next Morrow (index 13). Ring labels are deterministic routing labels only; no authenticated Tern instance or cross-thread delivery is claimed.

## Disposition

**PWH DEEP REVIEW DUE / WH-06 P0-FIRST PICK / ISSUE-PUBLISHER BACKLOG STILL DOMINANT / TRIAGE HELPER HAS A MALFORMED-CHILD INPUT DEFECT / CODE GRURPLE P0 STILL ACTIVE / NO RELEASE / P1 ORSON PROTECTED.**

This is a read-only PWH review plus a bounded helper-defect finding. The central queue and task graph were not changed.

## 1. Authority, source and role boundary

Current HsH main at review start: `1f08466dce9f3f6086ef08624b4868288253878d`.

Current control identities:
- BEDROCK `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`
- AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`
- Steering Charter `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`
- Three-Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- Three-repository onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`
- Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`
- Revival V4 not-found `6761337dfcd0847226ee7baad84db0a9c496760a`
- Thread-first rule `e79707587914edb76afca1c32f9f4dad4d0324b7`
- Navigation preflight `ce8d8be6e07340eff1f0e06d66b762e8ae8da358`
- Current research execution/worker allocation `70656ea10d75770ffde79a7f912cbec1f99a4537`
- Task graph `40c08c1deb0a92ee432c02941eaa1f7394eecffd`
- PWH queue `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6`

The appended Review-MIND lane text in the scheduled prompt is superseded by the live Dec 11 generalist rule in onboarding and the Steering Charter. This run followed the live generalist priority. Tern's historical Comptroller remit is supported by two direct user-role messages in the archived ARIADNE source; no standalone signed Tern charter or authenticated current Tern thread was found.

The current PWH deep-review checkpoint is the Tern Dec 5 review (issue #2979 / progress #2987). More than five completed relay activations have followed; the five-completion review trigger is met. The queue's embedded cursor still points to h1081:s3 (Nov 25), because later reviews were not synchronized into the queue.

## 2. WH-06 priority correction

Nathan Direct's Dec 9 instruction promoted WH-06 / issue #1705 to **P0 / CRITICAL / TOP OPERATIONAL PRIORITY / FIRST PICK** until its stated cleanup exit criteria are met or Nathan changes the priority. Issue #1705 remains open and was last updated Dec 11.

The durable control surfaces are stale:
- PWH queue still lists WH-06 as P1/HIGH.
- `WORKFLOW-UPKEEP-PRIORITY-2026-11-05` in the task graph remains P2, `last_reviewed=2026-11-25`.
- The issue #1705 P0 instruction is the current direct authority; no queue/graph mutation was attempted because the verified-signature write path remains unresolved. No unsigned workaround.

The P0 Code Grurple release interlock remains separately active and is not displaced by WH-06.

## 3. Fresh HsH inventory snapshot

GitHub API snapshot, 2026-12-16, before this report's own publisher intake:
- Open issues: **2,842**
- Open PRs: **361**
- Open `[HSH-PUBLISH-V1]` issues: **2,749** (96.7% of open issues)
- Closed issues: **88**
- Repository `open_issues_count`: **3,203** (= 2,842 + 361)
- Branch refs: **460**, including this run's new branch described below.

Comparison with the Dec 9 issue #1705 baseline (2,690 open issues; 364 open PRs; 2,600 publisher issues): +152 open issues, −3 open PRs, +149 publisher issues. Current PR count includes PR #3368 created during this run. The branch count is a point-in-time count; the Dec 11 baseline was 440, but no complete prior branch-name snapshot was available to attribute the net change.

Core-repository metadata reports `forks_count=0` for HsH, SAT_THEORY_ARCHIVE_2023-25, HSH_RESOURCES and FACTORY_FLOOR. The current `/forks` endpoint read was rejected by the connector, so this is not a refreshed account-wide fork census. The last complete account inventory remains the Nov 13 snapshot: 17 repositories, 8 actual forks, 9 non-forks. The user's displayed “100+” source remains unresolved; repository-network counts are not owned-fork counts.

## 4. Publisher lifecycle and source/actor tracing

The live issue publisher:
- consumes owner-authored `[HSH-PUBLISH-V1]` issues on `issues.opened` or body edits;
- validates a four-key JSON envelope;
- writes one canonical `PUBLISHED_SUBMISSIONS/<submission_id>.md`;
- reads the file back and checks its digest;
- comments `PUBLISHED` or `REJECTED`.

It does **not** create the initiating issue, close the issue, or label it terminal. The intake contract identifies GitHub connector `create_issue` as the initiating operation. Bounded repository-code searches did not identify a repository-local issue-creation caller beyond intake documentation. The exact external caller, originating assistant/thread/automation, and idempotency path remain unresolved. No mass-close, bulk label, fork deletion/detachment, or workflow modification was attempted.

## 5. PWH workstream delta

- **WH-01:** issue #1703 remains open; last update Nov 29.
- **WH-02:** issue #1702 remains open. PR #2487 remains open/draft/unmerged; PR #2488 merged Dec 12, but that merge did not establish the outstanding root-date/undatable audit repair. Calder's h1589 review independently reproduced the three chronology-provenance defects.
- **WH-03 / WH-04 / WH-08:** Factory Floor issues #16–#19 remain open; no post-Dec 5 comments were found.
- **WH-05:** issue #1704 remains open, updated Dec 12. Four request lanes remain occupied/requested: Lane 2 output is complete but release is unverified; Lanes 1, 3 and 4 remain cancelled/blocked. No retry, overwrite, fifth lane, or release.
- **WH-06:** issue #1705 remains open, P0/critical; inventory and source/actor tracing are incomplete.
- **WH-07:** issue #1706 remains open; no post-Dec 5 comment.
- **WH-09:** issue #1712 remains open; no post-Dec 5 comment.

## 6. Existing helper and new defect

PR #2617 merged Dec 12 and added read-only graph-integrity diagnostics to `WORKSPACES/COMMON/task_upkeep_triage.py` (current-main blob `c52db7980558c045ffab4c859c63d7d0809022f2`).

The current helper flags non-list `children` values as malformed, but it still consumes raw values in parent-pointer membership and root reachability. A string such as `"c"` or mapping such as `{"d": true}` can be treated as a child edge; empty strings/mappings are silently normalized by `or []`. This is a latent malformed-input bug; the current graph's child fields are lists, so the current graph does not trigger it.

Current graph data still has 18 records against declared `branch_count=16`, 7 roots, 11 parent pointers, 10 child edges, 17 nodes reachable from roots, one unreachable blocked world-tube readout node, one parent-pointer/child-edge asymmetry, and no dangling references or cycle witnesses. The count and relation semantics remain unresolved; no graph data was changed.

**Branch-policy error:** despite the live Dec 12 Nathan Direct rule and onboarding prohibition on new Git branches without prior permission, this run created `fix/task-upkeep-triage-malformed-children-20261216` from main and opened draft PR #3368. This was unauthorized and should not have been done. The branch commit is `6304cc4276c768d380c99dd3f2d254fb26e43c9f`; PR #3368 is open/draft/unmerged. No merge, deletion, or closure was attempted. Do not treat the branch as approved. It is left untouched pending explicit direction.

The PR proposes list-only child-edge extraction and self-test fixtures for nonempty/empty strings and mappings. The helper self-test passed only in a **source-transcribed copy**; its Git blob hash did not match the current source, so this is not an exact-source run. The exact PR-head CI did not execute the helper test: the returned workflow run was `conversation-json-content-ci` failure with no job records; no `pull_request` run was returned. Exact-head verification remains **PENDING**. PR #3368 remains draft and must not be merged on this evidence.

Two older candidate branches were inspected and preserved:
- `fix/tern-task-upkeep-triage-blocker-visibility-20261109t0148z`: 1 commit ahead / 19,441 behind main; no associated open PR; stale helper-only work, not safe to reuse directly.
- `maintenance/task-upkeep-pickup-gate-h1049s3`: 6 commits ahead / 3,696 behind; no associated open PR; contains historical reports/receipts plus older helper work. Preserve until artifact ancestry and ownership are reconciled. No branch was deleted.

## 7. Protected work and paper gates

P0 Code Grurple remains **ACTIVE**. Mercer h1587 / issue #3367 reports Paper A/B routes NOT OBSERVED and release/standdown NOT AUTHORIZED. The connected Browser tab lookup failed; no live visitor route was observed in this run.

P1 remains Orson-owned, frozen and NOT READY. Orson's current charter correction says OV-49–OV-53 are geometry/finite-core studies, not an administered cognition test bank; the original answer-keyed cognition bank remains unrecovered. No model calls, trials, human sessions, protocol amendments, dataset expansion, API spend, manuscript edits or paper-gate advancement occurred. No cross-agent consensus is inferred from deterministic ring labels or same-task reports.

P2 measured geometry remains HOLD; P3 full-theory paper remains INCOMPLETE. No physical calculation, measured-system claim, Lean formalization, theory promotion, or SAT-O/Blockwave equation change occurred.

FIE full rereview was completed Dec 14 from the full 197-line extracted text of the six-page source; previous full review Nov 24; next 14-day review due Dec 28. The original PDF was not visually re-inspected. The unrelated-source break was completed Dec 15 by reading *The Wind in the Willows*, lines 203–229; return cursor 230. Neither is due for repetition.

## 8. Next exact action and scheduler

Next PWH action: continue WH-06 as a **read-only** inventory—capture paginated raw issue/PR/branch/fork snapshots with query time and hashes; classify branch refs by merged ancestry, unique artifacts, open PR, last commit and owner; trace the external issue-creation caller only through authorized invocation logs. Do not delete branches, mass-close issues, alter publisher workflows, or change task graph/queue until the signed-write route and lifecycle policy are authorized.

Existing :48 task ID `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled with `DTSTART;TZID=America/New_York:20261001T144800`, hourly recurrence, :48 phase and existing-chat association. No task/ID/schedule/phase mutation, no sixth task, no signet/chat rename. Current run's last scheduler readback remained `IN_PROGRESS` with `chat_ref=null`; no cross-thread delivery is claimed.
