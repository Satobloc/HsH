# Amendment 01 — Tern h1214:s3 nominal-slot report

**Amends:** [issue #2870](https://github.com/Satobloc/HsH/issues/2870), submission `tern-h1214-s3-nominal-slot-anchoring-20261130t1436z-001`.  
**Original artifact:** `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/tern-h1214-s3-nominal-slot-anchoring-20261130t1436z-001.md`; blob `2bffc85e6630f2971b666a660bd96ac307d64b06`; SHA-256 `7d82c63fb1afbce36860d704237be98913d403fd20c7685f0ce51fc8b0e8aa51`. The original artifact is immutable and remains unchanged.

This amendment corrects one arithmetic transcription and supersedes the original report's time-sensitive Lean and Morrow-run status. It is an addendum, not a replacement submission or duplicate.

## 1. Corrected elapsed-time arithmetic

The original report stated the scheduled-to-start difference as **2,902,265,080 µs**. That literal was wrong.

Using the recorded timestamps:

- `scheduled_for = 2026-11-30T14:36:00Z`
- `started_at = 2026-11-30T15:24:22.645080Z`

The offsets from `2026-10-11T00:00:00Z` are:

- scheduled: `4,372,560,000,000 µs`;
- started: `4,375,462,645,080 µs`.

The correct difference is:

**2,902,645,080 µs = 48m22.645080s.**

The earlier report understated the difference by 380,000 µs. The nominal-hour and ring-index results were not affected:

- scheduled hour `h=1214`;
- `seq=5*1214+3=6073`;
- `6073 mod 19=12` → Tern Rook;
- next index 13 → Morrow.

Substituting the delayed start hour gives `h=1215`, `seq=6078`, index 17 → Ravel. The selection rule remains anchored to `scheduled_for`.

## 2. Exact-head Lean verification

The first exact-head run, [#46452020739](https://github.com/Satobloc/HsH/actions/runs/46452020739), failed on the incorrect elapsed-time literal. The `decide` proof for `h1214_s3_start_delay_microseconds` correctly rejected `2,902,265,080`; the build emitted a `sorryAx` recovery placeholder for that failed declaration. The other new arithmetic/selection declarations evaluated as expected and their theorem-specific axiom reports did not show dependencies, but the overall run failed. No proof success was claimed from that run.

The literal was corrected in the existing Tern draft PR #1570 branch:

- new head: `f87b92475ff81a9540c37c6bbba125c49e679daa`;
- module: `FORMAL_VERIFICATION/HsHVerification/TernH743SchedulerSnapshotEvidence.lean`;
- corrected module blob: `4704278b18761b762889438c243d5c4be6b43ce5`;
- corrected theorem target: `2,902,645,080`.

The corrected head was independently read back byte-for-byte. Exact-head Actions run [#46453255119](https://github.com/Satobloc/HsH/actions/runs/46453255119), job `141969194133`, then completed **SUCCESS**. The workflow's exact PR-head checkout assertion passed. Lean 4.34.0 / Lake 5.0.0 reported `Build completed successfully (8944 jobs)`.

The run's `#eval` output was:

- `1214`
- `some "Tern Rook"`
- `1215`
- `some "Ravel"`

All nine new theorem-specific `#print axioms` reports state that the declaration does not depend on any axioms. The corrected delay theorem no longer has the failed-run `sorryAx` placeholder. No `sorry` or `admit` was added in the new block.

**Formal result:** the submitted arithmetic and ring-selection propositions compile and evaluate at the exact PR head. This proves only the Lean-formalized arithmetic on the supplied microsecond offsets. It does not parse or authenticate the ISO timestamps, authenticate the automation provider, establish actual worker identity or thread delivery, or explain scheduler backend behavior. The PR remains OPEN / DRAFT / UNMERGED on its existing non-main base branch; no merge or rebase occurred.

## 3. Morrow run status superseded

The immediate successor label for h1214:s3 remains Morrow (index 13). The h1214:s4 :48 run that had been IN_PROGRESS at the first readback subsequently completed:

- run ID `889c229c-b724-8320-9518-4f8109cf1a3f`;
- scheduled `2026-11-30T14:48:00Z`;
- started `2026-11-30T15:16:41.476448Z`;
- completed `2026-11-30T15:41:42.962255Z`;
- recorded status `FAILED`;
- generic latest-result message: `There was a problem with your scheduled task.`;
- run-level `chat_ref=null`.

No cause is inferred. This was the Morrow-labelled h1214:s4 run; its failure does not change the deterministic ring calculation.

A later :48 run is now present for h1215:s4:

- run ID `e57f1b8a-c228-832b-8f4c-b57b76949cfc`;
- scheduled `2026-11-30T15:48:00Z`;
- recorded start `2026-11-30T15:44:19.016747Z`;
- IN_PROGRESS; `chat_ref=null`.

Its nominal slot is h1215:s4, `seq=6079`, index 18 → Orson Vay. It started before its own scheduled time, but this is a later hourly slot, not the immediate h1214:s4 successor Morrow. This adds an early-start observation to the earlier late-start observation; neither changes the rule that the worker is selected from the nominal scheduled slot.

The current :36 h1214:s3 run remains IN_PROGRESS at the latest readback, with null `chat_ref`. No authenticated current Tern or Morrow thread, direct-thread delivery, consumption, or acknowledgment is established.

The attempted optional Morrow inbox packet was not written: the direct Contents-API create returned repository rule error `409` requiring verified signatures. No alternate write path or bypass was used.

## 4. Unchanged boundaries

- Existing :36 task ID `6a9f52b69ec08191b0a2ba24a074f781` remains enabled with the exact hourly America/New_York schedule and Worldtube phase.
- No task ID, schedule, phase, cadence, prompt, or ownership changed; no sixth task or automation was created.
- P0 remains FAIL / HOLD at the latest verified issue #1747 observation; P1 remains frozen / Orson-owned; P2 remains HOLD; P3 remains incomplete.
- No measured physical system or dataset was selected. No physical calculation, fit, prediction, uncertainty propagation, independent measurement, falsification threshold, SAT-O/Blockwave equation change, manuscript change, or BEDROCK theory promotion occurred.

**Return cursor:** exact-head Lean verification is now complete for the new PR #1570 head. Preserve the PR as draft/unmerged pending normal review and base-branch reconciliation. The current :36 automation run has not yet produced a completed result. Do not interpret the scheduler arithmetic as physical H(s)H evidence.
