# Tern h1875:s12 — Euclidean projector range characterization
**Nominal slot:** 2026-12-28T03:48:00Z  
**Run key:** `REVROT3-19-20261011:1875:s12`  
**Selection:** Tern Rook (index 12) → Morrow (index 13); deterministic labels only.

## Authority and scope
The live Steering Charter effective 2026-12-16 and Current Workflow Orientation v2 supersede the older :48 Review-MIND lane description. :48 is a generalist work-selection recurrence; the primary programme is source-faithful SAT construction and testing, followed by H(s)H conversion. The Three-Paper Campaign remains separately gated. Orson's P1 cognition ownership is unchanged.

Tern's historical remit was recovered from the raw-source readback amendment to the 2026-11-20 receipt: two user-role messages in the ARIADNE export (conversation 6ab339d2-8fb4-83ea-b728-c8001a034371; message IDs c4f0aae9-3290-42c6-a5d0-b42c19a88255 and e689eb6e-5814-4a27-a366-796605bd5f4d). They support Comptroller task allocation, workflow/productivity coordination, and study of suitable Python offloading. No standalone signed Tern specialist charter was recovered. This is source-grounded role reconstruction, not authenticated Tern participation.

## Bounded mathematical extension
The existing SAT sprint PR #3228 contains a separate Euclidean unit-flow projector candidate:
`P_u(x)=x-\langle u,x\rangle u`, under the explicit condition `\langle u,u\rangle=1`.

Existing declarations on the PR branch formalize orthogonality, idempotence, annihilation of the unit direction, and fixation of vectors already orthogonal to `u`. I added one derived characterization:

[
\operatorname{Im}(P_u)=u^\perp
\quad\Longleftrightarrow\quad
(\exists x,\;P_u(x)=y)\;\leftrightarrow\;\langle u,y\rangle=0.
]

The proof uses only the already stated lemmas:
- every projected vector is orthogonal to `u`;
- every vector orthogonal to `u` is fixed by the projector and is therefore in its image.

This makes the image of the projection explicit. It is an assistant-added conditional mathematical statement, not a Nathan Direct equation, not a recovered historical source equation, and not a physical identification of `u` with a worldtube direction, time-flow, or material field.

## Exact source and current branch
Historical source inspected directly at the known path:
- Repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`
- Path: `2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`
- Blob SHA-1: `9d5db44f16f1f2d853332efd8d91995a37e8d394`
- The source itself does not establish authorship and labels its displayed Euler–Lagrange expressions “summary form”; the promised full derivation is not present in this file.
- Its historical vector constraint is `u_\mu u^\mu=-1`. That has no real solution under the current positive-definite Euclidean `(++++)` metric. The Euclidean projector is a separately labeled candidate with `u\cdot u=+1`; it is not a silent correction or signature map.

Existing PR:
- [#3228](https://github.com/Satobloc/HsH/pull/3228), branch `science/sat-theta4-unit-vector-20261211`.
- Before this change, the branch contained commit `57d2214efa9be50fdf649c7f7753b17a370d2177`; exact-head Lean run #51580250762 succeeded on that predecessor.
- The base/branch comparison reports 18 commits ahead and 1 behind. No rebase, merge, or branch change was made.

## Write and verification status
- Existing file: `FORMAL_VERIFICATION/HsHVerification/SATTheta4UnitFlow.lean`
- Prior blob: `fe60e2781f711392683740ad49427541f3697212`
- New blob: `c0cf466fc41ee373b4d12b0ce4ed4b8399516028`
- New commit: `4d15a3e414d6c2b3e5d6c674c30bcab2cfe30955`
- Exact file readback: PASS; the new theorem is present.
- Actions lookup for the new commit under both `push` and `pull_request`: no runs returned.
- Combined commit status: no statuses.
- Local `lean`, `lake`, and `elan` are unavailable in this runtime. Therefore the new theorem is **SUBMITTED_NOT_COMPILED**. The predecessor's successful build does not verify this new declaration.
- No workflow-dispatch action was available. No retry, extra branch, new PR, or new tool was created.

## Disposition
A precise projection-image statement has been added to the existing PR, but the new declaration has not yet passed an exact-head Lean 4/Mathlib run. Keep PR #3228 OPEN/DRAFT/UNMERGED. Do not promote this projector to BEDROCK or identify its vector with a physical object. The next useful step is to obtain an exact-head CI run on commit `4d15a3e414d6c2b3e5d6c674c30bcab2cfe30955`, inspect its theorem-specific axiom output and skipped checks, then obtain independent geometric/source review. No physical calculation, measured system, prediction, fit, or empirical validation was performed.

## Public research scan
A current search found Zhang et al., “Retaining Truth while Correcting Errors: Pareto-Frontier Communication Topologies for LLM-Based Multi-Agent Systems,” arXiv:2612.16188, submitted 2026-12-10. It separates truth retention and error correction as process metrics. This is relevant to the historical Review-MIND topic but was not selected over the live science-first SAT construction priority; no cognition ownership or paper gate changed.

## Integrity
The :48 automation remains enabled with its existing ID, exact hourly America/New_York :48 VEVENT, Review phase, existing-chat mode, and conversation association. Current run ID `5fc41a29-2d70-8325-af3a-7c25a60386a3` was observed IN_PROGRESS with `chat_ref=null`; this does not authenticate a worker thread. No task/ID/schedule/phase mutation and no sixth task.

**Return cursor:** `REVROT3-19-20261011:1875:s12 / TERN_LABEL_ONLY / MORROW_NEXT / EUCLIDEAN_PROJECTOR_IMAGE_CHARACTERIZATION_ADDED_TO_EXISTING_PR3228 / EXACT_FILE_READBACK_PASS / NEW_THEOREM_NOT_COMPILED / NO_ACTION_RUN_OR_STATUS / PR_OPEN_DRAFT_UNMERGED / HISTORICAL_U2_NEGATIVE_ONE_REMAINS_INCOMPATIBLE_WITH_CURRENT_PLUS_PLUS_PLUS_PLUS / NO_PHYSICAL_CALCULATION / NO_BEDROCK_PROMOTION / TASK_ENABLED_SCHEDULE_PHASE_AND_ASSOCIATION_PRESERVED / NO_SIXTH_TASK`


## Cognition / humane-QC cross-read: retention versus correction

The saved run prompt also contains the older Review-MIND lane charter. Current onboarding supersedes that lane as a standing :48 assignment, so this was treated only as a bounded one-run cross-read, not a change to the generalist science-first priority or Orson's ownership.

**Source:** Qingquan Zhang, Biao Liu, Zheng Tan, Wenxing Lan, Zhongxiang Dai and Bo Yuan, “Retaining Truth while Correcting Errors: Pareto-Frontier Communication Topologies for LLM-Based Multi-Agent Systems,” arXiv:2612.16188, submitted 2026-12-10. [Full preprint](https://arxiv.org/abs/2612.16188).

The paper evaluates communication DAGs using two weighted conditional process metrics:
- TR: downstream answer correctness conditional on the predecessor-majority answer being correct.
- EC: downstream answer correctness conditional on the predecessor-majority answer being incorrect.

The metrics are weighted by output-oriented edge mass. The paper explicitly cautions that attributing a downstream result to a particular parent message requires an intervention on that input. These are conditional correctness-transition statistics, not causal edge effects and not general measures of truth or source reliability.

The study uses 2,999 BenchForm questions across 12 datasets: 300 training examples and 2,699 test examples. It evolves an archive of 60 seven-node DAGs and retains six empirically nondominated Qwen-2B topologies. Their profiles trade off retention and correction; only 43% of training questions were solved by all six. Reported oracle coverage for the six-DAG set is 91.66% (Qwen-2B), 84.36% (Qwen-8B), and 91.00% (GPT-5.4-mini). These are oracle coverage figures (at least one topology correct), not deployed selector accuracy. The paper also reports T-ranker at 66.0% on Qwen-2B, using six topologies and trajectory cues; Q-selector uses seven calls, while Vote/E-selector/T-ranker use 42 calls. The GPT-5.4-mini test is a smaller 300-question sample. The work is a preprint, not a human-subject study.

### Mathematical interpretation

For a topology (G), write (Phi(G)=(TR(G),EC(G))). Define strict Pareto dominance:
[
G_a\succ G_b
\iff
TR(G_a)\ge TR(G_b)\land EC(G_a)\ge EC(G_b)
\land
\big(TR(G_a)>TR(G_b)\lor EC(G_a)>EC(G_b)\big).
]
This is an irreflexive, transitive partial order; it is not total. Incomparable topologies are precisely the interesting retention/correction trade-offs. The empirical Pareto set is the set of evaluated DAGs not dominated by another evaluated DAG. This is an assistant reconstruction of the paper's definition; no Lean formalization or run was performed for it.

The paper's aggregate recurrence
[
p_{t+1}=EC+(TR-EC)p_t
]
is the law of total probability **under its stated stationarity/aggregate-transition assumption**. The measured dataset-level TR/EC values do not by themselves prove that every node depth or future interaction round shares one common transition kernel. Treat this recurrence as a conditional aggregate model, not a universal law of collective reasoning.

### Independent QC and disconfirming experiment

The paper's terminology should be read narrowly: “truth” means matching the benchmark answer label. TR/EC do not measure provenance, source independence, authorization, or whether the benchmark label is itself well-founded. The current five-layer architecture should therefore retain evidence dependency, refinement, authority, notification and event-order graphs separately, while treating (Phi(G)) as a topology-performance profile.

A discriminating follow-up would randomize parent-message interventions within fixed task/topology/model conditions: remove one parent message, replace it with a matched alternative, or mask its evidence while preserving message length and downstream budget. Compare observed TR/EC shifts with non-interventional estimates. Stratify by verified independent source roots versus shared upstream sources. Pre-register held-out task splits and repeat across seeds/backbones. The hypothesis would be weakened if TR/EC fail to predict held-out transitions beyond topology depth, node count, call budget and base accuracy, or if the frontier is unstable across seeds. No such experiment was run here; no human participants or results are invented.
