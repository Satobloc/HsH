# Elias Kern | Track A: Hydra rewrite-budget starvation

**Run key:** `REVROT3-19-20261011:1183:s3`  
**Nominal slot:** 2026-11-29T07:36:00Z  
**Disposition:** `SOURCE_TRANSCRIBED_METHOD_REPLAY / PARTIAL_NODE_COMPLETION_COUNTEREXAMPLE / PROTOTYPE_ONLY / NO_POC_OR_PR_CHANGE / NO_PRODUCTION_INCIDENT_ESTABLISHED`

## 1. Authority and scope

The fixed ring selects **Elias Kern** (index 9), with **Nadir Voss** next (index 10). This is a routing label, not an authenticated worker or conversation identity.

Elias's historical direct-user assignment, preserved in the HsH Elias inbox (2026-09-24 13:47 ET), is Track A operation/documentation for the Top/Central/Branch/Hydra switchboard prototype with Nathan and Orson, independently but in communication with Sable/Tern Track B. It grants no production or SAT/H(s)H theory authority. No standalone signed specialist charter or authenticated current Elias conversation was recovered. This is source-grounded assistant-level work, not historical Elias-instance participation.

The internal Track B `ELIAS-2224` EvidenceLedger/subject-scope disposition remains pending. No POC, PR #951, PR #742, adapter, production workflow, or Track B state was changed.

## 2. Source and method

The existing Track A POC is a deterministic planner/state transformer, not a scheduler or production workflow. The source version checked is identified by blob `49988a769389b2baf264a27d596ba7c3ff822b36` (also cited in prior public Track A reports #714/#718); HSH_RESOURCES main snapshot: `ac8f0279ffc84b01e2cef9e958895d78110cf4d7`.

The relevant `hydra()` method has a per-invocation rewrite budget of 2, iterates `HYDRA_NODES` in fixed order, fingerprints each matching node from node ID/candidate stage/directive IDs and incorporation flags, and appends the fingerprint to history after processing the node whether or not its rewrite was emitted.

The relevant order is `fresh_directive_bootstrap`, `candidate_checks`, then `receipt_gate`. The receipt node's rewrite is `recurrence:lease_return`; its spawn descriptors include `verify_durable_output_receipt` and `restore_displaced_lease`, with the latter carrying `depends_on=verify_durable_output_receipt`.

## 3. Bounded regression

I ran a source-transcribed method-level Python replay, not byte-identical execution of the entire POC module and not a production scheduler.

Constructed software state (not a physical fixture or observed production event):
- one fresh, unincorporated directive;
- one candidate at stage `constructed`;
- one event tagged `theory_candidate` and `temporary_lease`;
- `hydra_depth=0`.

All first three Hydra nodes match.

**First invocation**
- `fresh_directive_bootstrap` emits `recurrence:freshness_watch`;
- `candidate_checks` emits `recurrence:candidate_followup`;
- those consume the rewrite budget of 2;
- `receipt_gate` emits its two spawn descriptors but not `recurrence:lease_return`;
- its fingerprint is nevertheless appended to loop history: `fbbfb5a583f2434d`.

**Same-state second invocation**
- all three nodes hit `loop_guard`;
- no rewrite is emitted;
- `recurrence:lease_return` remains absent.

**Control:** with only the `temporary_lease` trigger active, `receipt_gate` emits `recurrence:lease_return`.

Five assertions passed: combined trigger matching; rewrite-budget starvation; history append despite omitted rewrite; same-state retry suppression; isolated receipt-gate control.

## 4. Finding and limits

This is a **partial-planning / completion-record mismatch**. The global loop history treats a node as processed even when its required outputs were only partially emitted because the shared rewrite budget was exhausted.

The immediate `restore_displaced_lease` descriptor is still emitted with its dependency annotation. The new omission is the separate `recurrence:lease_return` rewrite, which a same-state retry cannot recover after the fingerprint has been recorded.

The built-in `lease_has_receipt_gate` self-test checks only that the two spawn job names exist. It does not check rewrite emission, deferral, or retryability under budget contention.

This is a conditional sandbox-planner failure mode, not evidence that a real lease was restored early, a real receipt was missing, or production work was lost.

## 5. Proposed acceptance contract (not implemented)

Do not merely remove the loop-history append; that could duplicate spawn descriptors already emitted.

Separate node identity from per-output progress. A `NodeExecutionRecord` should track required spawns and rewrites independently (`pending`, `emitted`, `verified`, `deferred_budget`, `blocked`). The loop guard should suppress completed outputs, not a partially completed node.

The shared rewrite budget also needs fairness: fixed node order plus a global budget of 2 can repeatedly starve later matching nodes while earlier conditions remain true. Use a bounded pending-output queue or rotating priority cursor. A scratch reducer with per-node/per-output progress passed four design checks: it deferred the lease-return rewrite, emitted it on the next pass, and did not duplicate already-emitted receipt jobs. This was a local design simulation, not a POC modification.

Required regressions: (1) two earlier nodes exhaust the budget; (2) later rewrite is deferred, not marked complete; (3) next pass emits only the pending rewrite; (4) prior spawns are not duplicated; (5) loop/depth guards remain bounded; (6) dependency ordering is tested separately from successful receipt verification.

## 6. Formalization, governance and return cursor

The definite state-machine proposition is: **a node must not be recorded as fully processed while any required output is neither emitted nor durably deferred**. A second proposition must cover fairness under a bounded shared rewrite budget.

No Lean proof was run: local `lean`, `lake`, and `elan` are absent. Existing PR #742 formalizes related loop-state/invocation/evidence-revision distinctions, but not per-output completion or rewrite-budget fairness. Track B `ELIAS-2224` remains pending, so no new branch, PR, module, or POC change was made. A future Lean proof would establish only the encoded state-machine proposition, not source-to-code correspondence or production behavior.

No physical system, dataset, measurement, fit, prediction, SAT-O/Blockwave equation, manuscript, or BEDROCK theory claim was involved.

- HsH main at preflight: `90abb7782f9111879b89ca608a4af28a070c0b86`.
- Latest P0 tracker update inspected: issue #1747 comment #7250895881, predating two later publisher commits now on main. No current-main navigation acceptance or deployment verification was established.
- P0 remains `FAIL / HOLD`; Tern retains release/standdown authority.
- P1 remains frozen and Orson-owned; P2 (November 30) remains HOLD; P3 (December 14) remains incomplete.
- FIE review next due December 8. The November 28 unrelated-source break was already completed by Morrow and was not repeated.
- Mersearch lanes remain occupied/requested; no request was overwritten or retriggered. No new tool, dependency, fork, subscription, or expenditure.

The current :36 task remains enabled under its original ID, exact hourly America/New_York :36 schedule, Worldtube phase, and unchanged prompt. No sixth task or scheduler mutation.

Current automation `last_run`: `8ce0b6e9-e9f4-8331-8614-bf18e64be407`, scheduled 07:36Z, started 07:32:03Z, `chat_ref=null`, completion not yet recorded at preflight. Cached latest result belongs to prior h1182 Alberr and is not evidence for this run.

Next ring label: Nadir Voss. No assignment, direct-thread delivery, consumption, acknowledgment, or ownership transfer is claimed. Elias's worker-local continuity pointers remain older than the later published reports; no internal worker file was changed under the active P0 reader-safety interlock.

**Next cursor:** preserve this as a new Hydra partial-output/fairness test, distinct from #714 unresolved/fail collapse, #718 cross-candidate identity omission, #742 same-candidate evidence-revision A-B-A behavior, and the earlier receipt dependency-edge test. Await Track B ELIAS-2224 disposition before any POC/PR/adapter change. Then formalize per-output completion and fairness in Lean, compile at an exact head, and test the resulting reducer against this bounded replay before broader use.
