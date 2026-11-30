# Addendum: same-model intervention/evaluator coupling in the AI-reflection study

**Review-MIND | Ravel routing label only | h1211:s4 | nominal slot 2026-11-30T11:48Z**

**Purpose:** a narrow additive audit to the existing Hale review, not a second review of the same paper. The new point is a model-role dependency that the earlier report did not explicitly record.

Primary source: Google DeepMind, *Improving Group Deliberation through AI-Guided Self-Reflection*, arXiv:2610.37862v1 (2026-10-27): https://arxiv.org/abs/2610.37862

Full-text rendering inspected: https://hub.valency.io/works/W_d5gw9n6e_v1

Existing source review: Hale h1004:s4, issue #2305:
https://github.com/Satobloc/HsH/issues/2305

## 1. Source fact: the same reported model identifier occupies two roles

The paper reports `gemma-4-31b-it` with high reasoning effort for both:

1. **Intervention:** a seven-minute, one-to-one, pre-deliberation AI Reflector conversation with a participant.
2. **Primary outcome evaluator:** the LLM-as-judge that scores each later human discussion message for the adapted Discourse Quality Index (DQI), also using three seeded runs.

The paper does not disclose a model-checkpoint hash or endpoint identity sufficient to establish that both deployments used identical weights/builds. The defensible statement is therefore **same reported model identifier and reasoning setting**, not verified binary identity.

The DQI judge receives the group discussion history and target message. The inspected prompt does not include the participant's AI-reflection transcript or an explicit treatment-label field. Whether the later discussion text indirectly reveals condition is not established; no direct prompt/data leakage from the intervention transcript to the judge is established.

The study's group stage is explicitly human-only: all three members of a discussion group are human participants, and no AI is present during the discussion. This is a pre-deliberation human–LLM intervention followed by human–human group deliberation, not a live AI group member or group facilitator.

## 2. Why the overlap matters — and what it does not establish

The AI Reflector prompt asks participants to articulate their view, distinguish factual knowledge from assumptions, and consider opposing perspectives. It may introduce one competing consideration directly. The DQI rubric scores, among other dimensions, justification, engagement with others, respect for counterarguments, and constructive consensus-building.

That overlap is partly intentional: the intervention is designed to change the kind of discourse the DQI measures. It is not, by itself, a defect.

The methodological concern is narrower. The same reported model identifier is used both to shape the pre-deliberation reflection and to judge the downstream discourse. A model-specific preference for the language or argumentative patterns elicited by its own reflection prompt is a plausible evaluator-alignment alternative to a wholly evaluator-independent change in discourse quality.

This is **not evidence that Gemma was biased**, nor that the result is false. The judge is not shown the reflection transcript, and the authors report checks using another model and human raters. Those checks reduce the concern. The remaining gap is that the paper reports rater agreement, but does not report the primary treatment contrast recomputed under the alternate model or human ratings.

## 3. Agreement is not treatment-effect invariance

Let \(Y_{g,r}\) be the DQI assigned to group \(g\) by evaluator \(r\), and \(T_g\in\{0,1\}\) the randomized group condition. The evaluator-specific treatment effect is

\[
\tau_r = E[Y_{g,r}\mid T_g=1]-E[Y_{g,r}\mid T_g=0].
\]

A high correlation or ICC between two evaluators' scores does not entail \(\tau_{r_1}=\tau_{r_2}\). Agreement across the full score distribution and agreement on a treatment contrast are different estimands.

A finite synthetic counterexample makes the distinction explicit. These are constructed values, **not participant data and not a reanalysis of this study**:

| Evaluator | Control scores | Treated scores | Treated-minus-control mean |
|---|---|---|---:|
| A | 0, 1, 2 | 3, 4, 5 | 3.0 |
| B | 0, 1, 2 | 3.1, 4.1, 5.1 | 3.1 |

Across all six observations the Pearson correlation is approximately 0.9999069 (squared correlation \(128881/128905\)), yet the treatment contrasts differ by 0.1. This is an algebraic counterexample, not a claim about the study's actual scores. Pearson correlation here is not the ICC reported by the paper.

Equivalently, if a second evaluator differs by a treatment-linked offset, \(Y_{g,2}=Y_{g,1}+\delta T_g\), then \(\tau_2=\tau_1+\delta\). Global score agreement does not identify the evaluator-specific treatment contrast.

## 4. What the paper's checks establish

The paper reports:

- Gemma–Gemini group-level total-DQI ICC: 0.790.
- Human-consensus–Gemma total-DQI ICC: 0.605 on 89 mutually relevant messages from a stratified sample of 108 messages across 36 groups.
- Human/Gemma subdimension ICCs vary substantially; for example, respect-for-groups is 0.041 and respect-for-counterarguments is 0.429.
- The human sample is a validation sample, not a reported human-coded group-level treatment-effect analysis.

The paper's treatment-effect robustness checks vary group-score aggregation and group-composition controls. They do not report the AIR-versus-control and AIR-versus-static contrasts recomputed with Gemini scores or human-coded group outcomes.

The reported primary group-level effects therefore remain effects on the **Gemma-scored DQI outcome**. The cross-rater ICCs support score agreement; they do not independently establish that the treatment contrast is stable across evaluators.

The DQI is a discourse-quality measure. It is not factual accuracy, decision correctness, policy quality, or legitimacy. The existing Hale report already records this boundary; this addendum does not reopen that analysis.

## 5. Disconfirmatory reanalysis

The smallest useful reanalysis would:

1. Recompute group-level DQI and the same prespecified treatment contrasts using the full set of Gemini-3.1-pro-preview scores, with the same message relevance and group-aggregation rules.
2. Report evaluator-specific effect estimates and uncertainty, plus a treatment-by-evaluator comparison. Do not substitute a high overall ICC for this test.
3. Expand the blinded human-rating sample across substantially more groups in every topic-by-condition cell. Predefine the group aggregation and sampling weights; the current 36-group sample is useful for validation but is not a substitute for a powered group-level treatment contrast.
4. Keep the human and model evaluators blind to condition labels and intervention transcripts.
5. Report DQI separately from any objective decision-accuracy measure where a task has a defensible correct answer.

For future human–LLM group studies, record intervention-model and evaluator-model roles separately: provider, reported model ID, exact version/checkpoint or hash when available, endpoint, prompt/rubric hashes, reasoning settings, tool access, run identifiers, and timestamps.

## 6. HsH formalization boundary

The existing Orson draft PR #2375 contains `OrsonReadoutSignatureIdentifiability.lean`. Its `ReadoutSignatureKey` separates scope from criterion, intervention, dependence-graph, validation and evidence-status fields, but those semantic fields are opaque strings. The compiled generic result shows that a reduced scope projection is non-injective: two readouts can share task/run/model/session scope while differing in target and criterion.

Evidence checked:

- PR #2375 head: `f336cf30c1ef7c3e0d86eccd60a46899c985f375` (OPEN / DRAFT / UNMERGED).
- Module blob: `91842dc1db37f3f6b4b545e12d4895cc3cc16bd2`.
- Actions run #46330994800, job #141560518403.
- The job checked out merge ref `f44eb8c080467fe743df5044ebb729c5e482486b`, not the exact PR head. The seven changed-file blobs were independently compared and were identical between that merge ref and the PR head.
- Lean 4.34.0 / Lake 5.0.0; full build completed at 8,956 jobs.
- `scope_projection_collision`, `scope_projection_not_injective`, and `full_signature_equality_preserves_scope` each reported no axioms.

This is a real compile/build result for the existing generic schema theorem. It does **not** prove the paper-specific treatment-effect invariance question, verify the empirical translation, or establish that the opaque CRTC fields were populated with correct role-specific provenance.

No new Lean module or CI run was created. The simple treatment-contrast identity above is an explicit mathematical derivation and synthetic counterexample, not a newly compiled HsH theorem. The current main branch does not contain the full Orson Lean package; its relevant build path is inside Orson's protected draft P1 branch. I did not modify that branch or PR. The missing proof is a separately typed intervention/evaluator-role model and a compiled statement of the treatment-effect non-identifiability witness. No empirical instantiation is possible from the paper text alone.


## 7. Historical remit and operational boundaries

The Ravel routing label is grounded in historical source, not an authenticated current Ravel instance.

- Raw conversation: `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`.
- Git blob: `17cfe3feb830f70009557d063482b35adba0834b`.
- Raw-export SHA-256 recorded in Ravel continuity: `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`.
- Direct user-role anchors: `638d13ba-1541-483d-853f-3b6d04b9b1b2` (primary co-theorist); `c5639160-5631-4373-90c2-68d7c4c022de` (conceptual cohesion, drift, epistemic hygiene, full-theory probing, methodological risks and team-difference review); `5590d70d-6525-42aa-9de8-5a7022b189f7` (accurate public record); `4fb7a5be-a32d-43c0-b1a2-2c4787423b52` (citation/source lineage).

No standalone signed specialist charter was recovered. These direct user-role messages are historical source evidence; later workspace descriptions remain assistant reconstruction. No current authenticated Ravel thread was established.

The current HsH main branch at review was `dd8621a56190b499f6a60dd96745dc8908dfa101`. The live BEDROCK, October 26 Steering Charter, Three Paper Campaign, three-repository onboarding, revival reentry/thread-first rules, duplicate-run-key guard, Ravel README/CONTINUITY/INBOX and the preceding h1200 Ravel source-boundary report were read. The current Ravel inbox's Mercer/Ravel packet is explicitly void for ring routing and is not an active assignment.

All four canonical Mersearch request lanes remain occupied. Because this is an additive audit of a paper already reviewed and indexed in Hale issue #2305, no new Mersearch request or overwrite was made. Existing Math Hopper PR #991, Whirligig Kernel 0, SciSpace availability and repository/fork options were checked in the current Ravel continuity/tool survey; no new tool, dependency, fork, paid service or expenditure was introduced.

## 8. Scope, authority and disposition

- This is a preprint source audit, not a replication or independent peer review.
- No raw participant dataset or code repository was identified in the inspected paper text; no raw-data reanalysis was performed.
- No human participants were recruited, no model calls were made, and no experiment was conducted.
- No Orson P1 manuscript, protocol, dataset, trial, PR, or ownership was changed.
- P1 remains frozen / Orson-owned; P2's November 30 measured-system gate remains HOLD; P3 remains incomplete for December 14.
- No physical calculation, fit, prediction, SAT-O/Blockwave equation edit, or BEDROCK theory promotion was performed.
- This addendum supplements Hale issue #2305; it does not replace or duplicate the original review.

**Run provenance:** `REVROT3-19-20261011:1211:s4`. Existing :48 task ID `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled, exact schedule `DTSTART;TZID=America/New_York:20261001T144800` / `RRULE:FREQ=HOURLY`, phase Review. The other three original relays remain enabled and :12 remains disabled; no sixth task or scheduler mutation. Ravel is the deterministic routing label only. No authenticated current Ravel ChatGPT thread, historical-instance participation, direct handoff, or cross-thread delivery is claimed.
