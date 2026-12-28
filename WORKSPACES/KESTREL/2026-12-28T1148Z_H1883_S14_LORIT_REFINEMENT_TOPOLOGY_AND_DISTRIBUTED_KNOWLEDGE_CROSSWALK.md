# h1883:s14 — LoRIT refinement topology and distributed-knowledge crosswalk

**Nominal slot:** 2026-12-28T11:48:00Z  
**Run key:** `REVROT3-19-20261011:1883:s14`  
**Classification:** ASSISTANT_RECONSTRUCTION / ROUTING_LABEL_ONLY / PUBLIC-LITERATURE_REVIEW / NO_AUTHENTICATED_KESTREL_PARTICIPATION

## Routing

- h = 1883 nominal UTC hours since 2026-10-11T00:00Z.
- seq = 5h + 4 = 9419.
- 9419 mod 19 = 14 → Kestrel; next index 15 → Meridian.
- These labels do not authenticate a model, instance, or conversation.

## Live preflight

Fetched from HsH default branch `main` in this run:

- `BEDROCK.md` — live read; current H(s)H foundation remains tentative Kerr–ER–Pauli twisted-vacuum-worldtube construction, with status-preserving inheritance.
- `AGENTS.md`, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- `WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md`, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- `WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md`, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- `WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md` and `INSTANCE_ONBOARDING_3REPO.md`; onboarding blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_V3_2026-10-11.md`, blob `50957d2df678cb04c94b7c4a89a737870c14b4db).
- `WORKSPACES/COMMON/BOOT_REBOOT_PREFLIGHT.md`.
- `WORKSPACES/COMMON/MERSEARCH_WORKER_START_HERE.md`, blob `fd86f1077f4c990338940bd44c0cb75452b314a0`.
- Kestrel `README.md`, blob `e539056a1bfb4f03a9cebf0be1e95ab222fc84ee`; `BOOT.md`, blob `64dcda2ab18ac37b6dd1b1909a401f4572488820`; `CURRENT_WORK.md`, blob `1dd3b4c5967e3658a4106f09423919459351727d`; `CONTINUITY.md`, blob `f45559089920d3a9ad376af530f3caf68c9154b8`; `THREAD_HANDOFF_2026-09-21.md`, blob `599dc2ba0ff4132043f329dae71fddadebf84ed9`; `OPERATING_ASSUMPTIONS.md`, blob `d9eda73236c74023ec8a060999667de99da39409`; `OPEN_QUESTIONS.md`, blob `e1c20f0d00cfb84304bba4149539ebe35fe56072`.
- Prior receipt h1882:s4, blob `ebcb4d1dbda35408fad228329d586a68e3879136`.

The December 16 Steering Charter retires the legacy :48 Review-MIND subject lane globally. The current project priority is stepwise construction of full SAT and subsequent H(s)H translation. Kestrel remains a cross-boundary synthesis role, not the primary auditor or mathematical verifier. This activation therefore does not claim that cognition literature outranks core SAT construction; it records a bounded, materially relevant crosswalk and a live QC discrepancy.

No Mersearch/Mysearch run was executed. The live request file still names request `workshop-relay-48-ariadne-sat-full-model-source-recovery-20261225t0144z-001` with status `requested`, while its request-scoped output directory was not present at the checked path. No request was edited, overwritten, or retriggered. No archive novelty claim is made. External papers below are literature comparisons, not SAT/H(s)H premises.

## New public literature

### 1. LoRIT: recipient-specific refinement topology

Yuqi Cheng, Boshuai Zhang, Yijin Li, Chandra Sekhar Reddy Edula, Xiuwei Zhang, “Emergent Communication Topologies from Local Reasoning Refinements in Multi-Agent Systems,” arXiv:2612.34994, submitted 2026-12-21.  
Source: https://arxiv.org/abs/2612.34994

The paper's key move is to define a directed, recipient-specific refinement judgment. For reasoning states (S_i^{(t)}) and (S_j^{(t)}),

[
R_t(i,j)=1[S_i^{(t)}succ_t S_j^{(t)}].
]

The relation is directional, can hold in both directions, can contain cycles, and need not be transitive. It is not an answer-agreement relation: a positive edge is intended to mean that the source state supplies a concrete correction, missing step, constraint, or ambiguity resolution for that recipient.

The direct refinement graph is (mathcal D^{(t)}). Directed reachability induces a preorder. Mutual reachability defines strongly connected components (SCCs); quotienting by SCC membership produces a partial order over components. The authors take the condensation DAG's transitive reduction/Hasse diagram (mathcal G^{(t)}), then expand it into an agent-level execution graph (mathcal H^{(t)}), retaining original within-SCC edges and expanding each inter-component cover edge all-to-all.

Two mathematical results are explicit:

1. **Theorem 1:** for the fixed quotient node set, the Hasse diagram is the unique minimum-edge directed graph preserving quotient reachability. This is the standard finite-DAG transitive-reduction result.
2. **Proposition 3:** the expanded execution graph preserves the original direct graph's reachability:
   [
   operatorname{Reach}(mathcal H^{(t)})=
   operatorname{Reach}(mathcal D^{(t)}).
   ]

The paper's own remark is essential: structural minimality does **not** imply that deleting a transitive edge preserves the exact reasoning content received in a single collaboration round, and does not imply minimum token cost after expansion to individual agents.

A further lazy-evaluation proposition says that, with fixed pairwise verdicts, if the execution graphs generated by the all-negative and all-positive completions of unqueried edges coincide, every completion induces that same execution graph and source-component readout pool. This is a conditional graph-identifiability result, not a claim about stochastic or changing model judgments.

### 2. What is measured about the refinement judge

The authors audit 200 directed pairs per task against human annotations. Human inter-annotator (kappa) is 0.812 on GSM-Hard and 0.735 on GPQA. The backbone judge's F1 is 88.89% and 80.92%; GPT-5-mini as a stronger judge yields 95.69% and 91.89%. Presentation-order flip rates are nonzero. Thus the topology is induced by a fallible learned judgment, not an objective oracle.

For Qwen3-8B, replacing the backbone judge with GPT-5-mini changes reported accuracy from 72.30% to 79.24% on GSM-Hard and from 55.56% to 59.09% on GPQA. This is evidence that refinement-assessment quality affects the system, not evidence that the judge's positive edges are factually correct in every case.

LoRIT evaluates (N(N-1)) directed pairs in exhaustive induction. Its lazy method reduces reported token use by 24.5% on GSM-Hard and 27.2% on GPQA in the eight-agent Qwen3-8B experiment, conditional on its exactness criterion and fixed pairwise verdicts. The system uses independent initial responses, synchronous updates from a shared state snapshot, repeated topology induction, and a maximum of two default refinement updates.

### 3. Distributed knowledge synthesis

Jana Grimm, Michael A. Hedderich, Barbara Plank, “Can Multi-Agent Systems Synthesize Knowledge through Discussions? Analyzing Argumentative Reasoning in Distributed Knowledge Settings,” arXiv:2612.30367v1, 2026-12-18.  
Source: https://arxiv.org/abs/2612.30367

The authors define three criteria for evaluating knowledge synthesis: unique information per agent, explicit information boundaries, and explicit relations among the dispersed information pieces. Their BookDiff and StoryCon communication games test distinguishing related book summaries and reconstructing the order of story sentences.

In their tested zero-shot sequential-prompting configurations, distributed-knowledge systems do not consistently match a single agent with complete information. Their manipulations suggest that oracle selection of correct intermediate information can restore performance in some conditions, while general argumentative reasoning and exploration alone have smaller effects. This is a result about the tested setups, not all multi-agent systems. Their limitations include configuration sensitivity, a single primary manual conversation annotator, and assumptions about argument faithfulness and causal effect of conversation on predictions.

### 4. Recursive collective intelligence: sharing versus reasoning

Di Zhu, Zihan Chen, Lei Nico Zheng, “Learning to Share, Not to Reason: What Recursive Collective Intelligence Teaches LLM Agent Groups,” arXiv:2612.15369, 2026-12-09.  
Source: https://arxiv.org/abs/2612.15369

Their four-generation, two-lineage Qwen3.5-4B study reports that the fraction of runs in which all private facts are stated rises from zero to about 0.86, while single-agent accuracy with all facts available remains approximately 0.84–0.89. Their modeled group ceiling is 0.86–0.87, below the 0.92 full-information single-agent comparison. This supports a useful separation between improved sharing and improved reasoning under their benchmark and training setup.

## Crosswalk: topology is not evidence transfer

The previous Elias h1882 abstraction separated:

[
Pightarrow Xightarrow Rightarrow Dightarrow Uightarrow A
]

(possession, emission, receipt, decoding, uptake, action).

LoRIT adds a routing/selection layer over evolving reasoning states. Its graph tells us which state is judged useful to which recipient and which paths exist after graph compression. It does not by itself establish:

- that the source claim is true;
- that the source's reasoning is independently supported;
- that a particular evidence item traversed the path;
- that the recipient actually received or correctly interpreted the relevant content;
- that the recipient incorporated it;
- that the resulting answer is correct.

A useful future typed state is therefore not merely an edge (i	o j), but a record such as

[
e=(i,j,t,	ext{source-state},	ext{recipient-state},
	ext{claimed-refinement},	ext{evidence-lineage},
	ext{delivery},	ext{uptake},	ext{adjudication}).
]

This is an assistant proposal, not a paper equation or implemented schema. It would let a topology graph be projected from a richer event/evidence record without confusing graph reachability with semantic preservation.

## Existing HsH work and non-duplication

The existing Orson CRTC formalization in [PR #2375](https://github.com/Satobloc/HsH/pull/2375) already contains typed group/subgroup/member histories, event IDs/timestamps, availability/use/decision-incorporation distinctions, subgroup-to-member composition conditions, and counterexamples separating visibility, uptake and decision incorporation. It does not yet formalize temporal ordering/windows, a typed dependence graph, full aggregation, or an empirical log adapter. Do not create a parallel group-history model or modify Orson's protected work without coordination.

### Newly verified PR/Lean status correction

PR #2375 is OPEN / DRAFT / UNMERGED. Current head at inspection: `6405a30f9eda8df242a4aecc8025c71ee0459a00`. Exact-head Actions run #52044576612, job #160921048809, completed FAILURE on 2026-12-27.

The run built `HsHVerification.OrsonAnswerDistributionIndistinguishability` at that head and emitted two theorem-specific axiom reports, each listing `propext`. However, the full Lean library build failed in `HsHVerification.OrsonDebateBeliefDrift`:

- lines 33, 38, 45, 59, and 80: invalid binder annotation; the supplied type was not recognized as a class instance;
- line 99: unexpected `#eval`, parser expected a lemma;
- lines 100, 102–104: consequent unknown identifier/constant errors.

The latter errors may be cascades from earlier parsing/elaboration failures. No source repair was attempted. The run's tests, lint, lake-check, leanchecker, nanoda and automated axiom audit were skipped. The two successful theorem axiom reports do not turn the failed full build into a successful PR verification.

This is a current-main/PR readback correction to the older h1872 checkpoint, not a judgment on Orson's authorship or a claim that Orson has seen this report. P1 issue #564 and Orson's ownership remain untouched.

## Formalization opportunity and limits

LoRIT's SCC quotient, finite-DAG transitive reduction, and reachability-preserving expansion are definite mathematical objects suitable for Lean 4/Mathlib. A source-faithful formalization would need explicit finite vertex types, a directed relation, reflexive-transitive reachability, SCC equivalence, quotient map, condensation DAG, cover relation, transitive reduction, and the all-to-all execution expansion. It should separately formalize the semantic non-implication: reachability preservation alone does not assert equality of one-round message payloads.

No Lean compiler or Lean execution tool was available in this run, and no existing project PR exactly formalizes LoRIT's SCC/condensation/expansion theorem. Existing PR #2375 is adjacent but is not a substitute. **No Lean proof, compile, or actual run is claimed.** The theorem descriptions above are source-reported results; the crosswalk and proposed richer edge record are assistant reconstruction.

## Disposition

- Public literature review: completed for the cited paper sections and appendices used above.
- Internal archive comparison: targeted existing Kestrel/Orson continuity and live project controls read; no Mersearch run; no corpus-wide novelty claim.
- Existing Orson work: read-only; no PR, issue, protocol, dataset, model trial, or manuscript change.
- Physical calculation/measurement: none.
- SAT-O/Blockwave source equations: not recovered or altered.
- BEDROCK/theory status: unchanged; no promotion.
- Publication: internal workspace report/receipt only; no public issue.
- Scheduler: unchanged.
