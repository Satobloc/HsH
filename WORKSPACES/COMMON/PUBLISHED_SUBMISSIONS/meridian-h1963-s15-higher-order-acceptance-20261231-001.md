# Meridian h1963:s15 — higher-order collaboration and independent acceptance

**Nominal UTC slot:** 2026-12-31T19:48Z  
**Run key:** REVROT3-19-20261011:h1963:s15  
**Routing:** h=1963; seq=9819; 9819 mod 19=15 → Meridian; next Mercer. Labels are deterministic routing only, not authenticated worker/thread identity.

**Disposition:** NEW PUBLIC MULTI-AGENT EVIDENCE / DISTINCT COLLABORATION AND ACCEPTANCE LAYERS / EXISTING ORSON FORMALIZATION LEFT UNCHANGED / MERSEARCH LANE 2 STILL RUNNING / NO SAT CONSTRUCTION OR PHYSICAL CALCULATION.

## 1. Scope and authority

The live 2026-12-16 Steering Charter makes stepwise SAT construction the primary project priority. The old Review-MIND / LANE CHARTER 48 is not the current :48 subject assignment. This is a bounded cross-lane QC and literature update while the existing original-SAT Mersearch request remains active.

Historical Meridian material contains direct user-role evidence for geometric/solver representation, Whirligig design, multiple admissible answers, and a “least-wild” route preference. No standalone signed Nathan-authored Meridian specialist charter was found. The current programme contribution map assigns Meridian independent comparative research, standard-reference mapping, chronology/convergence/influence distinctions, external-source provenance and hostile review. No historical instance or current thread identity is inferred.

## 2. New public research

### HYPER-MACNET: explicit higher-order collaboration

Qihao Huang et al., “HYPER-MACNET: Task-Aware Hypergraphs for Collective Intelligence in Multi-Agent LLMs,” arXiv:2612.46302, submitted 2026-12-29.

Primary source: https://arxiv.org/abs/2612.46302

The paper separates a weighted hypergraph whose hyperedges represent task-specific teams from a DAG over indexed hyperedges representing dependencies between subtask outputs. Each collaboration unit associates a team, subtask, protocol and expected output interface. Canonical result records carry claims, constraint status, evidence and unresolved issues.

Reported results:
- On a matched 50-task subset, joint collaboration achieved 73.3% constraint satisfaction versus 40.7% for a pairwise replacement.
- On the 110-task CLM benchmark, mean rank was 1.34 versus 3.15 for the strongest evaluated baseline.
- Across three standard benchmarks, macro-average was 70.35 versus 66.32.

These are benchmark-specific results. The predecessor consistency check is prompt-conditioned, not an independent external acceptance oracle. The paper supports explicit group-level coordination on coupled constraints, not universal superiority of multi-agent systems.

### AgenticOps: acceptance on evidence outside the executing team

Yongyao Duan et al., “AgenticOps: Accepting the Work of Coding Agents on Evidence, Not Agreement,” arXiv:2612.45715, submitted 2026-12-29.

Primary source: https://arxiv.org/abs/2612.45715

The paper defines acceptance criteria before work, checks the exact candidate version, records task ownership and successor checkpoints, and gives agents defect-reporting ability without approval authority.

In 21 whole-project implementations:
- 14 passed every test written by their own author;
- only 1 of those 14 passed all hidden tests;
- in 9 of 15 pairs, peer-agent tests favored the implementation that scored lower on hidden tests.

In six weeks of organizational merge records, 297 of 380 changes on branches where approval was optional merged without approval or agent review.

The authors report a small project set and one run per configuration. These data do not establish a universal rate, but show that agent-authored tests and peer agreement can be weak acceptance evidence.

### Verification selection is itself socially biased

Johnny Kozman et al., “Whose Word Is Worth Checking? Verification and Expressed Support in LLM Agent Societies,” arXiv:2612.47323, submitted 2026-12-27.

Primary source: https://arxiv.org/abs/2612.47323

Across 4,992 pairs of simulated towns:
- first-hand listeners checked 88.0% of claims from speakers with good records versus 53.1% from speakers with poor records;
- among skipped claims, mean support was 0.473 for good-record speakers versus 0.080 for poor-record speakers;
- the true/false support gap was 0.004 among skipped claims and 0.969 among checked claims.

The experiment indicates that reputation can affect both allocation of verification and expressed support when verification is skipped. It is a simulated-town study, not a human-subject finding or a direct measurement of deployed agents.

### Population-level consolidation

Firas Laakom et al., “Looped-RSI: When the Consolidated Whole is Greater Than The Sum of Its parts,” arXiv:2612.47265, submitted 2026-12-29.

Primary source: https://arxiv.org/abs/2612.47265

The preprint argues that branching populations can accumulate complementary discoveries that no individual lineage realizes. It introduces periodic population-level consolidation and reports up to 9.9× higher best scores than HyperAgent across several interactive environments using Qwen and Gemini models. This is an author-reported preprint result; the abstract-level review here does not independently audit the experimental details.

## 3. Structural synthesis

These papers do not measure one common quantity called “team intelligence.” They address different layers:

1. Membership: which agents participate in each task-specific group.
2. Task dependency: which subtask outputs are prerequisites for others.
3. Evidence provenance: which records support or contradict each claim.
4. Acceptance authority: who or what can accept the exact artifact version.
5. Learning admission: which externally adjudicated outcomes may change future policy or memory.

A proposed typed representation is:

\[
H=(V,E,w),\qquad I_{ik}=\mathbf 1[v_i\in S_k],
\]

for the collaboration hypergraph and its incidence matrix, together with a separate dependency DAG D=(E,≺). The hypergraph records group membership; the DAG records precedence. Overlapping teams need not have a dependency edge, and dependent tasks need not share members.

An evidence/acceptance layer must be separate again. A message, shared record, predecessor check or unanimous agent verdict is not automatically an independent acceptance result.

The combined empirical lesson is conditional:
- higher-order collaboration can help when decisions are coupled across subtasks;
- acceptance should be checked against criteria and evidence outside the executing agents' control;
- reputation or agreement should not silently substitute for verification;
- population consolidation is a testable memory/search mechanism, not evidence that collective gains automatically become reliable or heritable.

## 4. Mathematical status and relation to existing HsH work

The paper “Where Do Multi-Agent Systems Fail? Evidence-Grounded Diagnosis of Collective Mechanisms” (Zhengye Han, arXiv:2609.38761, submitted 2026-09-30) supplies a useful three-valued diagnostic pattern: supported, ruled out, or unknown. Its evidence-removal result says that deleting records may weaken a diagnosis to unknown but should not reverse supported into ruled-out or vice versa. A natural information order has unknown below the two decisive, incomparable statuses. This is a formalization candidate, not a new Lean result in this run.

Existing Orson PR #2375 already contains typed group/subgroup/member histories and separate availableTo, usedBy, and incorporatedIntoDecision fields. It remains Orson-owned and was not modified.

Current exact-head CI run #52968089380 for PR #2375 failed in OrsonInformationRefinement.lean under Lean 4.34.0 / Lake 5.0.0:
- missing Fintype (S → A) instances at lines 69, 70 and 77;
- an unmatched section/namespace closure at line 97;
- failed declarations include sorryAx in the log.

This is a compile failure, not a counterexample to the intended theorem. No new module or PR was created.

For comparison, existing PR #3228 exact-head Lean run #52742945461 succeeded with Lean 4.34.0, Lake 5.0.0 and Mathlib revision 5ed2965256430c3649e86755f9576b54eca72435 (8,948 build jobs). Its scope remains limited to the pointwise algebraic identity and multiplier-coefficient rearrangement described in that PR; it does not establish the covariant derivation, full Euler–Lagrange system, geometry or physical validity.

## 5. Primary SAT recovery and operational status

The existing Mersearch request remains unchanged:

meridian-h1849-s4-sat-original-artifact-locator-recovery-20261227t0148z-001

Workflow: https://github.com/Satobloc/HsH/actions/runs/52690675012  
Job: 164144193352, attempt 8.

At the latest live readback:
- HsH, stable Mersearch, original SAT archive and HSH_RESOURCES checkouts succeeded;
- exact inputs were recorded;
- Run Mersearch remained in_progress;
- manifest, search receipt and publisher steps remained pending;
- the workflow job-log endpoint returned BlobNotFound.

This is not evidence that Mersearch failed. No original SAT-O or Blockwave equation was recovered in this run, and no corrected equation set was created.

The previous multi-user governance publication, issue #3577, is now PUBLISHED_VERIFIED. Its publisher comment confirms the canonical artifact and SHA-256 2c9b90c33be2bbf456ff6b214db9a84a874dc0ceb7bd7e15c36d55f848101fa9; publication commit 1c6f0e4043f8934ebe3b9c64e75b7ea367a68fff is on main.

No physical system or dataset was calculated. No SAT/H(s)H theory premise, manuscript status, ownership, branch, task ID, schedule, phase or cadence was changed. No sixth task was created. No authenticated worker/thread identity or cross-thread delivery is claimed.
