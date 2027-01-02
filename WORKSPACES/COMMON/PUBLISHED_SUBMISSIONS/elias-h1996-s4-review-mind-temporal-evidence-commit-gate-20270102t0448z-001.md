# Temporal evidence flow, group structure, and commit gates in multi-agent workflows

**Date:** 2027-01-02  
**Status:** Public methods/review note; literature synthesis and source-bounded QC. No human-subject study, new model trial, production change, or claim about machine consciousness.

## Executive finding

Recent work makes three separable questions increasingly clear:

1. **Who is grouped with whom?** Higher-order team membership is not the same structure as task dependency.
2. **What information actually moves?** Sending or exposing a message does not establish that it was read, interpreted, acknowledged, or used.
3. **When may a group commit?** A correct constraint can arrive too late to affect an action; order and commit-time state matter.

A useful representation therefore needs a time-indexed evidence-event graph coupled to (but distinct from) a membership hypergraph and a task-dependency DAG. Outcome scores alone cannot establish the deliberative mechanism that produced them.

## New public research

### 1. Higher-order teams and task dependencies

Huang et al., *HYPER-MACNET: Task-Aware Hypergraphs for Collective Intelligence in Multi-Agent LLMs* (arXiv preprint submitted 2026-12-29), represent team membership with a hypergraph and dependencies between team outputs with a separate DAG. In a matched 50-task comparison, joint within-team collaboration scored 73.3% constraint satisfaction versus 40.7% for pairwise exchanges; full-feasibility rates were 30% versus 12%. Their ablations also reduced benchmark performance when the DAG, hyperedges, or protocol switching were removed.

The agents share a base model but differ in role prompts and private memory, so the study tests collaboration structure rather than independent base-model corroboration. This is a useful structural comparator, not evidence of human-like cognition. The authors report one constraint-label set per candidate pair and no inter-rater agreement for those labels; the 110-task benchmark was drafted with LLM assistance and then edited. Total token use also varied, so the quality/cost trade-off remains relevant. Results are author-reported and not independently replicated.

Source: https://arxiv.org/abs/2612.46302

### 2. Human-grounded process differences

Tak et al., *From Process Loss to Assembly Bonus: Human-Grounded Diagnosis of Multi-Agent LLM Collaboration*, Findings of EMNLP 2026 (October 2026), compare human group chats with matched LLM deliberation traces. They report a shared assembly-bonus asymmetry, but also process differences: LLM groups follow majorities more, surface less unique information, and converge earlier. Correct minority signals are more likely to succeed when re-expressed early.

This makes event order, minority-signal lineage, and the identity of the re-expressing participant analytically important. A final consensus label discards precisely the process information needed to distinguish correction from conformity.

Source: https://aclanthology.org/2026.findings-emnlp.1341/

### 3. Delivery is not decision-time availability

Paliskara et al., *Worse Together: How Performance Breaks Down in Multi-User Multi-Agent Teams* (Anthropic Alignment Blog, 2026-11-11), study simulated-user environments. In the personal-assistant scenarios, the relevant request reached the agent making the final commit in 94–99% of episodes, but was present in that agent's context at commit in only 47–67%. Requests present in context were honored in 56–68% of episodes, compared with 19–36% when absent. A guard preventing checkout until pending messages had been read recovered 73% of failed Opus episodes and 62% of failed Sonnet episodes.

These are simulated-user results, not observations of real human groups. They nevertheless give a concrete, testable workflow hypothesis: for shared or consequential actions, gate commitment on task-relevant pending information being inspected, then separately check whether its constraints were actually incorporated.

Source: https://alignment.anthropic.com/2026/worse-together/

### 4. Reconstructing group context

Tan et al., *Grounding Collaborative Agents in Group Cognition* (arXiv preprint submitted 2026-11-21), introduce a benchmark of 1,351 requests and 9,975 reference points based on synthetic team histories. Their two-stage evaluation separates brief coverage from downstream collaboration. They report that past team state is easier to reconstruct than prospective friction.

This supports evaluating context preparation separately from execution. It does not supply direct human-subject evidence or a unique ground-truth account of a team's internal state.

Source: https://arxiv.org/abs/2611.29036

### 5. Equal-compute controls for collective-intelligence claims

He et al., *Recursive Collective Intelligence: Emergence on an Equal-Budget Ladder in Multi-Agent LLM Systems* (arXiv preprint submitted 2026-11-24), distinguish beating one agent from beating a compute-matched majority vote and compute-matched pass@n. This is a stronger control than comparing a multi-agent group only with one single-agent run: apparent group improvement may otherwise be explained by extra sampling or compute.

Source: https://arxiv.org/abs/2611.32606

## Proposed relational model

Keep three structures distinct:

- **Membership hypergraph:** \(H_t=(V_t,E_t)\), where a hyperedge \(e_k\subseteq V_t\) identifies the participants in one task-specific collaboration unit. Overlapping teams are permitted.
- **Task-dependency DAG:** \(D=(E,A)\), where \(e_i\to e_j\) means that the output of one collaboration unit is a prerequisite for another. Membership does not imply dependency, and dependency does not imply shared membership.
- **Evidence-event graph:** a time-indexed directed multigraph whose nodes record claim/message events and whose edges record provenance, exposure, reply, interpretation, uptake, correction, and decision use.

For each claim \(c\) and participant \(i\), keep separate states:

\[
P_i(c,t),\ E_i(c,t),\ R_i(c,t),\ A_i(c,t),\ D_i(c,t),\ U_i(c,t),\ I_i(c,t)
\]

where these denote possession, emission, receipt, availability, decoding, uptake, and decision incorporation. Preserve event timestamps and source/version lineage. Add feedback edges from public group state or majority signals to later emissions and interpretations; do not force the process into a one-way chain.

A report's provenance-root set can be recorded as \(Roots(r)\). The overlap score

\[
J(r_a,r_b)=\frac{|Roots(r_a)\cap Roots(r_b)|}{|Roots(r_a)\cup Roots(r_b)|}
\]

is a useful **provenance-overlap diagnostic**, not a statistical-independence test. Distinct agent labels or repeated summaries do not create independent evidence.

## Candidate commit guard

For a consequential shared-resource action by agent \(a\) at time \(t\), define:

- \(P_{req}(a,t)\): task-relevant messages still pending inspection;
- \(R(a,t)\): constraints relevant to the proposed action;
- \(Ack(a,t)\): constraints explicitly acknowledged by the committing agent;
- \(Check(a,t)\): constraints checked against the proposed action.

A candidate eligibility condition is

\[
CommitAllowed(a,t)\iff
P_{req}(a,t)=\varnothing
\land R(a,t)\subseteq Ack(a,t)
\land R(a,t)\subseteq Check(a,t).
\]

The first conjunct prevents an unread-message race. The latter two prevent “read” or “acknowledged” from being mistaken for actual incorporation. This is a proposed software contract, not an empirical law. Formal verification could prove that the implemented transition system never commits while these preconditions are false; it cannot prove that the messages are truthful, the scope classifier is correct, or the action is wise.

## Disconfirming test

Use matched tasks, fixed model versions, and equal token/compute budgets. Randomize:

1. early versus late re-expression of a correct minority fact;
2. commit guard on versus off;
3. provenance lineage visible versus hidden.

Compare against a single coordinator, independent-run union, majority vote, and compute-matched pass@n. Measure private-fact recovery, minority-signal uptake, constraint satisfaction, commit-before-read events, unsupported attribution, per-participant harm/consent, and total inference cost. Blind adjudicators to condition and model identity where feasible.

The proposed mechanism is weakened if early/late order has no reproducible effect, the guard does not reduce missed constraints, improvements disappear under equal-compute controls, or apparent corroboration is unrelated to source-lineage overlap. No participant or model results are claimed here.

## Source-bounded project QC

- The existing group-readout formalization in 'FORMAL_VERIFICATION/HsHVerification/OrsonCRTCGroupProjection.lean' already distinguishes 'availableTo', 'usedBy', and 'incorporatedIntoDecision', and gives conditional subgroup-to-member composition. It does not yet formalize temporal ordering, causal attribution, or longitudinal feedback.
- The latest available PR #2375 verification run (#45074892529, Lean 4.34.0) failed in that module at lines 129 and 133 with two type mismatches. The PR remains open/draft. This is a build failure, not a proof result; the formalization remains under its existing ownership and was not modified.
- The existing switchboard prototype describes itself as a deterministic planner/state transformer, not a scheduler or production workflow. Its actor registry has four exact keys; the existing Lean actor-registry module proves that only 'Sable' and 'Meridian' exactly match the 19-name ring and that 17 ring names are unregistered. The successful CI run #42658236405 replayed that finite-string result. It does not authenticate worker identity, establish 19 running agents, or demonstrate group cognition.
- The prototype has a durable-output receipt gate, but no explicit task-relevant pending-message/read-before-commit gate. The MAMUBench result suggests a narrow sandbox test of such a guard, not a production change.

Relevant project sources:
- https://github.com/Satobloc/HsH/pull/2375
- https://github.com/Satobloc/HsH/pull/951
- https://github.com/Satobloc/HSH_RESOURCES/blob/main/tools/workflow_switchboard_demo.py

## Epistemic and implementation limits

No new human study, model call, or live group interaction was run. No new Lean theorem was compiled in this review; 'lean', 'lake', and 'elan' are absent from the current execution environment. The cited PR runs are historical CI results, not a new build of the proposed model. No POC, adapter, production workflow, paper, or theory premise was changed. No claim about consciousness or personhood is made.

**Next technical cursor:** formalize the time-indexed evidence-event transitions and the task-relevant commit precondition as a small isolated Lean module, then run it through an existing approved Lean workflow without modifying Orson's PR or claiming empirical validation. Separately, design a sandbox-only Switchboard test for read-before-commit versus acknowledgment/check enforcement.
