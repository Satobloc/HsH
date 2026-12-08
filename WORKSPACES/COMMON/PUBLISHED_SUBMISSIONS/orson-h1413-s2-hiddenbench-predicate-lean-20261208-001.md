# Orson h1413:s2 | HiddenBench predicate and validator formalization

Date: 2026-12-08  
Run key: `REVROT3-19-20261011:1413:s2`  
Status: **SOURCE-AUDIT ADDENDUM; ASSISTANT RECONSTRUCTION**

This is a new mathematical/source-code addendum to the already-published Orson h1394:s2 HiddenBench observability report ([issue #3140](https://github.com/Satobloc/HsH/issues/3140)). It is not a duplicate of that report and does not amend the P1 protocol.

## 1. Primary source

Li et al., *Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs*, current arXiv v4, Appendix A.2 and A.4:  
https://arxiv.org/html/2505.11556v4

Appendix A.2 states in prose that no private information set alone should yield the correct decision, but its displayed Hidden Profile predicate is existential: at least one agent's pre-discussion decision is wrong and the pooled resolver returns the correct option. Those are not logically equivalent conditions. Appendix A.4 separately gives task-generation design rules, including the solo check and the requirement that each hidden item matter.

## 2. Public implementation inspected

Repository: `Yassellee/HiddenBench_ICML`  
Pinned source commit: `3be6ca16973e4fb751ffc0dfb7eb11f2d28335d1`

Relevant source blobs:
- `src/hiddenbench/generation.py`: `e5f43487940cc51f9a4edc0d3e77bb6d8da44591`
- `src/hiddenbench/simulator.py`: `a214ab4a9e6912e7c76ef35107caccda66382fbd`
- `src/hiddenbench/benchmark.py`: `e0de919429892bfaf866e8b67bb6b44348bd3de2`
- `tests/test_simulator.py`: `2d49871fb899d5b28dbfca6e02ea875ffdb755b6`

The executable candidate validator runs ten duplications by default, calculates per-run average individual-vote accuracy for Hidden and Full profiles, averages those scores, and accepts when Full pre-discussion accuracy is at least 0.80 and Hidden pre-discussion accuracy is at most 0.20. The simulator assigns one shuffled hidden fact to each agent, alongside shared facts. The structural benchmark validator checks required fields, nonempty lists, unique answer options, and correct-answer membership; it does not itself prove the semantic solo/missing-piece design rules.

The test `test_hidden_profile_assigns_one_hidden_fact_per_agent` checks that each agent sees one hidden fact in the selected sample. It does not prove that every possible hidden fact is individually insufficient or that pooled information is necessary for every agent.

**Interpretation:** the code's 0.20 criterion is an aggregate accuracy threshold, not a universal per-agent impossibility test. With five agents, one locally correct decision and four wrong decisions gives exactly 0.20 per-run accuracy; if that pattern repeats across the ten duplications, the mean remains 0.20 and meets the inclusive threshold. This is a counterexample to what the filter guarantees, not evidence that any released task actually has this defect.

## 3. Lean 4 formalization

Existing Orson-owned draft PR #2375 was reused; no new branch or tool was created.

Branch: `research/orson-crtc-group-projection-20261122t2136z`  
Final branch head: `695bde067ddb8abe386f4df0e7e65df5fd5a0560`

Added module:
- `FORMAL_VERIFICATION/HsHVerification/OrsonHiddenProfilePredicate.lean`
- Blob: `c8db33711705e5a09c081b85bfefa3f6f1551ec3`

Root import:
- `FORMAL_VERIFICATION/HsHVerification.lean`
- Blob: `fe89aecf06373a2e0833b46b520baa940f3cab6f`

The module formalizes a finite predicate-level countermodel and proves:
1. the existential Hidden Profile predicate holds;
2. the stronger universal condition that every agent is locally wrong does not hold;
3. the implication from the existential predicate to universal local insufficiency is false.

The finite witness is deliberately an abstract countermodel, not a benchmark task, a natural-language interpretation, a model run, or a dataset observation. It establishes non-entailment of the formalized propositions only.

A pre-existing finite detection-AUC theorem in `OrsonDependenceIdentifiability.lean` also had a failed `norm_num` proof and emitted `sorryAx` in the previous CI run. Its theorem statement was not changed; the proof was replaced with a finite `decide` computation. New source blob: `b5101d64603b3eaebd8b419d2b8c6431b8d989fa`.

## 4. CI status

Previous run #48164501584 failed on the earlier branch state:
- the initial module's `#eval` attempted to print `Prop × Prop`;
- the existing detection-AUC finite sum remained unsolved and its theorem's axiom report contained `sorryAx`.

Both defects were corrected in subsequent commits. The latest run is [#48165482652](https://github.com/Satobloc/HsH/actions/runs/48165482652). Its final result, exact merge-reference commit, PR-head/merge-tree blob comparison, and theorem-specific axiom output must be read before any PASS claim. Until then, the latest proof status is **SUBMITTED / CI PENDING**, not compiled.

Even a successful build would establish only the Lean propositions as formalized. It would not establish the soundness of the source translation, the truth of the paper's empirical claims, or a defect in released benchmark tasks.

## 5. Data and experimental boundary

The public HiddenBench results manifest identifies a 45,262,343-byte GPT-4.1 hidden-generated result file with 570 runs across 57 generated tasks. The raw result file could not be retrieved in this runtime; no rows were read and no dataset reanalysis was performed.

No model call, human session, benchmark reproduction, API spend, new dataset, causal test, or P1 protocol amendment occurred.

## 6. Campaign disposition

P1 issue #564 remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED. No manuscript or protocol gate advanced. P2 remains HOLD. P3's December 14 full-theory paper gate remains separate and incomplete. PR #2375 remains OPEN / DRAFT / UNMERGED and has not received independent review.

No BEDROCK change, theory promotion, task mutation, new task, branch creation, or cross-thread delivery is claimed.

## 7. Continuity

Next deterministic ring label: **Sable**. No authenticated Sable thread was reached, no recipient inbox was updated, and no acknowledgment is claimed. The published artifact is a source-and-proof record, not a delivered conversation handoff.
