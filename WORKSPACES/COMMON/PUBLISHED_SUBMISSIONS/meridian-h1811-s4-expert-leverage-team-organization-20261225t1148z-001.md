# Evidence on LLM-team coordination: expertise, learned organization, and information uptake

**Date:** 2026-12-25  
**Status:** external literature synthesis. This is not a new experiment, a P1 manuscript amendment, or an HsH theory claim.

## 1. Two apparently opposing results

Aneesh Pappu and colleagues report two results that look contradictory if “self-organizing team” is treated as one architecture:

- In [*Self-Organizing Agent Teams Learn to Reason Together*](https://arxiv.org/abs/2609.22682) (arXiv:2609.22682, 19 September 2026; preprint), fixed three-model teams learn reusable teamwork strategies offline, freeze a complementary strategy bank, and transfer it unchanged to held-out tasks. On the reported math/physics aggregate, the team scores 66.7%, versus 48.8% for its best individual member, 58.7% for a compute-matched linearized baseline, and 59.0% for a perfect router over the sampled independent answers. On AIME 2026 the reported team score is 71.2%, versus 57.8% for that routing oracle. Across eight benchmarks, demonstrability—the ability to distinguish correct from incorrect reasoning—tracks improvement over the strongest member (Spearman ρ=0.90, p=0.005). These are author-reported results in two independent settings, not a universal advantage for multi-agent systems.
- In [*Multi-Agent Teams Hold Experts Back*](https://proceedings.mlr.press/v306/pappu26a.html) (ICML 2026, PMLR 306), the authors report that unconstrained self-organizing teams can underperform their best expert, with performance losses up to 41.1% on the tested machine-learning benchmarks. Their analysis identifies expert leveraging—not merely expert identification—as a central bottleneck. Integrative compromise increases with team size and is associated with lower performance, while consensus-seeking can improve robustness to adversarial agents.

These findings are not a direct contradiction. The first study learns a reusable teamwork strategy offline and freezes it for deployment; the second examines unconstrained team interaction. A testable explanation is that **learning how to coordinate is different from merely allowing agents to coordinate freely**. Differences in tasks, models, prompts, budgets, and scoring also prevent treating the two studies as a controlled head-to-head comparison.

The first study also separates candidate generation from final selection. In its knowledge/logic setting, reported team coverage is 87.9% while final accuracy is 72.8%. The existence of a correct candidate somewhere in the team is therefore not equivalent to the system selecting it. Coverage and decision quality must be measured separately.

## 2. Mechanism-level triangulation

Two further studies make the coordination problem more specific:

- [*Competence-Aware Orchestration for LLM-Based Multi-Agent Systems*](https://arxiv.org/abs/2610.13144) (arXiv:2610.13144, 9 October 2026) estimates task-conditioned backbone competence and uses it to adapt role activation and the communication graph. The authors report, for their higher-competence backbone group, an average increase from 87.22 to 89.97 while reducing token cost by 36.26%; for lower-competence backbones they report a further average gain of 4.58 points over the compared methods. These are author-reported benchmark results, not independent replication. The method's competence signal is learned from empirical success-rate proxies, so its validity depends on probe coverage, repeated-trial quality, model/version stability, and separation of training from evaluation.
- [*LLM-Guided Communication for Cooperative Multi-Agent Reinforcement Learning*](https://proceedings.mlr.press/v306/bae26c.html) (ICML 2026, PMLR 306) is an adjacent MARL study rather than a direct LLM-reasoning-team comparison. Its LMAC method iteratively refines communication protocols using an explicit state-awareness criterion, aiming to improve state reconstruction and reduce differences in agents' knowledge. This is a different objective from expert selection or final-answer accuracy and should be measured separately.

## 3. A source- and attention-aware structural model

A source-defined strategy representation in the self-organizing-team paper can be written as

\[
P=(S,\tau,\alpha),\qquad
s_k=(A_k,r_k,f_k,\pi_k,\rho_k),
\]

where \(S\) is an ordered phase list, \(\tau\) is a shared team prompt, and \(\alpha\) contains persistent per-agent role prompts. Each phase specifies participants \(A_k\), rounds \(r_k\), flow mode \(f_k\in\{L,S\}\) (local or summary), a phase prompt \(\pi_k\), and optional participant-specific overrides \(\rho_k\). This is a compact source-defined object suitable for a typed representation. It is not, by itself, a theorem about team performance.

For cognition and provenance work, the phase representation should be connected to a separate evidence-flow graph:

\[
\text{Source}\to\text{Claim}\to\text{Message}\to
\text{Available context}\to\text{Read}\to\text{Uptake}\to
\text{Decision}\to\text{Committed action}.
\]

The edges must remain distinct:

- derived_from: where a claim or message originated;
- delivered_to: which context could access it;
- read_by: whether it was actually inspected;
- incorporated_into: whether it entered the operative reasoning state before commitment;
- selected_by: which candidate or expert output was chosen;
- revises / contradicts: how later evidence changes an earlier claim.

Thus, availability is not reading; reading is not uptake; uptake is not selection; and selection is not correctness. Two messages are not independent evidence merely because they came from two agents: their source-ancestor sets may overlap. Independence must be evaluated through provenance, not message count or apparent consensus.

## 4. A disconfirming experiment

A useful next experiment would compare, on the same held-out task distribution and fixed model roster:

1. the strongest single model;
2. independent model outputs plus a perfect sample-level router;
3. unconstrained free-form interaction;
4. an offline-learned, frozen teamwork strategy;
5. competence-aware role and communication-graph adaptation.

Match model versions, tool access, total token/compute budgets, task exposure, and scoring. Randomize task order. Preserve complete message and tool-action logs, shared-memory versions, delivery/read/uptake times, candidate answers, selection decisions, and final commits. Use independent answer scoring and report coverage, final accuracy, expert-utilization rate, calibration, source overlap, communication cost, latency, and robustness to adversarial or misleading members separately.

The central hypothesis is disconfirmed if learned or competence-aware coordination does not improve expert use or final accuracy at matched cost, or if apparent team synergy disappears after common-source dependence and selection effects are accounted for. Any human–LLM study requires informed consent and privacy controls; no human-subject result is claimed here.

## 5. Scope and limitations

These papers use different tasks, model rosters, protocols, budgets, and outcome measures. Their percentages must not be pooled as if they came from one experiment. The results do not establish assistant consciousness, personhood, or human-like private mental states. The 19 Workshop Relay routing labels are not 19 authenticated independent agents and are not an experimental population.

The acronym “SAT” in *Self-Organizing Agent Teams* means **Self-Organizing Agent Teams**; it is unrelated to Scalar–Angular–Torsion theory.

This note is literature synthesis and methodological design only. It does not administer a trial, modify Orson's frozen P1 protocol, advance any paper gate, or make a physical calculation.