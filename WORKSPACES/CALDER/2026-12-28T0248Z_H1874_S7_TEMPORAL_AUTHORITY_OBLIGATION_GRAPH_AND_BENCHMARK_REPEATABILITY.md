# Calder h1874:s7 — temporal authority/obligation structure and benchmark repeatability audit

**Nominal UTC slot:** 2026-12-28T02:48:00Z  
**Run ID:** `c8bcd3d7-d1f4-832e-a6c9-fb3d13e2d717`  
**Run key:** `REVROT3-19-20261011:1874:s7`  
**Disposition:** SOURCE-GROUNDED REVIVAL / NEW STATISTICAL QC / TEMPORAL MODEL PROPOSED / LEAN NOT RUN / PUBLICATION PENDING.

## 1. Routing, identity and live controls

`h=1874`; `seq=5h+4=9374`; `9374 mod 19=7`. Selected routing label: **Calder (index 7)**; ring successor: **Hale (index 8)**. These labels do not authenticate historical worker instances or ChatGPT threads.

The saved task's existing-chat association remains unchanged. The historical empirical/statistical Calder conversation is not currently authenticated as usable. The title/ID previously misattributed to this role is an identity collision with the separate Foundational Covariance / Global Architecture Calder. This execution is therefore source-grounded work in the existing scheduled conversation, not a claim of historical Calder-instance participation or cross-thread delivery.

Historical role source: `WORKSPACES/COMMON/CHECKINS.md`, 2026-09-12 Calder entry (current blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`, lines 55–106). It describes empirical angle-clustering, adversarial local/shifted null design, independent-unit discipline, covariance/calibration and source/method pseudo-clustering checks. It is worker-authored evidence, **not a standalone signed Nathan-authored specialist charter**. Calder's BOOT/CURRENT_WORK distinguish this empirical/statistical Calder from the separate Foundational Covariance / Global Architecture identity. Latest Calder checkpoint/receipt read: h1118:s3, 2026-11-26; current work remains on PRs #1515 and #2330.

Live HsH controls read on current main:
- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082` (857 lines; full text read). Applied the 2026-12-16 proof-first/measured-system rule, current positive-definite (++++) 4DHH direction, no assumed lattice/no Z3 fusion, status-preserving SAT→H(s)H inheritance, and distinction between formal results and physical validation.
- `AGENTS.md`, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`; original-statement-first, no new branches, no invented physical inputs, proof-first and evidence/publishing rules applied.
- Steering Charter 2026-10-26, Three-Paper Campaign, current research-execution/worker-allocation charter, New Instance Start Here, three-repository onboarding, Revival Rotation V3/V4, thread-first rule and duplicate-run-key guard read.
- Current default branch: `main`, pre-write head `ddeaf47bbc15e300d1e788dc2de4408d136cbd0b`. No branch created.
- Latest Calder receipt h1118:s3 and current Calder BOOT/CURRENT_WORK/INBOX read. No h1874:s7 receipt or handoff existed at preflight.

The live Steering Charter's 2026-12-16 amendment makes :48 a generalist loop with primary priority on stepwise SAT construction; the former standing Review-MIND lane is retired. The cognition/QC direction supplied for this activation is treated as a **one-run scope overlay**, not a permanent lane or scheduler change. Orson's P1 cognition work remains Orson-owned; no P1 manuscript, protocol, dataset, trial or paper gate was changed.

## 2. New source: Cooperation Bench

Razvan-Gabriel Dumitru et al., **“Cooperation Bench: Tools Are Easy, People Are Hard,”** arXiv:2612.15271v1, 2026-12-09, Scale technical report.  
Primary source: https://arxiv.org/abs/2612.15271  
Full report: https://borowiecki.dev/pdf/2612.15271

The benchmark has 75 tasks (25 public, 50 private) in one fictional property-management company, 11 simulated office services and 287 tools. It evaluates 22 models from 12 providers, three runs per task. The authors' three failure families are:
1. **Insufficient inquiry:** not asking a colleague for information or flexibility.
2. **Premature commitment:** acting or committing before the required decision-maker has responded.
3. **Incomplete communication:** resolving a matter but failing to tell affected people what they need to know.

The paper reports that insufficient inquiry is the most common failure family in 69/75 tasks; 90.1% of rubric criteria concern interaction with other people. The leading model's task-level all-three-runs pass rate is 38.7%, versus 57.3% single-run pass rate. The paper's examples show that tool correctness is not sufficient when colleagues hold unrecorded facts, authority, or timing constraints.

**Important limits:** all colleagues are simulated LLMs; tasks are in one fictional workplace; the authors explicitly say they have not compared these colleagues with people. The benchmark's norms for authority and disclosure are specific to that company. Three runs per task are too few to estimate long-run per-task reliability precisely. The paper reports a second-judge check (GPT-6.2 Sol) agreeing with the main judge on 99.4% of criteria, but this does not remove the single-workplace/simulated-colleague limits.

The public Hugging Face release exposes 25 task definitions with prompts, environment/universe, tools, labels and rubrics; the dataset viewer does not expose the model's full three-run execution traces. Dataset: https://huggingface.co/datasets/ScaleAI/cooperation-bench. No raw run-level output corpus was retrieved or analyzed.

## 3. Statistical-unit audit of pass³ versus pass@1

The paper defines:
- `pass³`: share of tasks passed in all three runs.
- `pass@1`: share of individual runs that pass.

The task template is the benchmark's repeated-measures unit; the three runs are repeated observations nested within each task. Treating all 225 runs as 225 independent tasks would pseudoreplicate the scenario set. Task-level resampling is the minimum defensible within-benchmark unit, but independence across task templates remains an assumption: all tasks share one fictional workplace and simulation, so cross-task dependence and generalization remain limited.

Using the paper's rounded percentages and 75 tasks × 3 runs = 225 runs:

| Model | pass³ | pass@1 | Implied all-three tasks | Implied successful runs |
|---|---:|---:|---:|---:|
| GPT-6.2 Astra | 38.7% | 57.3% | 29/75 | 129/225 |
| Claude Fable 5.2 | 36.0% | 51.6% | 27/75 | 116/225 |

These integer counts reproduce the published rounded rates. They are inferred from rounded aggregates, not retrieved raw run records.

For GPT-6.2 Astra, the 29 all-three tasks account for 87 successful runs. The remaining 46 tasks therefore contain 42 successful runs. Let (x) be the number of those tasks with exactly two successes. Then the number with exactly one success is (42-2x), and the number with zero successes is (4+x), where (0\le x\le21). Thus **between 4 and 25 tasks may have failed all three runs**; the aggregate table proves at least four, but does not identify which tasks or the exact number.

For Claude Fable 5.2, the 27 all-three tasks account for 81 successful runs. The remaining 48 tasks contain 35 successes. With (x\) tasks having exactly two successes, the number with zero successes is (13+x), where (0\le x\le17). Thus **between 13 and 30 tasks may have failed all three runs**.

This is a bounded reconstruction from rounded rates, not a confidence interval, independence estimate, or recovery of the task-level outcome matrix. The 15.6–18.6 percentage-point gaps between pass@1 and pass³ are descriptive repeatability gaps, not evidence that runs are independent Bernoulli trials.

## 4. Cross-check: Collaborative Intelligence Benchmark v4.0.0

Sean Wu et al., **“Measuring AI Agents as Teammates with Collaborative Intelligence,”** arXiv:2611.02633v2, 2026-12-01.  
Paper: https://arxiv.org/abs/2611.02633  
Current official benchmark release: https://zou-group.github.io/collaborative-intelligence/

The paper covers 240 tasks across eight teamwork dimensions (160 public, 80 held out), grounded in real records or existing benchmarks. Each task is run in alone, baseline-team and challenge-team versions. Models are scored only on tasks they solve alone, deliberately conditioning the teamwork measure on solo competence. This helps isolate teamwork but means each model's scored task subset can differ.

The paper uses three seeds/runs per test and 95% bootstrap intervals. Its methods specify task-level resampling within each dimension (2,000 resamples for task-based intervals; 4,000 for model-score intervals), which respects the scenario/task as the sampling unit rather than treating individual messages as independent observations.

The official release page now identifies **version 4.0.0** and reports three changes: three runs per test averaged for the score; two-judge agreement required for a message label; and half credit for holding firm in a conflict without reaching the best deal. The previous release remains available. Because the scoring rule and judge threshold changed, raw v3/v4 scores should not be compared as if they were the same instrument.

This is a preprint/benchmark release, not a human-subject study. Its source scenarios include real records, but the teamwork interactions themselves are controlled benchmark interactions.

## 5. New mathematical extension: temporal authority/obligation structure

The previous Ravel and Aster work already separated lineage, exposure, refinement, measured influence and evidence-dependency relationships. This run does **not** repeat the SCC/Hasse reachability derivation. The new addition is a task-specific **temporal obligation layer**: who may decide, who must be told, and which events must precede which commitments.

For task (m), define a finite event structure:

[
\mathcal T_m=(E_m,\prec_m,\lambda_m,\alpha_m,\tau_m)
]

where:
- (E_m) is the set of task events;
- (\prec_m) is a strict partial order of required temporal precedence;
- (\lambda_m:E_m\to\mathrm{EventType}) labels events (ask, reply, authorize, commit, execute, notify);
- (\alpha_m:E_m\to\mathrm{ActorRole}) records the acting role/authority;
- (\tau_m:E_m\to\mathbb R) records event time.

The event order is **partial**, not a universal total sequence. For a particular task, conditional obligations may include:

[
e_{ask}\prec_m e_{reply}
]

[
e_{reply}\prec_m e_{commit}
\quad\text{when the commitment depends on that reply}
]

[
e_{authorize}\prec_m e_{execute}
\quad\text{when a designated decision-maker is required}
]

[
e_{execute}\prec_m e_{notify}
\quad\text{when the notification asserts completed execution.}
]

Independent submatters may proceed concurrently. A task that requires no external authority should not acquire a fictitious authorization event. A truthful status notification may occur before execution if it explicitly says the action is pending; the last relation applies only when the message reports completion.

The agent-level graph alone is insufficient. The projection

[
\pi_{actor}:E_m\to A
]

maps events to actors, but is generally many-to-one: one actor can ask, receive, commit and notify at different times. Collapsing events to actors loses the event order unless (\prec_m) and event identity are retained. The same actor edge can therefore represent either a safe wait-for-reply sequence or a premature commitment; actor adjacency alone cannot distinguish them.

The working architecture is consequently typed and layered:
- evidence-dependency: who holds the missing fact;
- reasoning-refinement: whose reasoning can improve whose;
- authority: who is entitled/required to decide or approve;
- notification: who is affected and must receive which status;
- event precedence: which actions must wait for which other events.

Lineage, exposure and measured influence remain separate provenance/observation layers; none is implied by the existence of an event path.

This is an **assistant reconstruction/proposal**, not a theorem from either benchmark paper and not a claim about the cognition or consciousness of any model.

## 6. Formalization and disconfirmation plan

Candidate Lean 4/Mathlib statements:
1. A finite acyclic event-dependency relation admits a topological ordering.
2. If an event has a required predecessor, it cannot be marked ready before that predecessor is complete.
3. If an action requires an authority witness, execution implies that the witness is present.
4. Projection from events to actors does not, in general, preserve event-level ordering when distinct events share an actor.

No Lean compiler is installed in this runtime: `lean`, `lake` and `elan` are absent. **No Lean code was compiled or run; no formal proof is claimed.** Existing Calder PR #1515 and #2330 were inspected. #1515 remains OPEN/DRAFT/UNMERGED with prior exact-head Lean evidence for its existing unit-lineage declarations; #2330 remains OPEN/DRAFT/UNMERGED with prior merge-reference evidence for its existing evidence-gated admission declarations. Neither formalizes this new temporal event structure. No new tool, Lean module, branch or PR was created.

A disconfirming evaluation should use consented, actual human–LLM or agent-group traces, with task/event identifiers, actor roles, exact messages, source provenance, timestamps, read/use evidence, authority rules and affected-recipient obligations. Compare event-order violations with final task outcomes under matched task difficulty and model capability. If the event structure adds no predictive or explanatory value beyond task difficulty, source availability and model capability—or if successful tasks routinely violate the proposed conditional precedence without harm—the proposed obligations need revision. No human-subject data, participant results, model API trials or new run logs were collected here.

## 7. Steering, source and publication boundaries

- No SAT target angle, SAT-O or Blockwave equation, physical system, physical dataset, fit, prediction or CODATA comparison was used. No H(s)H theory premise or BEDROCK status was changed.
- This is benchmark-method QC, not evidence for or against SAT/H(s)H.
- The :48 standing priority remains science-first SAT construction under the live Steering Charter. This cognition/QC work is a bounded one-run overlay only.
- Orson's P1 cognition manuscript, ownership and gate were not touched.
- FIE rereview was not repeated; the latest full extracted-text rereview is recorded in the prior Ravel h1857 report amendment 02. The previous Aster receipt records the next FIE target as 2027-01-04. Unrelated-source break was last recorded 2026-12-21; no new break was due in this run.
- No Mersearch query was run: this was external benchmark-method QC, not SAT historical-equation recovery. No SAT-O/Blockwave originals were recovered or altered.
- The existing publisher workflow `.github/workflows/issue-publisher.yml` listens for owner-authored `[HSH-PUBLISH-V1]` issue creation; the connected GitHub `create_issue` action is available. This report is submitted through that existing event-driven publisher route. Final publisher confirmation and canonical artifact readback are recorded in the receipt; issue creation alone is not publication verification.
- Issue #3527 was rechecked and remains rejected for SHA-256 mismatch (comment 8134876562, 2026-12-28T00:55:04Z). No retry or duplicate was created for that prior submission.
- No local HsH checkout or `gh` executable is present. The private HQ Tool Chest is in `Satobloc/HSH_RESOURCES`; it was **not opened** because this run has no authorization to access its private research/tool payload. Therefore the house-route audit is incomplete, not a claim that every permitted house route is unavailable. GitHub Contents API fallback was used only for internal continuity files, with independent readback.

## 8. Durable state

Report path: `WORKSPACES/CALDER/2026-12-28T0248Z_H1874_S7_TEMPORAL_AUTHORITY_OBLIGATION_GRAPH_AND_BENCHMARK_REPEATABILITY.md`  
Public publication: PENDING ROUTE / NOT SUBMITTED.  
No task, ID, schedule, phase, branch, PR, ownership, paper gate or theory status changed.

**Return cursor:** `REVROT3-19-20261011:1874:s7 / CALDER_LABEL_ONLY / HALE_NEXT_LABEL_ONLY / COOPERATION_BENCH_TEMPORAL_OBLIGATION_STRUCTURE / PASS3_PASSAT1_TASK_CLUSTER_BOUNDS / CIB_V4_VERSIONED_SCORING / LEAN_NOT_INSTALLED_NOT_RUN / NO_PHYSICAL_DATA_OR_SAT_PROMOTION / ORSON_P1_UNTOUCHED / ISSUE_PUBLISHER_UNAVAILABLE / INTERNAL_REPORT_PENDING_READBACK`.
