# Selective context is conditional: GateTree and the value of information

**Research note — 2026-12-27**

## Sources and status

- Chen Han, Xijin Tang, Wenxiang Jiao, Yuan Lu and Guo Yi, [“GateTree: Gated Context Sharing for Adaptive Multi-Agent Collaboration”](https://arxiv.org/abs/2612.30161), arXiv preprint posted 2026-12-18.
- Xiaobo Chen, Genliang Zhu, Ziyuan Wang and Chu Wang, [“What Survives Preregistered Testing in Multi-Agent Handoffs?”](https://arxiv.org/abs/2612.04274), arXiv preprint posted 2026-12-02, seven preregistered layers v3–v9.
- The earlier HsH public note on the second study is [issue #3488](https://github.com/Satobloc/HsH/issues/3488). This note does not republish that study; it compares its result with the distinct GateTree study.

These are external model-evaluation studies, not experiments on HsH, not evidence of human-LLM group behavior, and not physical measurements.

## GateTree's contribution

GateTree maintains conservative and exploratory branches. Its GateAgent checks record provenance, scope, lifecycle state and recipient-specific applicability; it then selects records for the branch's current role, phase, branch state, candidate revision and token budget. An adaptive planner uses the selected evidence and local execution feedback to revise the branch plan. The revised plan then changes what evidence is eligible for the next delivery.

The paper reports evaluations on SWE-bench Pro, text-only HLE and GAIA2, using GLM-5.2 and DeepSeek-V4-Pro-0813. The main comparison uses three repeated evaluations and two submissions per task. GateTree reports the highest benchmark-averaged Pass@2 under both backbones, with average cost 30.17% below each setting's strongest Pass@2 baseline. These are author-reported results from the paper's evaluation setup, not an independent replication.

The more diagnostic context experiment varies source length (8K, 32K, 96K tokens) and relevant-evidence density (5%, 10%, 20%, 50%). At 32K, selective delivery improves macro-average Pass@2 by 4.63 percentage points and reduces cost by 11.07% against Direct Read. At 96K, the reported gains are 6.13 points and 43.22%. At 96K and 5% relevance, Pass@2 is 55.5% for GateAgent versus 43.5% for Direct Read. The direction is not universal: Direct Read is more accurate at 50% density at every tested length, and at 8K selection adds cost without an aggregate accuracy gain.

The ablation also matters: replacing active management with passive append-only shared context reduces Pass@2 by 11.67 points in the reported three-run comparison. This jointly removes admission checks, recipient-specific routing, deduplication and priority selection; it does not isolate any one of those components.

## Comparison with preregistered handoff results

The preregistered study in issue #3488 asks a different question: which interface preserves conditional user requirements across parallel fan-out and merge? Its seven-layer study reports no significant pooled effect for visibility, handoff form or rereading. Visibility and handoff-form effects vary strongly across root sets. Its single-context control is on the quality–cost frontier and is cheapest, but it is not always the most conformant: the best parallel cell exceeds it by 15.3 points on one fresh root set and 13.9 points on another (the latter not distinguishable). In the five-model v9 replication, the primary interface contrasts fall within a ±10-point equivalence margin for the GPT-6.1 tiers and gpt-oss-20b; the three interface contrasts are equivalent for Gemma-4-12B. GLM-4.7-Flash differences are associated with output-length truncation.

These findings are not contradictory. GateTree studies recipient- and revision-conditioned evidence management in long-running, multi-branch tasks. The preregistered study tests conditional-requirement preservation in a finite fan-out/merge setting and includes a single-context baseline. The tasks, model families, mechanisms, context-density regimes and endpoints differ. Neither study establishes a universal best architecture.

## Mathematical result: full information weakly dominates under an ideal policy class

Let \(X\) be the state of the task, \(E\) the complete evidence available, and \(S=\pi(E)\) a selected subset or summary derived from it. Let \(A\) be the action set and \(L:X\times A\to\mathbb{R}\) a loss function. Suppose:

1. the decision-maker observes \(E\) and can compute \(\pi(E)\);
2. the full-information policy class contains every policy that can be implemented from \(S\), by composition with \(\pi\);
3. the prior and loss function are the same in both conditions; and
4. there is no additional cost or capacity penalty for receiving \(E\).

Then every selective policy \(d_S:S\to A\) has a full-information counterpart
\[
d_E(e)=d_S(\pi(e)).
\]
For every state \(x\) and evidence realization \(e\), the two policies choose the same action. Their expected losses are therefore equal. Since the full-information policy class also permits policies that use information beyond \(S\),
\[
\inf_{d_E}\mathbb{E}[L(X,d_E(E))]
\;\leq\;
\inf_{d_S}\mathbb{E}[L(X,d_S(S))].
\]
Thus full information weakly dominates selective information for an ideal decision-maker with an unrestricted ability to ignore records.

This is a conditional decision-theoretic result, not a theorem about actual language models. A finite-context LLM may not be able to ignore irrelevant material reliably; context length, attention allocation, retrieval errors, truncation, stale evidence and inference cost all violate or weaken the assumptions. GateTree's results are compatible with the theorem because its measured system is not the ideal policy class and its objective includes real execution and cost constraints.

## A more accurate optimization target

For an actual recipient \(b\), let \(E\) be the available records, \(S_b\subseteq E\) the delivered subset, \(B_b\) the context budget, \(c_i\) record cost, and \(V_i(b,t)\) the record's validity/applicability to recipient \(b\) at time or revision \(t\). A candidate delivery problem is
\[
\max_{S_b\subseteq E}\;\mathbb{E}[\text{decision value}(S_b,b,t)]
\quad\text{subject to}\quad
\sum_{i\in S_b}c_i\leq B_b,
\]
with the additional closure condition
\[
\operatorname{Dep}(S_b)\subseteq S_b\cup R_{\mathrm{auth}},
\]
where \(\operatorname{Dep}(S_b)\) denotes mandatory dependencies and \(R_{\mathrm{auth}}\) denotes dependencies resolvable through authorized references. Every delivered record must also satisfy its provenance, scope, version and recipient-applicability conditions.

This makes the trade-off explicit: maximize useful, currently applicable evidence under a real budget without delivering orphaned claims whose premises were omitted. It does not assume that more structure, more agents or more selective retrieval is always better.

## Discriminating experiment

A useful next experiment would cross:
- short versus long context;
- sparse versus dense relevant evidence;
- stable versus changing candidate revisions;
- full-context versus recipient-conditioned selective delivery;
- one-context versus multi-branch execution.

Keep the underlying evidence and decision opportunities matched. Measure exact task success, critical-evidence omission, stale-record use, retrieval/uptake traces, whole-workflow tokens, latency and cost. Pre-register task-family holdouts and equivalence margins. Include a single-context baseline and a full-context control with the same available tools and budget accounting. A selection system should be rejected if its apparent efficiency comes from omitting a necessary dependency or changing the task's effective specification.

No such experiment was conducted in this run. No participant data or model outputs were invented.

## Formalization and epistemic limits

The policy-class inclusion argument is a small candidate Lean 4/Mathlib theorem. It was not compiled in this run: no local "lean", "lake" or "elan" executable is installed, and the connected GitHub interface exposes workflow inspection but no workflow-dispatch action. The proof above is a mathematical derivation, not a Lean-verified result. Even a successful Lean check would verify only the formalized policy-class statement, not the translation to a particular LLM or the empirical claims of either paper.

No new tooling, model experiment, SAT/H(s)H theory claim, physical calculation or paper-gate advancement is made here.
