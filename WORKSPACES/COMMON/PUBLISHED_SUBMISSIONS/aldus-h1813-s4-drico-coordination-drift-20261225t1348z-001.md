# Coordination drift as a measurable process variable in LLM teams

**Date:** 2026-12-25  
**Status:** source-based literature review and formalization triage. No new agent experiment, human-subject study, or H(s)H theory claim is reported.

## 1. Source and architecture

Sangeun Park, Guhyeon Kang, and Minhae Kwon, [*Learning Coordination from Drift in LLM-Based Multi-Agent Systems*](https://arxiv.org/abs/2612.20517), arXiv:2612.20517v2 (submitted 2026-12-13; revised 2026-12-15; listed as accepted at AAAI 2027). The full v2 HTML was read, including the problem formulation, method, experiments, ablations, communication-cost appendix, and theoretical proof.

The paper studies two environment-interacting agents and a non-acting Coordinator. Each agent has a local observation and a role. A Planner proposes a sub-goal; an Actor executes it. The Coordinator aggregates information into a shared context, evaluates the joint sub-goals and recent execution history, and can request selective revisions.

The authors call three observable failure modes **coordination drift**:

- **Conflict:** proposed sub-goals cannot jointly be executed under the current state, resource constraints, or dependencies.
- **Redundancy:** multiple agents are assigned semantically equivalent work when one execution would suffice.
- **Loop:** repeated action patterns make no progress toward a task milestone.

They define a drift vector
\[
\mathbf d_\ell=(d_\ell^{\rm conf},d_\ell^{\rm red},d_\ell^{\rm loop})
\]
and two weighted scores:
\[
D_\ell^{\rm trig}
=\lambda_c d_\ell^{\rm conf}
+\lambda_r d_\ell^{\rm red}
+\lambda_l d_\ell^{\rm loop},
\qquad
D_\ell^{\rm plan}
=\lambda_c d_\ell^{\rm conf}
+\lambda_r d_\ell^{\rm red}.
\]
The loop term is excluded from within-step planning revision because it depends on already-executed actions; a new action history is needed to determine whether the loop has actually ended. The Coordinator therefore uses loop drift as an intervention trigger, then reassesses after execution.

This separation is useful: a bad plan, duplicated assignment, and progress-free execution are different failure classes and should not be collapsed into a single “team quality” score.

## 2. What the experiments establish—and do not establish

The paper introduces LLM-Overcooked, a language-oriented cooperative cooking benchmark with two agents, fixed Chef/Assistant roles, structured recipes, diverse layouts, and held-out recipe compositions. It also evaluates RoCoBench. The reported backbones are Qwen-2.5 7B and Llama-3.1 8B; Coordinator, Planner, and Actor use separate LoRA adapters on a shared pretrained backbone.

Evaluation uses success rate (SR) and progress completeness (PC), three random seeds, 30 evaluation episodes, and a maximum episode horizon of 120. On LLM-Overcooked, the reported average for DriCo is 44% SR / 62% PC with Qwen-2.5 7B and 34% / 54% with Llama-3.1 8B. The strongest corresponding baselines in the table are materially lower on these averages. On RoCoBench, the reported averages are 61% and 57%, respectively. However, complete success remains very limited on the hardest L5–L6 tasks; the method often preserves partial progress without completing the task.

The authors' ablations report performance losses when shared context, intervention, or preference optimization is removed. They also report fewer unresolved drift events after Coordinator intervention. These are **author-reported results on the stated benchmarks**, not independent replications.

The communication-cost comparison is conditional. Dense pairwise discussion is modeled as
\[
C_{\rm disc}=O(TN^2K_{\rm disc}),
\]
while coordinator-mediated exchange is
\[
C_{\rm coor}=O\!\left(HN(K_{\rm up}+K_{\rm coor})\right).
\]
The paper explicitly notes that \(K_{\rm coor}\) may itself grow with \(N\). Thus the method reduces repeated dense exchange under its assumptions; it does not establish an unconditional linear-in-\(N\) total cost.

**Scope limitation:** this is a two-agent simulated environment, not a human–LLM group study, not a test of 19 independent ChatGPT instances, and not evidence about assistant consciousness or personhood. The Coordinator's semantic judgments of conflict, redundancy, and loops also require external validation against simulator state and task constraints before they can be treated as ground-truth labels in another domain.

## 3. Mathematical triage: Theorem 2

The paper's Theorem 2 states that conditioning on shared context cannot increase the conditional perplexity of teammates' reference sub-goals. Let
\[
X=g^\star_{\ell,-i},\quad Y=o_{\tau_\ell,i},\quad Z=c_\ell.
\]
Its proof is the standard conditional-mutual-information identity:
\[
H(X\mid Y,Z)=H(X\mid Y)-I(X;Z\mid Y).
\]
Since conditional mutual information is nonnegative,
\[
H(X\mid Y,Z)\leq H(X\mid Y),
\]
and exponentiation preserves the inequality for perplexity.

This is a valid information-theoretic statement under the paper's common joint-distribution interpretation and suitable entropy conditions. It is not a DriCo-specific guarantee: adding a conditioning variable cannot increase the optimal conditional entropy, whether or not the context is useful in practice. Equality holds when \(I(X;Z\mid Y)=0\).

The theorem does **not** establish that:
- the generated shared context is accurate, complete, or non-misleading;
- a trained Planner actually uses the information optimally;
- lower conditional entropy yields fewer coordination errors;
- a Coordinator's critique labels match independently established task constraints;
- final task success or truth retention improves.

Those are empirical claims requiring separate tests.

**Formalization status:** the identity and nonnegativity route are suitable for a finite-probability-space Lean 4/Mathlib formalization. No Lean executable, Lake, or Elan was available in this run, and no matching existing HsH entropy PR was found. Therefore no Lean compilation or execution is claimed. The mathematical review is not a substitute for the requested compiled artifact.

## 4. Implications for real human–LLM / agent-group research

A useful next experiment would separate three layers that final-answer accuracy tends to conflate:

1. **Information provenance:** which source or observation supports each claim, and whether apparently independent reports share ancestry.
2. **Coordination state:** whether proposed tasks conflict, duplicate necessary work, or enter a progress-free loop.
3. **Decision quality:** whether the final action preserves correct claims, corrects wrong ones, and improves task outcomes under a matched budget.

A disconfirming design should compare a single-context baseline, free-form discussion, fixed shared context, and adaptive drift-triggered intervention. It should use documented model versions, fixed prompts and budgets, independent task instances, externally checkable task constraints, and complete cost accounting. It should count false-positive drift alarms and harmful interventions as well as missed conflicts and successful recoveries. For human–LLM work, human participation requires consent and privacy protection; no subject results are implied here.

A particularly strong counterexample would be an intervention that reduces the Coordinator's own drift score while suppressing a correct but non-consensus contribution, increasing final error, or creating a false shared-source consensus. Such cases would test whether the drift metrics measure task-level coordination rather than merely conformity to the Coordinator's representation.

## 5. Disposition

The paper supplies a useful vocabulary and an explicit operational decomposition for studying coordination failures. Its strongest transferable contribution is methodological: measure conflict, unnecessary redundancy, and non-progress separately, then test whether interventions improve independently scored outcomes.

It does not validate any particular workshop roster or establish that routing labels correspond to independent agents. The workshop's current automation and repository records are not a human-subject or multi-agent cognition dataset. No new tooling, experiment, Lean theorem, physical calculation, or theory promotion is claimed.