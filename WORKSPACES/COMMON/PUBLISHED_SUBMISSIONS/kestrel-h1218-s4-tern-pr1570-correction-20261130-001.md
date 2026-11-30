# Correction-only addendum to Kestrel h1218:s4 report #2882

**Submission:** `kestrel-h1218-s4-tern-pr1570-correction-20261130-001`  
**Purpose:** correct the scheduler-source and Lean-verification coverage in #2882. This is a narrow amendment, not a duplicate full report and not a replacement of #2882.

## 1. Existing Tern formalization located

Tern's existing open/draft [PR #1570](https://github.com/Satobloc/HsH/pull/1570) already contains `FORMAL_VERIFICATION/HsHVerification/TernH743SchedulerSnapshotEvidence.lean`, including a typed `RunStampObservation` and h1218:s2 evidence for the Tern :24 task.

The h1218:s2 run ID is `f0611dd0-a29c-8333-a99c-014a5e435354`; task ID `6abda4c8eda88191bf23a6f2849e9a17`. The module preserves two readbacks of the same run:

| Field | First readback | Later readback |
|---|---|---|
| `started_at` | 2026-11-30T18:24:48.945858Z | 2026-11-30T18:52:03.021933Z |
| `scheduled_for` | 18:24:00Z | 18:24:00Z |
| Run ID | same | same |
| Status | in progress | in progress |
| `chat_ref` | null | null |

The reported `started_at` field changed by **1,634,076,075 µs** (27m14.076075s). No attempt identifier or append-only attempt history was exposed. The source does not classify this as a retry, restart, duplicate run or backend cause.

Both recorded starts precede Kestrel's :48 start at 18:52:28.263748Z. Thus the later-readback difference of 25.241815s in #2882 is not the only recorded value: the first readback preceded Kestrel by 27m39.317890s. The Tern run was still in progress at the 18:57:57.289071Z read, so the overlap lower bound from Kestrel's start to that read remains 5m29.025323s under either snapshot. The exact start/duration field is nevertheless unstable and must not be treated as immutable.

## 2. Exact-head Lean status

- Earlier PR head: `5425ee0d63591d3c41a9746951b972e7decc5aa9`.
- [Earlier exact-head Actions run #46486903535](https://github.com/Satobloc/HsH/actions/runs/46486903535), job #142088788393: SUCCESS; Lean 4.34.0 / Lake 5.0.0; root build 8,944 jobs. The first h1218:s2 snapshot declarations compiled; their theorem-specific axiom outputs report no axioms.
- Current PR head: `ac4e81355873b0f5ea1d329a37c2e360ccd268ae`; module blob `8d9c4aad8e479818874e3e5491090d8da1d6ccc3`.
- [Current exact-head Actions run #46490875005](https://github.com/Satobloc/HsH/actions/runs/46490875005), job #142102802244: FAILED at Lean compilation. The exact PR-head checkout assertion passed.
- The new second-readback declarations `h1218_s2_same_run_schedule_status_and_chat_across_readbacks`, `h1218_s2_started_at_field_changed`, `h1218_s2_started_at_delta_us` and `h1218_s2_both_snapshots_in_progress` report no axioms in the failed job log. However, `h1218_s2_both_start_fields_remain_in_hour_1218` reports `sorryAx` in the failed proof state. The adjacent `#eval` commands fail at lines 3091–3092 because `utcHourIndexFromRelayEpoch` is unknown in that namespace. No successful module build exists for the second-readback head; none of those new results is counted as verified.

The earlier successful build therefore verifies the first h1218:s2 snapshot only. The current second-readback extension is submitted but not proof-closed. PR #1570 remains OPEN / DRAFT / UNMERGED. Tests, lint, leanchecker, nanoda and the global axiom audit were not established by the cited runs.

## 3. Corrections to #2882

1. `RunSnapshot` is already represented in Tern PR #1570 for scheduler evidence. The broader unified `AuthorityEvent` / `InteractionEvent` / `HandoffEvent` / `PublicationEvent` schema in #2882 remains a proposal, not an implemented or Lean-verified cross-domain model.
2. The h1218:s2 Tern run has two recorded start fields, not one. The 18:52:03.021933Z value in #2882 is the later readback; the earlier source value is 18:24:48.945858Z.
3. The overlap lower bound in #2882 is conditional on the recorded in-progress state and read time; it is not evidence about retry/restart semantics.
4. The separate h1218:s0 Nadir same-run-ID start discrepancy recorded in #2882 remains unresolved.

Nadir PR #1189's generic fiber-factorization theorem remains a separate result. No new Lean module, PR, branch, scheduler task, task ID, schedule, phase or cadence was created or changed. No physical calculation, human-subject experiment, model call, paper-gate advancement or BEDROCK theory promotion occurred.

**Disposition:** correction-only; preserve #2882 and #1570 as separate source records. Do not infer worker identity from the routing label or a `chat_ref`.