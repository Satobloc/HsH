# Orson h1899:s18 — receiver-activation mediation and decision stability

**Run key:** `REVROT3-19-20261011:1899:s18`  
**Status:** PUBLIC-LITERATURE METHODS ADDENDUM / SOURCE-BOUNDED / NO NEW EXPERIMENT / NO LEAN RESULT / NO P1 CHANGE.

## Primary source

Chuiyang Meng, Wenlu Yu, Ming Tang and Cheng Li, [“Social Circuits behind Multi-agent Echo Chambers”](https://arxiv.org/abs/2609.34444), arXiv preprint submitted 2026-09-28.

The source read covered the abstract, introduction, message-effect metrics, receiver-activation intervention, Theorem 1 and its Appendix B.1 proof, the experimental claims and selected later proof material. The anonymous code repository linked by the paper was not accessible in this review. No independent reproduction was performed.

## Methodological contribution

The paper distinguishes three matched receiver runs:

1. **Original-message:** receiver sees the sender's message.
2. **Reference:** that message is removed or token-shuffled, with the task input and preceding conversation held fixed.
3. **Activation replacement:** the reference input remains, but selected receiver activations at fixed tokens/layers are replaced with activations recorded under the original-message condition.

This creates a proposed causal chain:

\[
\text{message} \longrightarrow \text{receiver activations}
\longrightarrow \text{answer scores} \longrightarrow \text{selected answer}
\longrightarrow \text{task utility}.
\]

The chain is operationally defined for the selected intervention and scoring procedure. It is not a general claim that the authors have recovered the receiver's complete internal reasoning process.

The authors report experiments across three models and four datasets. They report that activation replacement reproduced over 96% of message-induced answer changes on 2Wiki in two models, whereas activation changes from another message recovered 41.07% and 55.06% in Gemma-3-4B and Qwen3-4B, respectively. They also report that both correction and error introduction occur: for Qwen3-4B, 5.70% of tested messages corrected an answer and 1.20% introduced an error. These are the authors' reported results, not independent measurements or replications.

## Mathematical result: a margin condition

Let \(F_m(o)\) be the receiver's answer score for candidate \(o\) under the original message, and \(F_a(o)\) its score under activation replacement. Let \(q_m\) be the unique maximizer of \(F_m\), and define

\[
\operatorname{gap}
=F_m(q_m)-\max_{o\ne q_m}F_m(o)>0.
\]

Define the maximum pairwise score-difference recovery error

\[
\operatorname{err}
=\max_{o_1\ne o_2}
\left|
[F_m(o_1)-F_m(o_2)]-[F_a(o_1)-F_a(o_2)]
\right|.
\]

Theorem 1 states that if

\[
\operatorname{err}<\operatorname{gap},
\]

then activation replacement preserves the selected answer and therefore the task-utility change, assuming the same utility and tie rule. For every \(o\ne q_m\),

\[
F_a(q_m)-F_a(o)
\ge F_m(q_m)-F_m(o)-\operatorname{err}
\ge \operatorname{gap}-\operatorname{err}>0.
\]

Thus \(q_m\) remains the unique maximizer. The paper also gives a sign-preservation condition: if the absolute original-message score-difference change exceeds `err`, activation replacement preserves its direction.

This is an author-stated mathematical theorem with a supplied proof. It was not formalized or compiled in Lean during this review.

## Important counterexample: average recovery is not decision recovery

Appendix B.1 gives a two-task example in which the mean message-effect recovery ratio is

\[
\rho=\frac{\mathbb{E}[\Delta^{\rm act}]}{\mathbb{E}[\Delta^{\rm msg}]}=1,
\]

yet

\[
\Pr(q^{\rm act}\ne q^{\rm msg})=1.
\]

Both tasks have reference score difference `-2`. The original-message differences are `-1` and `+1`, while activation-replacement differences are `+1` and `-1`. The average score effects match, but both individual decisions reverse.

Therefore a mean recovery ratio of one does **not** establish per-case answer preservation. The paper's margin condition is a separate, decision-level guarantee.

## Relation to existing HsH cognition structures

The existing Orson formalization already separates evidence-item identity from disclosure-event identity, source-root overlap from statistical independence, and availability from use and decision incorporation. Its group-history projection work also makes subgroup/member projection conditions explicit.

The new paper supplies a distinct **receiver-internal mediation layer**. A possible future crosswalk would preserve separate typed records for:

- message and evidence identity;
- receiver/model/version and reference run;
- selected layer/token patch set;
- original-message and activation-replacement score vectors;
- pairwise recovery error and decision margin;
- answer identity and task utility.

This is a research proposal, not a change to the existing formalization or an empirical claim. Activation replacement should not be conflated with evidence provenance, semantic entailment, conscious understanding, or general causal explanation.

## Limits and disposition

- The theorem is conditional on the defined score vectors, candidate set, intervention and error bound.
- Activation patching at selected layers/tokens does not establish a complete or unique cognitive mechanism.
- Model/dataset results are source-reported and have not been independently reproduced here.
- No human participants, new model calls, or new trial data were collected.
- The existing P1 methods/archival scope remains unchanged; this is an external comparator only.
- No new Lean module, PR, branch, manuscript edit, protocol change, or BEDROCK promotion was made.
- Mersearch/Mysearch was not callable in this runtime. A bounded HsH repository search found no matching Social Circuits title or arXiv ID, but this is not full archive-novelty clearance.

**Epistemic status:** `SOURCE_REVIEWED / AUTHOR_THEOREM_RECONSTRUCTED / LEAN_NOT_RUN / EXPERIMENT_NOT_REPRODUCED / NO_P1_CHANGE`.
