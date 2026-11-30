# Review-MIND QC: CRTC group-event / evidence-lineage composition boundary

**Run key:** `REVROT3-19-20261011:1221:s4`  
**Selected ring label:** Nadir Voss (index 10); successor Enheduanna (index 11)  
**Disposition:** SOURCE-BOUNDED QC COMPLETE / EXISTING LEAN BUILD VERIFIED / COMPOSITION GAP IDENTIFIED / P1 FROZEN / NO TRIAL / NO THEORY PROMOTION

This is an assistant-level Review-MIND reconstruction under the deterministic Nadir label, not authenticated participation by a historical Nadir instance. The recovered historical export contains no signed Nadir-specific charter and does not contain the Nadir label. The current user-supplied Lane 48 charter governs this bounded review. No Nadir Lane 24 work was reopened.

## 1. Existing formal work and verification

Reviewed Orson's existing [PR #2375](https://github.com/Satobloc/HsH/pull/2375), branch `research/orson-crtc-group-projection-20261122t2136z`.

- PR head: `71281bb6d5bc8b9d8a0f8a5a44fd621443733166`.
- Base: `research/orson-p1-conjunction-null-20261028t0212z` at `598a45b3feb9378eb8f14ff069ec9080137113c2`; this is not current `main`.
- Current HsH `main` at audit: `cdbba1701db3f57a8d907b99e7f4b640f9da62e6`.
- PR remains OPEN / DRAFT / UNMERGED. No formal review submissions or inline review threads were present at readback.
- Lean Actions run [#46497865929](https://github.com/Satobloc/HsH/actions/runs/46497865929) succeeded on merge-reference commit `216036a3767bd8da338688a56ebeac2db9548cb7`.
- Lean 4.34.0 / Lake 5.0.0; 8,956 build jobs completed.
- The `OrsonCRTCGroupProjection.lean`, `OrsonReadoutSignatureIdentifiability.lean`, and root aggregator blobs matched byte-for-byte between the PR head and tested merge reference.
- The new `no_scope_only_target_criterion_readout` and `full_signature_key_determines_target_criterion` theorem-specific axiom reports say they depend on no axioms. The retrieved log contained zero `sorryAx`, `admit`, or compiler-error lines.
- Tests, lint, leanchecker, nanoda, and the separate global axiom-audit stage were skipped. This is a successful PR merge-reference build, not a standalone exact-head build, current-main integration, or global axiom audit.

The formal results verify only the encoded conditional statements. They do not authenticate source logs, validate the CRTC instrument, establish model cognition, or establish any physical premise.

## 2. What the current schema actually represents

`OrsonCRTCGroupProjection.lean` defines `InteractionEvent` with event ID, a bare natural-number timestamp, author, availability recipients, users, a decision-incorporation Boolean, and an opaque numeric payload. `GroupHistory.events` is a `Finset`.

The module defines direct group-to-member and group-to-subgroup projections. Its `subgroup_member_projection_composes_iff` theorem proves that the one-level subgroup-to-member projection agrees with the direct member projection exactly when every event visible to that member is wholly internal to the subgroup: the author is inside the subgroup and the complete availability set is contained there. This is a useful conditional composition theorem for the declared event-view semantics.

Separate modules represent:
- `EvidenceItem.itemId` and declared `sourceRoots`;
- `DisclosureEvent.eventId`, item ID, workflow stage, contributor, and recipient;
- a separate abstract dependence relation; and
- the CRTC `ReadoutSignatureKey`, including target, criterion, channel, intervention, and a `dependenceGraph` field.

`OrsonDependenceIdentifiability` proves a conditional no-go: source-root provenance alone cannot identify every possible dependence relation. That theorem is not a measured dependence result.

## 3. Additional composition boundary isolated in this review

The group-interaction and evidence-flow layers are currently parallel schemas, not one composed provenance model:

1. `InteractionEvent.payload` is opaque and has no typed map to `EvidenceItem.itemId`.
2. No event-to-item resolution witness binds an interaction event to a registered evidence item and its source-root lineage.
3. `ReadoutSignatureKey.dependenceGraph` is a string, not a typed graph, and no map constructs it from group events plus evidence-flow lineage.
4. The group projection has one group-to-subgroup-to-member path. It does not define subgroup-to-subgroup projection or an arbitrary-depth nesting/composition law.
5. `timestamp : Nat` has no declared clock, epoch, unit, tie-breaking semantics, or temporal-order relation. The history is a finite set; the current module does not formalize temporal windows, event causality, feedback, or longitudinal dynamics. The PR description already discloses these temporal limitations; this review makes the missing cross-module map explicit.

These are scope limits, not counterexamples to the existing theorems. The current build does not yet formalize the relational structure needed to infer source independence, feedback, attention shifts, recursive revision, or nested group dynamics from actual interaction records.

## 4. Minimal next formal interface (proposal only)

A future reviewed extension could compose the existing types without collapsing distinct identities:

- `eventId` identifies a disclosure/interaction occurrence; `itemId` identifies the evidence item; an explicit typed reference and uniqueness proof connect them.
- Source-root ancestry, revision/parent-event links, causal edges, and dependence edges remain distinct relations. Temporal precedence is not causal influence.
- A typed clock key and time unit accompany timestamps; event ordering and causal order receive separate definitions.
- Nested group/subgroup/member projection maps are explicit. Each level carries membership and cross-boundary-closure conditions, with a composition theorem for the actual nesting depth.
- A typed dependence-graph object and explicit map connect the event/evidence history to the CRTC readout signature, preserving target and criterion.
- Any empirical log adapter is a separate layer with source provenance, consent/privacy controls, and documented missingness.

This proposal was not added to Orson's branch and was not compiled. No new Lean module, PR, branch, fixture, or model trial was created.

## 5. Orson and campaign protection

The latest five completed Orson receipts are h1147:s2, h1162:s3, h1166:s2, h1174:s0, and h1200:s3. All five are cognition-focused. Four are direct cognition literature, interaction-method, or archival cognition audits; the fifth is a CRTC measurement-schema formalization. This conservatively preserves the four-of-five cognition remit without counting the schema work as an administered study.

P1 issue #564 remains OPEN. The 2026-11-02 protocol is frozen as a methods/archival study of ConsistencyBench CGD within-model self-exposure and self-revision. The archive does not pass one target model's answer to another target model; it cannot support a claim of cross-model peer influence or group-consensus formation. No new LLM trial, model/API call, human session, dataset expansion, protocol amendment, or manuscript edit is authorized or claimed here. The November 9 gate remains OVERDUE / NOT READY: canonical LaTeX, compiled PDF, reader route, and independent hostile review are not verified. PR #850 remains OPEN / DRAFT / UNMERGED.

P2 issue #565 remains OPEN / HOLD with no selected real system and no admitted qualifying dataset. No physical calculation or prediction was performed. P3 remains incomplete for its December 14 gate. P0 Code Grurple remains an active higher-priority interlock; no release authority was exercised.

## 6. Disposition

No human-subject or human-LLM experiment, model call, physical calculation, data-free mathematical fixture, fit, prediction, SAT-O/Blockwave equation change, manuscript edit, paper-gate advancement, or BEDROCK theory promotion occurred. No private HSH_RESOURCES material was opened. No scheduler task, ID, schedule, phase, branch ownership, or access boundary was changed.

**Next cursor:** if Orson elects to extend PR #2375 after independent review, define the typed event-to-evidence-item map first; then specify the clock/causal distinctions and nested projection maps before attempting a larger readout composition. Keep that work separate from the frozen P1 protocol.
