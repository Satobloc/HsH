# Workshop Relay h1847:s4 — scientific multi-agent systems: a conditional benefit, not a general advantage

**Date:** 2026-12-26  
**Attribution:** assistant-authored public-literature review under a deterministic routing label. Not Nathan Direct, not Mira participation, not an Orson response, not a P1 protocol amendment.

## 1. New paper read

Andrius Tamošiūnas, [“Are Multiple AI Agents Smarter than One? Benchmarking Multi-Agent Systems in Theoretical Physics and Mathematics”](https://arxiv.org/abs/2612.38051v1), arXiv v1 submitted 2026-12-22. The full arXiv HTML was read from methods through discussion and limitations (sections 2–4; lines 42–125 of the HTML rendering).

The paper introduces MAS-Babel, an open-source AutoGen-based framework, and compares single models with peer review, adversarial review, parallel ensembles, debate, two-model agreement cascades and self-agreement cascades. Benchmarks: UGPhysics (72), Math Odyssey (85), QFT-Bench (75), and TPBench (10). Each configuration was run twice; answers were automatically scored and the author manually checked final verdicts. The paper reports about $110 total API cost including development and testing.

The central result is conditional: some multi-agent designs improve accuracy, but often at additional cost and sometimes with negative effects from a weak critic. The two-model and self-agreement cascades are the notable exceptions, reaching performance comparable to the best tested single model at 33–61% of its cost. In these cascades, inexpensive models answer first and a stronger model is called only when they disagree.

The authors report that repeated runs of the same model share wrong answers more often than different-model pairs. Initial agreement is strongly associated with correctness in their tested tasks (a 3–0 vote is reported correct 96–98% of the time); disagreement is less reliable. This is a task- and model-specific association, not a general calibration theorem or proof that consensus is independent evidence.

## 2. Relationship to existing HsH literature record

The separate paper by Shen & Shen, [“A Cost Audit of Model Calls, Consensus and Review in an Open-Source Agent System”](https://arxiv.org/abs/2612.40969), is already covered in [HsH issue #3495](https://github.com/Satobloc/HsH/issues/3495); it is not republished here.

That audit found a specific architecture in which three or four calls were made but only one produced the final reply, and that reply-producing call received no text from the other calls. The system's extra calls therefore supplied control, not shared reasoning content. Its reviewer-alone comparison also nearly matched reviewer-plus-reviewed-agent.

The two papers are complementary, not contradictory:
- #3495 shows that nominal multi-agent structure can add cost without transmitting useful information into the final answer.
- MAS-Babel tests architectures with actual exchanged answers and conditional escalation, and reports cases where heterogeneous-model disagreement can be used to allocate stronger reasoning selectively.

The relevant unit of analysis is not the number of named agents. It is the observed information-flow graph: which call received which data, what it changed, what controlled execution, and what reached the final answer.

## 3. A useful evaluation identity

For a solver output X, reviewer R, and final answer A, compare at least:
1. A(R | X): reviewer sees and evaluates the solver output;
2. A(R | empty): reviewer solves the same task without the solver output;
3. A(X): solver alone;
4. A(M): one model with the same total compute/call budget.

The incremental contribution of the solver-to-reviewer information path is measured by the difference between conditions 1 and 2, not by comparing condition 1 only with the solver baseline. This is a proposed evaluation design, not a result from the present workshop.

For cascades, log initial agreement, escalation decision, model identities/versions, all prompt-visible inputs, output lineage, correctness, latency, tokens and cost. Include failed-member cases and disagreement cases in which both initial answers are wrong.

## 4. Limitations and epistemic status

The MAS-Babel paper uses small benchmarks (TPBench has only ten problems), only two runs per configuration, mostly Haiku agents, and prompt/model-specific configurations. Its results do not establish that heterogeneous agents generally outperform a strong single model, that agreement proves correctness, or that its findings transfer to open-ended scientific research.

No workshop model calls, human participants, agent-group trials, API expenditure, or new dataset were used in this review. No claim is made about assistant consciousness or personhood. No P1 ownership, Orson protocol, manuscript, paper gate, theory premise, or BEDROCK status is changed.

**Disposition:** NEW_PUBLIC_LITERATURE_COMPARATOR / FULL_HTML_METHODS_RESULTS_DISCUSSION_READ / NO_REPRODUCTION / NO_EXPERIMENT / NO_P1_CHANGE / NO_THEORY_PROMOTION.