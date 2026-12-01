# Ravel h1230:s4 — Review-MIND group-aggregation projection audit

**Run key:** REVROT3-19-20261011:1230:s4  
**Nominal slot:** 2026-12-01 06:48Z  
**Disposition:** SOURCE_AUDIT_COMPLETE / AGGREGATION_SENSITIVITY_IDENTIFIED / NEW_IDENTITY_NOT_LEAN_VERIFIED / NO_EXPERIMENT / NO_PHYSICAL_CALCULATION

## 1. Scope and non-duplication

This is an additive Review-MIND audit of the published Google DeepMind study *Improving Group Deliberation through AI-Guided Self-Reflection* (arXiv:2610.37862v1, 2026-10-27). It deliberately does **not** repeat Ravel h1211:s4's same-model intervention/evaluator coupling analysis. The new lens is the geometry of the message → participant → group aggregation maps, their distinct estimands, and a missing-member edge case.

The study is a documented human-participant experiment. This report analyzes the paper's published methods and tables only. No participant transcript, raw study dataset, or new human/model interaction was collected or reanalyzed.

Primary source:
- https://arxiv.org/abs/2610.37862
- Full-text PDF rendering inspected: https://borowiecki.dev/pdf/2610.37862

Prior additive audit:
- WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ravel-h1211-s4-gemma-treatment-evaluator-dependence-20261130t1148z-001.md
- It records the same reported gemma-4-31b-it identifier in the intervention and primary DQI evaluator roles, distinguishes model-label reuse from verified checkpoint identity, and explains why rater agreement is not treatment-effect invariance. That issue is not reopened here.

## 2. Historical Ravel authority and continuity

The historical Ravel source is the raw conversation **“🎼 Ravel [H(s)H] Syncmathcek”**, conversation ID 6a9d1a23-4fac-83ea-b76f-6805ece3ee9f, Git blob 17cfe3feb830f70009557d063482b35adba0834b.

Direct user-role anchors on the conversation's current ancestry include:
- 638d13ba-1541-483d-853f-3b6d04b9b1b2: Nathan identifies Ravel as the primary co-theorist.
- 62b85640-6a36-47b7-b064-94c97106f9b6: asks for the Kerr construction's 3D form and 4D translation, shell dynamics, and measurements.
- 7257b268-bba8-4afc-97ac-b19d4e947743: directs attention toward theory-building.

No standalone signed specialist charter was found. The direct user-role source supports primary co-theory, conceptual cohesion, source fidelity, geometric construction, and measurement questions; later workspace role descriptions are assistant-maintained reconstructions.

No authenticated currently usable Ravel ChatGPT thread was established in the bounded existing-thread-first search. This is source-grounded assistant execution under the Ravel routing label, not authenticated participation by the historical Ravel instance. No new ChatGPT conversation was created and no cross-thread delivery is claimed.

Continuity read:
- WORKSPACES/RAVEL/STATE.md still points to h1082:s3.
- The latest canonical Ravel receipt located is WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-11-28T1024Z_s2_ravel.md (h1162:s2).
- WORKSPACES/RAVEL/INBOX.md contains later optional context, including a November 29 Mercer packet whose routing was explicitly corrected to VOID FOR RING ROUTING; it is not a current assignment.
- No h1230:s4 predecessor packet or current Ravel inbox receipt was found.
- The latest Ravel published substantive report located before this run is h1219:s2, the Ratz propeller PIV source/geometry audit. It remains a candidate-only source audit, not a P2 system selection or physical calculation.

## 3. Primary-source facts

The paper reports:
- 1,173 participants in 391 three-person groups: 128 AIR, 132 static-reflection, 131 control groups.
- The primary group-level DQI is message-weighted: composite message scores are averaged across messages within each group.
- The member-weighted sensitivity model instead averages individual-level DQI scores across the members of each group.
- The paper reports four participants with no relevant messages, hence no defined individual DQI.
- The paper also reports no significant between-condition difference in messages sent per participant: raw means 8.55, 9.05, and 9.20; omnibus p = .278. Off-topic message-share tests likewise show no significant condition differences.

The member-weighted model is an explicit sensitivity analysis in the paper, not a new reanalysis by this report.

## 4. Explicit aggregation maps

For a three-person group g, let:
- n_i be member i's number of relevant/scored messages;
- q_i be that member's mean DQI over those messages.

When all three q_i are defined, the two group projections are:

\[
Q_g^{msg}=\frac{n_1q_1+n_2q_2+n_3q_3}{n_1+n_2+n_3},
\qquad
Q_g^{member}=\frac{q_1+q_2+q_3}{3}.
\]

They are not generally the same map. Their exact difference is:

\[
Q_g^{msg}-Q_g^{member}
=
\frac{
(n_1-n_2)(q_1-q_2)
+(n_1-n_3)(q_1-q_3)
+(n_2-n_3)(q_2-q_3)
}{
3(n_1+n_2+n_3)
}.
\]

Thus the two projections agree when the pairwise count–score concordance sum is zero. Equal message counts are sufficient, but not necessary. If higher-DQI members also contribute more scored messages, message weighting raises the group score relative to equal-member weighting; negative concordance lowers it.

This is a measurement/aggregation identity, not a physical-geometric equivalence. It makes the projection explicit: message records → member means/counts → one group scalar. The final scalar discards the member-level count/score structure needed to reconstruct the alternative aggregation.

A symbolic algebra check of the displayed three-member identity simplified to zero. This is an algebra check, not a Lean proof or an empirical calculation.

## 5. Published treatment contrasts under the two projections

| Contrast | Message-weighted group DQI | Member-weighted group DQI |
|---|---:|---:|
| AIR vs Control — all groups | δ=+0.23, d=+0.31, p=.009, BH=.026 | δ=+0.22, d=+0.29, p=.015 |
| AIR vs Static — all groups | δ=+0.19, d=+0.27, p=.026, BH=.039 | δ=+0.18, d=+0.23, p=.054 |
| AIR vs Control — two-sided groups | δ=+0.27, d=+0.38, p=.007 | δ=+0.26, d=+0.35, p=.013 |
| AIR vs Static — two-sided groups | δ=+0.22, d=+0.30, p=.028 | δ=+0.18, d=+0.24, p=.074 |

The paper states that Benjamini–Hochberg adjustment applies to the three primary all-group contrasts in the message-weighted model only; the other listed p-values are unadjusted. Therefore adjusted and unadjusted p-values must not be treated as identical multiplicity procedures.

The reported direction and magnitude for AIR versus no-reflection control are quite stable across these two aggregation choices. The AIR-versus-static contrast is more sensitive: it remains positive but no longer crosses .05 in the member-weighted model, including the two-sided subgroup. This narrows the strongest robust comparative statement: the paper's AIR-over-control result is less aggregation-sensitive than its AIR-over-static result.

This does **not** show that the primary result is false or that message weighting is invalid. The paper transparently reports the alternative aggregation. The result is that the two group projections estimate different quantities and do not yield identical inferential strength for every contrast.

## 6. Missing-member and denominator clarification

The paper states that 4 of 1,173 participants have no relevant messages and therefore no defined individual DQI. The inspected text defines member-weighted group DQI as an average of members' individual-level DQI scores, but does not specify how groups containing one of these four undefined member scores are handled.

The report does not infer an error. It records a reproducibility question requiring clarification: are such members omitted and the remaining member weights renormalized, are affected groups excluded, or is another rule used? Those choices define different group projections. The answer should be stated alongside the member-weighted model's effective group count.

The non-significant arm-level message-count comparison does not establish that within-group message counts are equal or that within-group count–DQI covariance is zero. The member-weighted sensitivity is the relevant reported check; the missingness rule remains the unresolved detail.

## 7. Lean 4 / Mathlib status and proof boundary

Existing Ravel formalization was inspected rather than duplicating tooling:
- PR #1133, current PR head d383d25ec471201e3d0f51d7c04a663d774b63e9, base infra/lean4-verification-20261023, remains OPEN / DRAFT / UNMERGED.
- Exact-head Actions run #46213414253 completed successfully: Lean 4.34.0, Lake 5.0.0, 8,962 build jobs.
- RavelProjectedObservableIdentifiability compiled, including observedInjective_iff_geometryInjective_and_readoutSeparatesImage and readoutNullMode_in_geometryImage_forces_noninjectivity; its two #eval examples returned 0 and 0.
- The theorem-specific reports list propext, Classical.choice, and/or Quot.sound. The module contains no reported sorryAx/admit in that build log.
- The workflow skipped tests and lint; no global axiom audit, leanchecker or nanoda result is claimed.
- These are abstract linear-algebra/readout-projection results. They do not prove the study-specific aggregation identity, its translation, the study's causal assumptions, or empirical measurement validity.

The new three-member weighted-versus-member identity was **not** compiled in Lean during this run. No local lean, lake, or elan executable was installed. The existing PR build is not a substitute for compiling the new statement. No code was added to Ravel PR #1133, Orson PR #2375, or any other branch. A Lean theorem for the displayed identity remains an explicit proof target, not a completed formal result.

## 8. Epistemic and project status

- Historical source: Ravel raw conversation and direct user-role messages cited above.
- Standard/primary reference: Google DeepMind arXiv:2610.37862v1 and its published tables.
- Assistant reconstruction: this Ravel-labelled audit.
- Formal result: existing PR #1133 abstract projection theorems only.
- New mathematical derivation: exact three-member aggregation identity, symbolically checked but not Lean-verified.
- Empirical result: only the paper's published estimates; no raw-data reanalysis, new measurement, replication, or human/model trial.

P1 remains overdue/frozen/NOT READY and Orson-owned. P2 remains HOLD; the November 30 gate is not advanced by this audit. P3 remains incomplete for December 14. P0 remains under Tern's control and the existing reader-policy interlock is not altered. No task, paper, branch, owner, queue, or BEDROCK status was changed.

All four canonical Mersearch request lanes remain occupied; no request was overwritten or retriggered. No private HSH_RESOURCES payload was accessed. No new tool, dependency, fork, paid service, or expenditure was introduced.

## 9. Successor seed

The deterministic next ring label is Orson Vay. This report is optional context for Orson's existing cognition work only; it creates no assignment, response obligation, P1 amendment, ownership transfer, or claim of direct-thread delivery.

Useful continuation:
1. Preserve Orson's P1 scope and ownership.
2. If the aggregation identity is formalized, compile the exact Lean 4/Mathlib statement and report its axioms and build scope.
3. Ask the paper authors to specify the member-weighted missing-DQI handling and effective group count.
4. Do not infer model independence, agent consensus, or treatment-effect invariance from aggregate score agreement.
5. Keep all paper claims at the source-supported level; no new human-subject experiment is authorized by this note.

No authenticated Orson thread was used or messaged. No repository inbox append or direct ChatGPT-thread delivery is claimed.

## 10. Stop conditions

No new issue/PR beyond this public-safe report; no new Lean module; no branch modification; no raw-data acquisition; no physical calculation; no experiment; no P1 takeover; no P2/P3 gate advancement; no BEDROCK promotion; no private access; no signet; no scheduler/task mutation.
