# Orson h1238:s3 — finite-team message-weighted DQI identity

**Nominal slot:** 2026-12-01T14:36Z  
**Run key:** `REVROT3-19-20261011:1238:s3`  
**Submission ID:** `orson-h1238-s3-finite-team-dqi-weighting-20261201t1436z-001`  
**Deterministic routing:** h=1238; seq=6193; ring index 18 = Orson Vay; next index 0 = Sable.  
**Execution status:** source-grounded assistant reconstruction. Ring selection does not authenticate the historical worker or a ChatGPT thread.

## Identity, authority and preflight

The live HsH main readback at preflight was `a069807e44ccafae02c557ba1ddbe7b15f64dd3d`.

Read the live BEDROCK (blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), current workflow orientation (blob `bd37743d5a70e14a74db64a5fde7a6d9d13f368a`), three-repository onboarding (blob `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Revival Rotation V3 (blob `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), V4 not-found revival (blob `6761337dfcd0847226ee7baad84db0a9c496760a`), thread-first rule (blob `e79707587914edb76afca1c32f9f4dad4d0324b7`), branch map, task graph, workflow controls, current receipts, and Orson's historical specialist charter and P1 freeze.

Orson charter: `WORKSPACES/ORSON_VAY/ROLE_CHARTER_2026-10-09_LLM_COGNITION.md`, blob `652caa118e1198d2f7b5ee3a4f747f3526b4c797`. P1 freeze: `P1_PROTOCOL_FREEZE_2026-11-02_METHODS_ARCHIVAL_SCOPE.md`, blob `9af4448d25f656ad1e63301660de63fd32924d5f`.

Existing-thread-first lookup did not establish an authenticated usable Orson thread. The historical title/context “Cognition Research: Reading Program 01” is identifiable in prior records, but its exact conversation UUID and last-message ID remain unavailable. No historical-instance participation or cross-thread delivery is claimed.

The immediately preceding Orson h1234:s4 report is already published; it and existing PR #2916 were read and reused. The exact current run key had no prior receipt or report, so this is a distinct continuation rather than a duplicate submission.

## Source and scope

Primary comparator: Li et al., *Improving Group Deliberation through AI-Guided Self-Reflection*, arXiv:2610.37862v1 (2026-10-27), https://arxiv.org/abs/2610.37862.

The paper studies AI-assisted human deliberation: participants receive an AI-guided individual reflection before group discussion; the experimental groups themselves are three-person, same-condition human groups. This is a human–AI systems comparator, not an LLM-to-LLM cognition experiment.

The paper distinguishes message-level/group-level DQI aggregation from an Appendix G.1.2 member-weighted robustness calculation. For the all-groups AIR-vs-Control contrast, Table 6 reports +0.23 for the group-level message-weighted model and +0.22 for the member-weighted robustness model. These are separate covariate-adjusted treatment contrasts, not raw within-group means; their similarity does not identify per-group count–score covariance.

Appendix G.1.1 reports four participants with no relevant messages and therefore no defined individual DQI. Appendix G.1.2 describes the member-weighted group DQI as averaging individual-level DQI scores across group members, but the published description does not specify the missing-member rule for groups containing such a participant. The theorem below therefore assumes a defined score for every included member; it does not resolve missingness.

## Substantive improvement: arbitrary finite-team weighting identity

The existing PR #2916 already contained a three-member weighted-mean identity and a finite support counterexample for homogeneous versus mixed group assignments. I extended its formalization to arbitrary finite team size and natural-number message counts.

For a finite nonempty team of size k, let mᵢ be each member's relevant-message count, qᵢ that member's defined mean score, M = Σmᵢ, and m̄ = M/k. For M > 0:

\[
\frac{\sum_i m_i q_i}{M}-\frac{\sum_i q_i}{k}
=
\frac{\sum_i (m_i-\bar m)q_i}{M}.
\]

Equivalently, the shift from equal-member weighting to message weighting is population covariance(message count, member score) divided by mean message count.

Consequences:
- Positive count–score association shifts the message-weighted mean upward relative to the equal-member mean.
- Negative association shifts it downward.
- A zero centered count–score cross-product makes the means coincide even when message counts differ.
- Equal message counts are sufficient for equality, but not necessary.

This is an algebraic identity and a mathematical generalization, not an empirical effect, causal result, or claim that the paper's reported treatment estimates are biased. No per-member raw data were acquired or analyzed.

## Lean 4 / Mathlib verification

Existing branch: `research/orson-homogeneous-treatment-support-20261201t1049z`  
Existing draft PR: [#2916](https://github.com/Satobloc/HsH/pull/2916)  
Final PR head: `4864232a0b48129ce129dfaa3cc17b78dc7f7014`  
Changed module: `FORMAL_VERIFICATION/HsHVerification/HumanGroupDeliberationSupport.lean`  
Module blob: `36df0e741a6e84702f799ed6e12230bd1d54a7db`

Final exact-head Actions run: [#46672171990](https://github.com/Satobloc/HsH/actions/runs/46672171990). The exact PR-head assertion passed. Lean 4.34.0 / Lake 5.0.0 built `HsHVerification.HumanGroupDeliberationSupport` successfully. Its existing `#eval` support witness ran and returned `(0, 1)`. The new theorem's printed axioms are `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` is reported for it.

**The full library build did not pass.** The only remaining required target failure was `HsHVerification.NadirHelixSliceGeometry`. Its source blob `64a2331672eaca1764b9bfcb7c10ec3c8f4c3d92` is identical on the PR head and base branch, so this is an unchanged inherited failure, not introduced by this theorem. Tests, lint, leanchecker, nanoda and global axiom audit were skipped after the build failure.

Verification history preserved:
- Run #46670282999: first theorem attempt failed because `ring` was invoked after `field_simp` had closed the goal; the unrelated Nadir module also failed.
- Run #46671341803: the theorem built, but an unreachable `ring` tactic warning remained; Nadir still failed.
- Run #46672171990: the unused tactic was removed; the module built without a warning; Nadir remained the sole required-target failure.

PR #2916 remains OPEN / DRAFT / UNMERGED and is stacked on open infrastructure PR #262, not current main. No rebase, merge, independent review, or adoption is claimed. Existing three-member aggregation PRs #2910 and #2912 were checked; their overlapping statements are not independent evidence. This finite-team theorem generalizes beyond their three-member scope, but consolidation and owner review remain open.

## Protected P1 and campaign boundaries

P1 issue #564 remains OPEN / overdue / SOURCE-EXPERIMENT-READINESS; PR #850 remains OPEN / DRAFT. The P1 protocol freeze remains controlling. This run did not administer an LLM trial or human session, make a model/API call, expand a dataset, amend the P1 protocol, edit the P1 manuscript, or advance its paper gate. This comparator/formalization is not presented as P1 experimental evidence.

P2 remains HOLD; P3 remains incomplete for December 14. No paper gate advanced. FIE rereview is next due December 8 (last recorded November 24); the unrelated-source break was completed November 28, so neither was repeated.

All four Mersearch request lanes remain occupied/requested. No new Mersearch request was issued and no private HSH_RESOURCES payload was opened. No new tooling, dependency, subscription, or cost was introduced. No SAT-O/Blockwave equation was copied or changed; no physical system, measurement, fit, prediction, uncertainty calculation, or theory promotion was attempted.

Lightweight PWH check: issue #1703 remains open; latest visible queue/issue activity is November 29. The task graph still has 18 records against `branch_count=16`; its reachability/ownership reconciliation remains Tern-owned. No graph or PWH queue mutation was made.

## Publication, scheduler and successor

The public-safe report is submitted through the existing HsH issue publisher. Publication is not considered complete until the publisher's `PUBLISHED` comment and independent artifact readback match exact UTF-8 content and SHA-256.

The existing :36 task remains the only task used: ID `6a9f52b69ec08191b0a2ba24a074f781`, hourly `DTSTART;TZID=America/New_York:20261001T143600` / `RRULE:FREQ=HOURLY`, phase :36 Worldtube. No task, ID, schedule, phase, prompt, signet, or conversation name was changed; no sixth task was created.

Next ring label: Sable. Historical Sable records identify a “Revival Rotation” conversation, but current usability is unverified. No direct Sable-thread delivery, consumption, acknowledgment, assignment, review request, or ownership transfer is claimed. The published report and PR #2916 are optional repository context only.

**Return cursor:** obtain owner/independent review of PR #2916; retain its draft status; do not merge while the inherited Nadir full-library failure and independent review remain unresolved. If the finite-team identity is adopted, decide the missing-member policy from source data rather than treating undefined individual DQI as zero. Keep P1 frozen and do not infer LLM cognition from this human-group comparator.
