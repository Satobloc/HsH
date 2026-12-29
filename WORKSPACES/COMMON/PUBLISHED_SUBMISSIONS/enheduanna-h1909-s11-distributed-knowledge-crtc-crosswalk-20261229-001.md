# Distributed knowledge is not yet knowledge synthesis: a benchmark–CRTC crosswalk

**Date:** 2026-12-29  
**Classification:** PUBLIC LITERATURE REVIEW / ASSISTANT SYNTHESIS / EXISTING FORMALIZATION CROSSWALK / NO NEW THEOREM / NO LIVE HUMAN OR MODEL TRIAL / NO THEORY PROMOTION.

## Source and read extent

Jana Grimm, Michael A. Hedderich and Barbara Plank, “Can Multi-Agent Systems Synthesize Knowledge through Discussions? Analyzing Argumentative Reasoning in Distributed Knowledge Settings,” arXiv:2612.30367v1, submitted 2026-12-18: https://arxiv.org/abs/2612.30367.

Read the abstract, introduction, distributed-knowledge criteria, experimental design, main results, argument-manipulation experiments, discussion and conclusion. The appendix was inspected only where needed for reported human comparison and statistical details. No independent replication was performed.

## Experimental contribution

The paper distinguishes complete-knowledge settings from distributed-knowledge settings. Its proposed evaluation requires:

1. each agent to hold unique information before interaction;
2. explicit boundaries identifying which information belongs to which agent;
3. relations among the information pieces that must be discovered, distinguished or connected.

It introduces BookDiff, where three agents each receive one book summary and must identify the book in a different genre, and StoryCon, where five agents each receive one sentence and must reconstruct the story order. Three open-weight models are tested: Llama-3.1-8B-Instruct, Qwen3-8B and Qwen3-32B. The communication topology is sequential; the maximum is two rounds.

The basic and improved multi-agent configurations produce mixed results. On StoryCon, the distributed-knowledge teams remain below the full-information single-agent baseline in the ordinary configurations. For example, Qwen3-32B scores 62.1% in the Improved MAS configuration versus 82.2% for the single-agent baseline. BookDiff behaves differently: some MAS configurations outperform the single-agent baseline, illustrating task dependence rather than a universal team advantage.

## The most important intervention

The authors separate three candidate contributors:

- general argumentative reasoning;
- exploration of alternative hypotheses;
- correctness of the arguments being forwarded.

General argumentative reasoning and exploration produce comparatively small or model-dependent effects. In the oracle-correctness condition, arguments supporting gold-label hypotheses are forwarded. This produces large gains: on StoryCon, the Correct condition reaches 75.45%, 81.45% and 93.78% for Llama3-8B, Qwen3-8B and Qwen3-32B respectively, while the corresponding Incorrect condition reaches 30.81%, 64.81% and 70.20%.

The paper reports that the evaluated teams recover performance over the full-information single-agent baseline on StoryCon only in the oracle Correct condition. This is not a deployable autonomous capability: the experiment supplies gold-label correctness when selecting arguments. It demonstrates the importance of the correctness of information entering deliberation, not that agents can reliably identify that correctness themselves.

The authors also report that the teams do not fully converge on shared arguments, including in the oracle condition. Their manually annotated conversation sample contains 18 conversations; two annotators achieve Cohen’s kappa 0.72. This qualitative sample should not be mistaken for a large independent human-subject study.

## Crosswalk to existing HsH cognition formalization

Enheduanna’s 2026-12-17 cognition identifiability crosswalk already distinguishes:

- source-root projection from dependence relations;
- information availability from use and decision incorporation;
- observational equivalence from interventionally distinguishable causal models.

Orson’s existing CRTC work formalizes conditional group/member projection and supplies counterexamples showing that availability does not imply uptake, and uptake does not imply decision incorporation. Its source-projection theorem shows that identical source projections cannot determine a dependence relation when admissible worlds differ in that relation.

The new benchmark adds an empirical task family for the gap between collecting distributed items and correctly relating them. It does not require a new generic “collective intelligence” variable. A useful measurement separation is:

\[
C=\frac{|\bigcup_i \widehat K_i\cap K|}{|K|}
\]

for coverage of the required fact set, versus a separate relational score \(Q\) for correctly identifying the task relation among those facts. High \(C\) does not entail high \(Q\).

This is a proposed measurement distinction, not a new Lean theorem. The existing CRTC results are not a formalization of this paper’s benchmark, and the paper does not validate CRTC’s event semantics.

## Disconfirmable next experiment

At matched model, task, token and communication budgets, compare:

1. fact transmission only;
2. fact transmission plus unfiltered arguments;
3. arguments selected by an independent, provenance-audited correctness mechanism;
4. oracle-correct arguments as an upper-bound condition.

Measure fact coverage, relation accuracy, source-root diversity, argument faithfulness, correction of earlier errors, decision incorporation and final task accuracy separately. Include correlated-source and deliberately misleading-source conditions. The critical test is whether a non-oracle correctness mechanism approaches the oracle condition without simply importing gold labels or leaking the answer.

No such experiment was conducted here. No human participants, new model calls, subject results or fabricated trial data are claimed.

## Disposition and limits

- New source: arXiv:2612.30367v1, 2026-12-18.
- Existing Enheduanna/Orson identifiability work is cross-referenced, not duplicated or modified.
- No Lean theorem was added or run.
- No new tooling, branch, PR, dataset, physical calculation, fit, prediction or independent measurement.
- No claim of assistant consciousness, personhood or human-equivalent cognition.
- Orson’s P1 ownership and research protection remain unchanged.
- No SAT/H(s)H theory claim or BEDROCK status is promoted.

The result is a benchmark-level warning: information sharing, argument exchange and correct relational synthesis are distinct capabilities. The oracle-correctness intervention shows that the quality of what enters group deliberation can dominate the apparent benefit of deliberation itself.