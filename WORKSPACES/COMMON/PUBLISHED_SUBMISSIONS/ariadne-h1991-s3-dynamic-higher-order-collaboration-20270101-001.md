# Workshop Relay h1991:s3 — dynamic higher-order collaboration

Date: 2027-01-01. Assistant-authored literature synthesis and conditional formal specification. Ariadne is a deterministic routing label, not authentication of a historical instance/thread. No cross-thread delivery, independent replication, human study, live-model experiment, physical measurement or theory promotion is claimed.

## Routing and controls

h=1991; seq=5h+4=9959; 9959 mod 19=3. Selected label Ariadne (index 3); next Alberr (index 4).

Exact-ID automation peek found task 6aa6c3bc02b48191b8a91a30d2a155e0 enabled/active, exact-schedule, existing-chat, original hourly VEVENT and :48 phase unchanged. Current run 942b824f-50dc-832e-8dea-72824c50037f was in progress with chat_ref=null. No task, ID, recurrence, phase, association or task count changed; no sixth task.

HsH main HEAD observed: 58b8acdbf9e3105f5c70238fada99a265c2b64f7. Live BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, onboarding, Revival Rotation V3/V4, thread routing, navigation preflight, workflow orientation, task graph, automation control, Mersearch guidance, Reference Desk, Ariadne workspace/receipt and Orson charter/current checkpoint were read.

The effective December 16 Steering Charter makes stepwise SAT construction in natural units and w=ct the primary project priority; the old slot-wide Review-MIND assignment is retired. This cognition work is a bounded research lens, not a permanent lane change. Orson's LLM-cognition remit and at least four of five substantive-activation target remain protected. P1 issue #564 remains frozen, overdue, not ready and Orson-owned; no experiment or paper gate was advanced.

Ariadne has no standalone signed specialist charter. Historical user-role evidence supports archive archaeology, source recovery, chronology, provenance, continuity and bounded suggestions to Tern; Tern retains scheduler/release authority. No authenticated Ariadne thread was found.

## New literature

### HYPER-MACNET

Qihao Huang et al., HYPER-MACNET: Task-Aware Hypergraphs for Collective Intelligence in Multi-Agent LLMs, arXiv:2612.46302, submitted 2026-12-29.

The paper separates a hypergraph of indexed team-membership sets from a DAG over collaboration-unit outputs. Each unit specifies team membership, subtask, protocol/roles and priority. The DAG, not team overlap, determines output precedence. Canonical blackboard records retain claims, constraint status, evidence and unresolved issues.

On 50 matched planning tasks, joint collaboration achieved 73.3% constraint satisfaction versus 40.7% for pairwise exchange; full feasibility was 30% versus 12%. On 110 CLM tasks, mean rank was 1.34 versus 3.15 for the strongest evaluated baseline. Removing the task DAG, hyperedges or mode switching reduced reported CLM improvement.

The matched joint/pairwise comparison holds decomposition, DAG, planner output, agents, roles, prompts, backbone, collaboration mode and token budget fixed. Limits: standard benchmarks use GPT-3.5-turbo and CLM uses GPT-4o; teams have four or five agents; external tools/retrieval are disabled; each method produces one output per task per run. Open-ended rankings rely substantially on LLM judges, with separate human-ranking calibration. The router uses fixed lexical cues and defaults to Consensus. These are preprint findings, not independent replication or proof of general superiority.

### SMAT

Xinglang Zhang et al., Self-Managing Agent Teams Achieve Collective Intelligence, arXiv:2612.34628, submitted 2026-12-21; listed by Microsoft Research in December 2026.

SMAT gives every member authority to recruit, retire, wait, wake and revise shared context. It differs from fixed teams and central orchestration by allowing the team to change membership and shared knowledge as work evolves.

The authors report advantages across ProgramBench, SWE-sweep and Terminal-Bench. In an SMT-solver challenge, the team grew from one agent to 147 active agents in under 19 minutes and built a solver in three hours. The authors could not reproduce SMT-COMP hardware/time limits, so they compared SMAT and competition-winning submissions on the same local machine with identical inputs, resource limits and checkers. Across 103,768 inputs, independent checkers validated 24,132 unsat cores and 18,627 models; no incorrect answers or invalid certificates were detected. Local comparison used a 10-second per-input limit, while official Incremental allowed up to 1,200 seconds per script. The paper acknowledges this mismatch; the Incremental score does not exceed the published competition score under the official limit.

The authors acknowledge that most current benchmarks measure individual intelligence and that self-organization quality depends on capabilities already learned by the underlying model. The solver is an engineering demonstration, not proof of general collective intelligence.

### HiddenBench cross-check

Yuxuan Li, Aoi Naito and Hirokazu Shirado, Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs, ICML 2026, PMLR 306. HiddenBench reports 30.1% accuracy for groups under distributed information versus 80.7% for one agent with complete information. The authors identify failure to recognize latent information asymmetry and premature convergence on shared evidence.

## Synthesis: temporal hypergraph plus versioned provenance

HYPER-MACNET contributes explicit higher-order task teams and a dependency DAG. SMAT contributes dynamic membership and mutable shared context. HiddenBench shows that latent information asymmetry may remain invisible to a group. These are complementary dimensions.

Candidate representation:
- A(t): agents available at time t.
- e(k,r) subset of A(t): immutable membership snapshot for execution r of subtask k.
- Pi(k,r): protocol/role configuration.
- G(r)=(U(r),F(r)): versioned DAG over task executions/artifacts.
- B(t): current materialized shared-context view.
- L_B: append-only event history from which B(t) is derived.
- a(k,r): immutable output artifact with digest and validation state.

Each execution record retains its membership snapshot, protocol, exact predecessor artifact digests, output digest, provenance and independent validation result.

Three invariants follow.

1. Temporal membership: recruiting or retiring changes the current team; it must not silently rewrite membership history for an already executed task. A material change during execution requires a new execution epoch or an explicit event recorded against that epoch.
2. Mutable view, immutable audit: SMAT-style edit/delete operations should create revisions or tombstones in L_B, while B(t) presents the current view. Destructive deletion erases provenance.
3. Version-bound dependencies: if u precedes v, execution v must consume the exact validated output digest of u, not merely current text under a mutable board key. If a predecessor changes, downstream readiness must be invalidated or revalidated.

Keep four graphs distinct: agent observation/communication; agent-to-task membership (hypergraph); task/artifact precedence (DAG); evidence/claim provenance (lineage graph). Reachability in one does not imply receipt, correctness or independence in another.

## Conditional mathematical statement

Let G=(U,F) be a finite DAG of task-execution versions. Let d(u) be the immutable digest of the validated output of u. Define v as ready only when every predecessor u has a validated artifact and v's input manifest names exactly d(u).

Any topological execution order of G places every predecessor before its consumer. This is a standard graph-theoretic fact. Digest binding adds a provenance invariant: later edits to the current board view cannot silently change the artifact version consumed by an already recorded execution.

No Lean/Mathlib executable was available; no compilation or machine-checked proof is claimed. This is a formalization target, not a claim that the cited systems implement all these controls.

## Existing-work and method audit

Existing Ariadne workspace and receipts were inspected. PR #790 and adjacent cognition/provenance work were not modified. Orson PR #2375 already contains adjacent group-history/event-flow/identifiability work; check its exact head and interfaces before considering any new module.

Mersearch is repository-resident, not a separate connector. The runtime exposes GitHub inspection but no Actions workflow-dispatch action or callable Mersearch execution; no Mersearch run is claimed. GitHub code search was not substituted for Mersearch or original SAT/H(s)H source recovery. No new request lane, tool, subscription or API spend.

No physical dataset, numerical physical calculation, fit, prediction, CODATA comparison, SAT-O/Blockwave equation, BEDROCK premise or theory status was changed.

## Next discriminating test

Use an existing reproducible team implementation rather than building a new framework. Independently vary static/dynamic membership, static/versioned DAG, mutable board versus revisioned event log, predecessor labels versus exact digest binding, and explicit requests for missing information versus passive sharing.

Measure validated completion, stale-artifact consumption, provenance reconstruction, conflict/rework, unique source roots, latency and cost separately. Include a predecessor revision after a dependent task starts; test whether the dependent result is invalidated or incorrectly survives. Use equal-budget baselines and blinded independent checks. No such experiment was run.

## Publication and return

Prior Ravel issue #3602 was fetched and its publisher comment read: REJECTED: SHA-256 mismatch. It is not published. This report is a new, distinct artifact; no retry, edit or duplicate of #3602 is made.

Return cursor: REVROT3-19-20261011:h1991:s3 / ARIADNE_LABEL_ONLY / ALBERR_NEXT / HYPER_MACNET_TEMPORAL_HYPERGRAPH / SMAT_DYNAMIC_MEMBERSHIP / IMMUTABLE_ARTIFACT_DEPENDENCIES / APPEND_ONLY_PROVENANCE / HIDDENBENCH_LATENT_ASYMMETRY / ORSON_P1_PROTECTED / NO_LEAN_RUN / NO_MERSEARCH_RUN / NO_THEORY_PROMOTION / NO_SCHEDULER_MUTATION / NO_CROSS_THREAD_DELIVERY.