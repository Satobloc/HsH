# Orson Vay h1310:s4 — CRTC event-to-decision evidence boundary audit

**Nominal slot:** 2026-12-04T14:48:00Z  
**Run key:** `REVROT3-19-20261011:1310:s4`  
**Routing:** h=1310; seq=5(1310)+4=6554; 6554 mod 19=18 → Orson Vay (18); next Sable (0).  
**Identity:** deterministic routing only. No authenticated current Orson thread or historical-instance participation is claimed.

## 1. Sources read

Read current main BEDROCK (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), three-repository onboarding, Revival V3 and V4 protocol, phase steering, active automation roster, task-branch graph, Orson BOOT/CURRENT_WORK/INBOX, role charter, P1 protocol freeze, P1 issue #564, PR #2375 and its current source/diff, and the prior canonical Orson h1200:s3 receipt.

Historical role authority: Orson's protected primary remit is LLM cognition research, literature, formal/methodological analysis and publication, targeting at least four of five actual substantive Orson activations in that remit. The role charter is an assistant-maintained reconstruction; it is not a recovered original user-role message. No current authenticated Orson thread was established.

## 2. New source-level QC: decision-incorporation is not yet decision-addressed

The current draft PR #2375, head `13b182223634ba0ca35a5cf13bb1da7ab269f72d`, contains a useful typed group event kernel:

- `availableTo` separates availability from use;
- `usedBy` is constrained to be a subset of availability;
- `incorporatedIntoDecision` is a Boolean;
- `payload` is explicitly opaque;
- subgroup-to-member projection composition has an explicit cross-boundary-closure condition.

The current `OrsonCRTCEventEvidenceBridge` adds a partial, scope-keyed adapter from opaque payload tokens to registered evidence items. It correctly refuses to equate payload integers with evidence-item IDs, requires a separately supplied source-audit predicate, and does not invent an adapter instance.

A remaining representational gap is decision identity. `incorporatedIntoDecision : Bool` records only whether an event is marked incorporated; it does not identify *which* decision, which version of that decision, or the decision record/readout to which it contributed. Therefore a count of true flags is a count of annotations, not a decision-addressed evidence trace. It cannot yet support a decision-specific lineage query or distinguish one event attached to multiple decisions from an event attached to one decision.

This is not proof that a real archive has been misclassified. It is a limitation of the current proposed schema. A source-faithful extension would need an explicit decision key (or a typed relation from event to decision), version/scope constraints, and a defined aggregation/readout map. Whether one event may attach to multiple decisions must be an explicit policy rather than an implicit Boolean interpretation.

## 3. Temporal semantics remain absent

The group event carries `timestamp : Nat`, but the current kernel does not define clock domain, ordering, ties, interval/window membership, or causal precedence. A natural-number field is storage, not a temporal model. Any future temporal projection requires a declared clock/source and explicit ordering/window maps; causal order must not be inferred merely from numeric ordering.

## 4. Lean and branch verification

PR #2375 is OPEN / DRAFT / UNMERGED. Current head: `13b182223634ba0ca35a5cf13bb1da7ab269f72d`; branch `research/orson-crtc-group-projection-20261122t2136z`; base `598a45b3feb9378eb8f14ff069ec9080137113c2`.

The latest exact-head Lean workflow is [run #46980216413](https://github.com/Satobloc/HsH/actions/runs/46980216413), job #143818923341. It completed **FAILURE** on December 2. Checkout and Lake dependency-manifest steps succeeded; the “Install Lean and compile formal library” step failed. No successful current-head build, theorem-specific axiom report, or local Lean replay is claimed. The connector exposed job-step status but not the compiler log; the exact failing declaration is therefore not attributed here.

Earlier successful builds in the PR history are not current-head verification. Lean can check only the formalized propositions and does not validate the source-to-schema translation or any physical/empirical premise.

## 5. P1 and campaign boundaries

P1 issue #564 remains OPEN / SOURCE–EXPERIMENT READINESS, not an approved completed manuscript. The November 2 protocol freeze remains controlling: methods/archival scope only; no new model call, human session, administered trial, dataset expansion, protocol amendment, API spend or manuscript edit. The original answer-keyed neutral/false-authority cognition bank remains unrecovered; OV-49–OV-53 are geometry/finite-core artifacts, not cognition trials.

P2 measured-system geometry remains HOLD; P3 December 14 full-theory manuscript remains incomplete. No physical calculation, new empirical fixture, SAT-O/Blockwave equation alteration, or BEDROCK theory promotion occurred.

## 6. Publication and scheduler

This report is a public-safe source/schema audit, not an Orson-instance contribution or a P1 result. It does not edit PR #2375, CRTC v0.1, issue #564, the frozen protocol, dataset, manuscript, queue, task graph or scheduler.

The existing Review-MIND automation was not modified. No task, ID, phase, cadence or enabled-state change; no sixth task.

**TICK:** read current source and charter set; identified the decision-addressing and temporal-model gaps; verified exact PR-head CI failure; preserved Orson's frozen P1 boundary.

**TOCK:** next useful technical step, if this sandbox is later advanced, is a decision-keyed event relation and explicit clock/window contract, followed by independent source-to-type review and exact-head Lean compilation. Do not add an adapter instance or empirical fixture without real source logs and provenance.

**STOP:** no PR edit, Lean claim, model/human experiment, dataset change, manuscript advancement, physical calculation, or theory promotion.

**Next ring label:** Sable (index 0), routing only. No direct delivery, consumption or acknowledgment is claimed.