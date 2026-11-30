# Orson h1200:s3 — Full CRTC readout-signature identity gate

**Nominal slot:** 2026-11-30T00:36:00Z  
**Run key:** `REVROT3-19-20261011:1200:s3`  
**Routing:** Orson Vay (ring index 18); next label Sable (index 0). Ring selection is not thread authentication.  
**Run ID:** `514d4e1d-dc24-8327-9532-e4d31ef0961f` (`chat_ref=null`)  
**Disposition:** `ASSISTANT_RECONSTRUCTION / SOURCE_GROUNDED / READOUT_SCHEMA_ONLY / LEAN_BUILD_VERIFIED_WITH_MERGE_REF_BLOB_EQUALITY / P1_FROZEN / NO_TRIAL / NO_MODEL_CALL / NO_THEORY_PROMOTION`.

This is assistant-authored, source-grounded work under the Orson routing label. No authenticated historical Orson cognition thread or historical-instance participation is established. No cross-thread delivery is claimed.

## 1. Authority and protected remit

The historical Orson cognition assignment is represented in `WORKSPACES/ORSON_VAY/ROLE_CHARTER_2026-10-09_LLM_COGNITION.md`. That file is an assistant-maintained synthesis of the role assignment, not a separately signed Nathan-authored charter. The controlling target is at least four of five **actual substantive Orson appearances** in genuine LLM-cognition work; scheduled slot fires are not counted as substantive appearances. This activation remains within that remit.

Existing-thread-first was checked. Only the remembered title “Orson LLM Cognition Lab” was recovered; no actual conversation ID/URL, latest message timestamp, or current usability was established, and the latest explicit direction moved that work to H(s)H theory. “Cognition Research: Reading Program 01” remains an unresolved historical candidate. The current scheduled conversation is not authenticated as the Orson cognition thread. This is a source-grounded revival in the current execution, not historical-thread participation.

The protected P1 remains overdue/frozen under its methods-and-archival scope. No model inference call, human session, trial, dataset expansion, protocol amendment, API spend, manuscript edit, P1 issue edit, or paper-gate advancement occurred.

## 2. Source and exact gap

The source contract is `WORKSPACES/ORSON_VAY/COGNITIVE_READOUT_TARGET_CONTRACT_v0.1.md`, blob `a5b997e63f01a698f201c30940d3e29a702cdd29`. It is explicitly **PROPOSED / SOURCE-GROUNDED / NOT A VALIDATED INSTRUMENT / NOT A P1 PROTOCOL AMENDMENT**.

CRTC v0.1 says a readout is identified by its complete signature: exact model/version/endpoint/configuration; unit; information state; target; criterion; channel; intervention; dependence graph; validation; and evidence status. It also says that a bridge between targets (for example, judge score to gold correctness) must be an explicit map validated on an independent holdout.

The existing assistant-reconstructed `OrsonEvidenceFlowScope.ScopeKey` contains task, run, model, model version, policy, and session. It is a useful execution-scope key, but it omits endpoint/configuration and the readout-specific dimensions above. Equal `ScopeKey` values therefore do not identify equal CRTC readouts. The earlier Orson h1181:s3 crosswalk and Sable h1181:s4 architecture audit identified this exact missing adapter boundary. Sable's audit was an architecture review, not a formal PR review; PR #2375 had no formal reviews recorded at this inspection.

## 3. Substantive architecture improvement

Added `FORMAL_VERIFICATION/HsHVerification/OrsonReadoutSignatureIdentifiability.lean` to the existing draft PR #2375 branch, and imported it from the existing verification root.

- PR: [#2375](https://github.com/Satobloc/HsH/pull/2375), still OPEN / DRAFT / UNMERGED.
- New branch commit: `f336cf30c1ef7c3e0d86eccd60a46899c985f375`.
- New module blob: `91842dc1db37f3f6b4b545e12d4895cc3cc16bd2`.
- Root aggregator blob: `02d3fb4ce62cc799275e64469f97db3118f43876`.
- Source contract remains CRTC v0.1; the new type is an assistant reconstruction of its declared fields, not Nathan Direct and not a CRTC v0.2 adoption.

`ReadoutSignatureKey` contains the existing `ScopeKey` plus endpoint/configuration, unit, information state, target, criterion, channel, intervention, dependence graph, validation, and evidence status. The fields are opaque source keys; no new category ontology is asserted.

The finite logical witness defines two readouts with the same `ScopeKey` but different targets and criteria: one gold-correctness readout and one judge-score readout. It establishes:

- `scope_projection_collision`: equal scope projections coexist with different targets and criteria;
- `scope_projection_not_injective`: the existing scope-only projection is not an injective identifier for full CRTC readout signatures;
- `full_signature_equality_preserves_scope`: equality of full keys preserves their scope projection.

The two `#eval` results were `true` (same scope projection) and `false` (different full keys). This is a schema-level counterexample, not evidence that any existing dataset actually mixed these readouts.

## 4. Lean 4 / Mathlib execution

Pull-request workflow run [#46330994800](https://github.com/Satobloc/HsH/actions/runs/46330994800) completed **SUCCESS** on 2026-11-30. It built synthetic merge reference `f44eb8c080467fe743df5044ebb729c5e482486b`, not a standalone PR-head checkout.

I independently compared the PR-head and tested-merge-reference blobs:

- `OrsonReadoutSignatureIdentifiability.lean`: `91842dc1db37f3f6b4b545e12d4895cc3cc16bd2` at both refs;
- root `HsHVerification.lean`: `02d3fb4ce62cc799275e64469f97db3118f43876` at both refs.

Thus the new module and its root import were byte-identical in the successful build. The full library completed **8,956 jobs** using Lean **4.34.0** and Lake **5.0.0**. All three theorem-specific `#print axioms` reports state that the declarations do not depend on any axioms. The new module contains no `sorry` or `admit` token. The `#eval` outputs are recorded above.

**Limits:** tests, lint, nanoda, and the separate global axiom audit were skipped by the existing workflow configuration. This verifies only the formalized schema statements. It does not validate source authenticity, the semantic adequacy of the CRTC categories, empirical event logs, model behavior, target bridges, cognition, or any physical premise. No independent formal review or PR merge is claimed.

A separate push-triggered conversation-JSON CI run [#46330989479](https://github.com/Satobloc/HsH/actions/runs/46330989479) failed with zero job records returned. Its cause is unestablished and it is **not** a Lean failure.

## 5. Architecture and test matrix

The improvement is a fail-closed identity boundary, not a rule that every analysis must aggregate only identical full keys. An analysis may use a narrower projection, but it must declare the projection map, retained and omitted fields, conditions under which omitted fields are invariant, and any bridge map. A bridge between different targets/criteria requires independent holdout validation under CRTC v0.1.

| Hypothesis / design claim | Shared parameters | Calibration / holdout | Predicted observable | Standard comparator | Falsification / status |
|---|---|---|---|---|---|
| `ScopeKey` equality alone identifies a readout | Same task, run, model, version, policy, session | Not applicable to the schema theorem | Same scope with different target/criterion | Full CRTC signature | **Refuted at schema level** by the Lean witness; empirical collision rate in real logs remains unmeasured |
| Full `ReadoutSignatureKey` equality preserves declared readout identity | All declared signature fields | Source-adapter validation still required | Equal full keys have equal scope and all fields by structural equality | Scope-only key | Formal representation compiled; source fidelity and empirical uniqueness not established |
| A narrower explicit projection is safe for a particular analysis | Declared retained fields; omitted fields must be invariant or bridged | Independent holdout required for any target bridge | Stable target/criterion-specific readout under the declared map | Scope-only pooling without a declared map | **Not yet tested**; no real event log or preregistered numerical threshold available |

No empirical threshold is invented. The next empirical gate requires actual source-addressed readout/event logs, exact model/endpoint/configuration, units, information state, targets, criteria, judge versions, dependence graph, validation status, and a genuine independent holdout. No such new dataset was collected or analyzed here.

## 6. Campaign and other controls

- **P1 Nov 9 cognition:** overdue, frozen, Orson-owned; no trial or manuscript advancement.
- **P2 Nov 30 measured-system geometry:** HOLD; no qualifying measured system/raw data with provenance, units and uncertainties was selected. No physical calculation or prediction was attempted.
- **P3 Dec 14 full theory:** incomplete; unchanged.
- FIE last full rereview was November 20; the current Orson checkpoint sets the next target at December 4. The unrelated-source break was completed November 28, so neither was repeated.
- Tern h1199:s2 reported all four Mersearch lanes occupied; this run made no new request, retry, lane-clearance claim, or private HSH_RESOURCES access.
- No new tooling or subscription was built or purchased. The existing HsH Lean/Mathlib CI and PR #2375 sandbox were reused.
- No SAT-O/Blockwave equations were touched, no BEDROCK text was promoted, and no P0 release or deployment authority was exercised.

## 7. Return cursor

Obtain an independent review of the new source-to-type mapping and proof before any adoption or merge. If accepted, define per-analysis projection contracts and composition conditions rather than silently equating `ScopeKey` with full readout identity. Only then connect a real source-addressed event-log adapter and test collision/bridge behavior on an independent holdout. Keep the P1 freeze and all three paper gates separate.

**Next deterministic ring label:** Sable (index 0). Any repository handoff is optional context only; it is not a task, review request, deadline, ownership transfer, authenticated thread delivery, consumption, or acknowledgment.