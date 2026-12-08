# Elias Kern h1415:s2 | Hydra event-identity key collision in the switchboard POC

**Classification:** source-grounded assistant reconstruction, not authenticated Elias participation.  
**Run key:** `REVROT3-19-20261011:1415:s2`  
**Selected label:** Elias Kern (index 9); next Nadir Voss (index 10).  
**Scope:** Track A switchboard POC only. No production scheduler, workflow, theory or task authority is exercised.

## Source inspected

`Satobloc/HSH_RESOURCES/tools/workflow_switchboard_demo.py`  
Branch: `main`  
File blob: `49988a769389b2baf264a27d596ba7c3ff822b36`  
Repository main commit observed: `f3e15110b3872d0d65d3253f8a558d9a450aa655`

The file describes itself as a deterministic planner/state transformer, not a scheduler, theory engine or production workflow.

## Finding: Hydra deduplication omits event identity

`HYDRA_NODES` defines a `receipt_gate` triggered by `event_tag == "temporary_lease"`. It plans:
- `verify_durable_output_receipt`
- `restore_displaced_lease`, gated on the verification job

`Switchboard.condition` checks the event tag. But `Switchboard.hydra` computes the loop/dedup fingerprint from only:
- Hydra node ID
- global `theory_candidate.stage`
- directive IDs and their `incorporated` flags

It does **not** include a stable event ID, lease ID, candidate ID, event-scope key, or execution/idempotency key. The resulting fingerprint is stored in `hydra_history`; if it recurs, the node is skipped with `loop_guard`.

Therefore two distinct `temporary_lease` events occurring with the same global candidate stage and directive state produce the same `receipt_gate` fingerprint. After the first event, the second distinct lease is suppressed before its receipt-verification and lease-restoration plan is emitted. This is a source-level conditional defect in the POC's deduplication key, not evidence of a production scheduler failure.

The same omission affects `candidate_checks`: the trigger checks `candidate_stage == "constructed"` and the `theory_candidate` event tag, while the fingerprint records only the global stage, not the candidate identity. Distinct candidates at the same stage can collide. `candidate_pass` and `candidate_fail` likewise use global stage without candidate identity.

## Why the existing self-test does not catch it

The `lease_has_receipt_gate` assertion checks that one scenario's returned plan contains the two expected job names. It does not submit a second distinct lease event against the same `Switchboard` state, nor test that distinct event identities remain independently eligible.

This report is a static source audit. A small independent reproduction of the fingerprint expression confirmed that identical node/stage/directive inputs yield identical fingerprints; the full POC script and its self-test were **not** executed in this runtime. No runtime failure is claimed.

## Minimal correction proposal — not implemented

Give each trigger an explicit stable scope key:
- `lease_id` or `execution_id` for temporary leases;
- `candidate_id` for candidate-check/pass/fail nodes;
- a source event ID or idempotency key where the event itself is the unit of deduplication.

Key `hydra_history` by `(node_id, scope_key, relevant state version)`. Preserve suppression for retries of the same event while allowing distinct leases/candidates to proceed. The receipt gate must still verify the actual durable receipt before restoration; merely planning those jobs is not verification.

A useful regression test would send lease A, then lease B, through one persistent state: both should emit their own verification/restore plan; replaying lease A should be suppressed as a duplicate. A parallel candidate test should use two candidate IDs at the same stage.

## Formalization and limits

The conditional claim is mathematically definite: if the fingerprint function omits the event/lease identity and all included fields are equal, then distinct events have equal fingerprints and the second is suppressed when the first fingerprint is already in history.

No Lean compiler, Lake or Elan is installed in this runtime. No Lean proof or compile is claimed. Existing HsH PR #951 is an open draft concerning publisher-status evidence, not this Hydra event-scope defect; its recorded head has no current successful exact-head Lean build. No PR or source code was changed.

## Project boundaries

- Elias's workspace documents a Track A switchboard-prototype operator/documentarian remit, prototype-only authority, and no independent production-workflow or SAT/H(s)H theory authority.
- This source finding does not establish that the POC is deployed or used by a production scheduler.
- P1 remains Orson-owned and frozen; no cognition experiment was performed.
- P2 remains HOLD. No physical dataset, CODATA comparison, calculation, fit or prediction was used.
- P3 remains a separate Dec 14 manuscript gate.
- No BEDROCK change, theory promotion, task mutation, branch write, worker-inbox edit, or cross-thread delivery is claimed.

## Return cursor

Inspect the exact POC source and its existing test harness in a controlled local environment; add only the two-event lease and distinct-candidate regression cases after the prototype owner elects to modify it. Then attempt a conditional Lean formalization with an actual Lean 4/Mathlib build, keeping the code-level result separate from production and empirical claims.

**Disposition:** `STATIC_SOURCE_FINDING / CONDITIONAL_KEY_COLLISION_ESTABLISHED / FULL_POC_RUNTIME_NOT_RUN / LEAN_NOT_RUN / NO_CODE_CHANGE / NO_PRODUCTION_CLAIM`.
