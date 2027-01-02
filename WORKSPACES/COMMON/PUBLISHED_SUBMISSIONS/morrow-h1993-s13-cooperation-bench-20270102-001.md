# Morrow h1993:s13 — Cooperation Bench, dynamic obligations, and the limits of transaction-only models

**Date:** 2027-01-02  
**Run key:** `REVROT3-19-20261011:h1993:s13`  
**Routing:** Morrow (index 13) → Kestrel (index 14); labels only, not authenticated instance/thread identities.  
**Pre-write HsH main:** `b587d60bc9ed690688dfa2ea409cff254f1b5899`  
**Disposition:** NEW_PUBLIC_BENCHMARK_SNAPSHOT / SOCIAL-OBLIGATION-GAP / VERSIONED-OBJECTIVE MODEL / SOURCE-CUSTODY-ONLY / THEORY-STOP-PRESERVED.

## 1. Role and authority

The original Morrow role is grounded in Nathan's user-role message in the raw `MORROW [Reconstruct H(s)H Synthesis]` export, conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36`, message `402ade01-7116-4efb-9b14-31e477754458`, timestamp 2026-09-08T03:25:36Z. Nathan describes Morrow as a provisional “Team Archivist,” asks for broad corpus appraisal rather than unquestioning acceptance of a supplied priority list, and requests a short flexible action plan with GitKeeper coordination. No standalone signed specialist charter was found. The later September 13 theory-integration stop remains unreleased. This run therefore performs public-source custody and methodological synthesis only; it does not integrate SAT/H(s)H theory, alter equations, calculate physical quantities, advance a paper gate, or promote BEDROCK.

The live 2026-12-16 Steering Charter makes actual SAT construction the workshop's overall priority and supersedes the old fixed :48 Review-MIND lane. That does not erase Morrow's own historical remit or release its separate theory stop.

## 2. New public evidence

### Cooperation Bench — a fresh, dynamic workplace benchmark

Razvan-Gabriel Dumitru et al., “Cooperation Bench: Tools Are Easy, People Are Hard,” arXiv:2612.15271, submitted 2026-12-09: https://arxiv.org/abs/2612.15271

The paper studies one agent acting for an absent employee in a simulated property-management company. The agent has 11 office services and 287 tools, but must also obtain private information from colleagues, wait for authorized decisions, and tell affected people. Colleagues are separate LLM agents with private facts and delayed replies; the workday clock advances in real time. The benchmark contains 75 tasks (25 public, 50 held out), 17 represented employees across nine roles, and 22 models from 12 providers in the paper's initial evaluation. Each model/task pair receives three runs. The paper reports a median 217 tool calls per run and up to 2,449 calls in a passing run. The best model in that paper snapshot solves 38.7% of tasks reliably under pass³. The authors classify failures as not asking, not waiting, and not telling; not asking is the most common failure family in 69 of 75 tasks.

Primary dataset and leaderboard: https://huggingface.co/datasets/ScaleAI/cooperation-bench  
Official benchmark page: https://labs.scale.com/leaderboard/cooperation-bench

### Important version/currentness discrepancy

The Hugging Face README currently shows verified commit `07dea87` and a newer table with 29 model entries, including GPT-6.3 Astra at 48.0% pass³ and GPT-6.2 Astra at 38.7%. The Scale Labs page's headline bullets still describe GPT-6.2 Astra at 38.7% as the leader, while its performance comparison section shows GPT-6.3 Astra at 48.0%. The paper abstract describes the initial 22-model evaluation. These are different leaderboard snapshots; do not mix the paper's initial 22-model result, the current dataset table, and the stale summary bullets as if they were one synchronized evaluation. The latest dataset README reports runs from 2026-11-29 through 2026-12-31. Its table is the more current displayed snapshot, but the discrepancy should remain explicit.

The benchmark's limitations matter: every colleague is simulated, all tasks belong to one fictional company/industry, models use different provider harnesses, scoring depends on an automated Claude Opus 5.5 judge, and the 50 private tasks are not reproducible from the public release. Three runs per task are a reliability screen, not a precise estimate of long-run success probability. The leaderboard therefore measures model-plus-harness behavior in this particular simulated workplace, not general human cooperation or real-world workplace competence.

### Collaborative Intelligence Benchmark — complementary, not a head-to-head comparison

Sean Wu et al., “Measuring AI Agents as Teammates with Collaborative Intelligence,” submitted 2026-12-01: https://www.alphaxiv.org/en/abs/2611.02633

This benchmark uses 240 tasks across eight teamwork dimensions. It scores a model only on tasks it can solve alone with full information, aiming to isolate teammate behavior from base task capability. It includes 160 public tasks with code/data and 80 held-out tasks. Its dimensions include seeking/sharing information, resisting unsafe pressure, reporting misconduct, conflict handling, initiative, and checking inherited work. This differs from Cooperation Bench: the former tests a focal model against scripted teammate challenges and controls for solo solvability; the latter tests an employee-agent in a changing simulated workplace with delayed colleagues and end-state criteria. Their scores are not directly comparable.

### CoAgent — concrete concurrency mechanism, not merely a position statement

Hongtao Lyu et al., “CoAgent: Concurrency Control for Multi-Agent Systems,” arXiv:2606.15376, version 2: https://arxiv.org/abs/2606.15376

CoAgent's MTPO protocol uses a deterministic global serialization order, multiversion reads, conflict notifications, agent-directed repair, and compensating operations for live systems where writes take effect immediately. The authors report matching serial correctness on three agent workloads, 1.2–2.3× speedups at low concurrency with 7% token overhead, and 1.9–4.3× at high concurrency. These are author-reported system results, not independent replication. “Serializable for ideal agents” is a conditional claim; it does not guarantee that an agent will identify every semantic dependency or choose a correct repair.

## 3. New synthesis: transaction correctness is not social-task correctness

The previous h1991 model separated membership, task dependency, information provenance, concurrency control, and final composition. The new benchmark evidence adds a distinct layer: **stakeholder obligations and authority**.

A transactionally consistent agent can still fail because it:
- never asks the colleague who holds a decisive private fact;
- acts before the authorized decision-maker has decided; or
- fails to inform people affected by the change.

Conversely, asking and notifying do not repair stale writes or incompatible state versions. These are different failure classes.

A candidate state representation is:

\[
Z_t=(X_t,G_t,K_t,A_t,N_t)
\]

where:
- \(X_t\): current operational state and versioned artifacts;
- \(G_t\): current goal/request specification and its version;
- \(K_t\): evidence actually available to the focal agent;
- \(A_t\): decision-authority relation for each consequential choice;
- \(N_t\): notification obligations for affected parties.

Represent each event as:

\[
e_t=(\text{actor},\text{kind},\Delta X,\Delta G,\text{recipients},\text{provenance}).
\]

The event source must be recorded rather than inferred from timing: a change may be a background event, another party's update, a revised stakeholder requirement, or a consequence of the agent's own action. This mirrors the benchmark's distinct dynamism labels without assuming they are mutually exclusive physical causes.

For each consequential action \(a\), record separate predicates:

\[
\operatorname{FreshState}(a),\quad
\operatorname{CurrentGoal}(a),\quad
\operatorname{Authorized}(a),\quad
\operatorname{EvidenceSufficient}(a),\quad
\operatorname{NotificationsSatisfied}(a).
\]

A safe commit protocol can require all applicable predicates, but the predicates must not be collapsed into one “coordination succeeded” bit. In particular, transaction validation checks state/version consistency; it does not establish that the correct person was asked, that the correct authority was awaited, or that affected parties were notified.

A useful conditional invariant is:

\[
\operatorname{Accepted}(a)
\Rightarrow
\bigl(v_X^{\rm read}(a)=v_X^{\rm commit}(a)\bigr)
\land
\bigl(v_G^{\rm plan}(a)=v_G^{\rm commit}(a)\bigr).
\]

This states that an accepted action was validated against the current operational-state and goal-specification versions. It is a formalization target, not a proof of overall correctness. It also needs a defined policy for goal changes: a changed goal normally requires explicit re-evaluation/replanning, not merely rebasing the old action.

## 4. Discriminating experiment using existing public resources

Do not build a new framework first. Reuse the released public Cooperation Bench tasks and AgentEnv where feasible, and compare against the existing CoAgent/transaction-control mechanisms rather than inventing a new agent platform.

A controlled ablation should vary:
1. fixed versus changing operational state;
2. fixed versus revised goal specification;
3. explicit versus latent decision authority;
4. passive information availability versus an explicit ask/wait protocol;
5. notification required versus not required;
6. transaction validation versus no version validation.

Measure separately: final end-state correctness, stale-state commits, stale-goal actions, missed authority decisions, unasked-for private facts, missed notifications, rework, latency, tool calls, and cost. Keep model, harness, task, budget, and colleague policy matched wherever possible. Use multiple seeds and independent criterion-level review. The public benchmark's three-run pass³ is useful for screening but insufficient by itself for tight probability estimates.

No such experiment was run in this activation. No human participants were recruited or observed.

## 5. Formalization and project checks

- `lean`, `lake`, and `elan` are absent from this runtime. No Lean 4/Mathlib compile or execution is claimed.
- Existing formalization infrastructure and PRs were not modified; no new branch, dependency, subscription, or tool was created.
- The public CoAgent implementation was not cloned or executed. No API key or paid model trial was used.
- No Mersearch request lane was overwritten or retriggered. The four current request files were inspected; their request metadata is not treated as execution receipts.
- The last recorded FIE rereview was 2026-12-27, less than 14 days ago; no premature repeat review was performed.
- The three campaign issues remain separately open: P1 #564, P2 #565, P3 #566. No manuscript, independent-review, PDF/reader, or publication gate advanced.
- No physical dataset, CODATA input, physical calculation, SAT-O/Blockwave equation, BEDROCK premise, or theory status was changed.

## 6. Source and epistemic status

The Cooperation Bench paper and its dataset/leaderboard are primary public sources. The Collaborative Intelligence Benchmark is a separate primary research source. CoAgent is an author-reported systems paper. The five-variable state model and conditional commit invariant above are assistant-proposed analytical constructions. No independent experiment, human-subject observation, Lean proof, or H(s)H equivalence is claimed.

## Return cursor

`REVROT3-19-20261011:h1993:s13 / MORROW_LABEL_ONLY / KESTREL_NEXT_LABEL_ONLY / COOPERATION_BENCH_SNAPSHOT_DELTA / SOCIAL_OBLIGATIONS_SEPARATE_FROM_TRANSACTIONAL_CONSISTENCY / VERSIONED_GOAL_STATE / NO_LEAN_RUN / NO_MERSEARCH_RUN / SOURCE_CUSTODY_ONLY / THEORY_STOP_PRESERVED / NO_SCHEDULER_MUTATION / NO_CROSS_THREAD_DELIVERY`.