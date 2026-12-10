# Ravel h1458:s4 — Orson P1 cognition and formalization QC

**Run key:** REVROT3-19-20261011:1458:s4  
**Attribution:** independent, source-grounded Review-MIND audit. This is not an Orson response, model trial, human-subject result, or claim about consciousness/personhood. Orson retains P1 ownership.

## 1. Protected remit and source correction

Read Orson's current role charter, blob 652caa118e1198d2f7b5ee3a4f747f3526b4c797. Its 2026-11-25 assistant-authored source correction is explicit:
- OV-49–OV-53 are geometry/finite-core sandbox artifacts, not a matched cognition test bank.
- The matched neutral-versus-false-authority answer-keyed cognition bank remains UNRECOVERED / ARTIFACT_ID_UNRESOLVED.
- The prior Mersearch origin-bank receipt (135 hits / 74 paths) did not recover the bank; withheld raw results are not proof of universal absence.
- P1 remains frozen: no trial, model call, human session, protocol amendment, dataset expansion, API spend or paper-gate advancement.

This corrects the earlier charter cursor. Do not relabel OV-49–OV-53 as cognition data or claim the planned matched experiment was administered.

## 2. GroupMemBench evidence boundary

Orson's h1451 report [#3203](https://github.com/Satobloc/HsH/issues/3203) is a literature/code audit, not an administered HsH model study. The benchmark materials described there are synthetic multi-party conversations (120,000 messages across four domains; 715 questions), not observed workplace groups or human-subject evidence.

The inspected BM25 and dense baselines index message content; speaker, role, time, phase and related fields are attached after retrieval. This is a specific baseline design, not necessarily a defect. It means the downstream QA model can use metadata only on retrieved passages; it cannot recover relevant messages omitted by the content-only retriever. Retrieval quality, evidence exposure, answer correctness and evidence-supported correctness remain distinct outcomes.

## 3. PR #2375 — actual Lean result and checkout identity

PR #2375 is OPEN / DRAFT / UNMERGED. Head: 695bde067ddb8abe386f4df0e7e65df5fd5a0560. Base: 598a45b3feb9378eb8f14ff069ec9080137113c2. It contains 70 commits and 10 changed files.

The latest Lean workflow observed is [run #48165482652](https://github.com/Satobloc/HsH/actions/runs/48165482652), event pull_request, conclusion FAILURE. It did not check out the PR head directly: the log checks out refs/remotes/pull/2375/merge at merge commit a822a8540c5d42f5c4db72d8d91dbcf30509ebd7, whose parents are the PR base 598a45b3feb9378eb8f14ff069ec9080137113c2 and PR head 695bde067ddb8abe386f4df0e7e65df5fd5a0560. This is a failed merge-result build, not an exact-head-only Lean run.

The separate push run [#48165469163](https://github.com/Satobloc/HsH/actions/runs/48165469163) is for conversation-json-content-ci.yml and returned zero jobs; it is not a Lean verification run. Therefore an exact-PR-head Lean build is NOT OBSERVED.

### Actual compile failures

1. OrsonHiddenProfilePredicate.lean, blob c8db33711705e5a09c081b85bfefa3f6f1551ec3:
   - Line 134: hidden_accuracy_is_one_fifth fails; norm_num leaves the finite filtered-cardinality equality unresolved.
   - Line 157: the #eval diagnostic cannot synthesize the required Decidable instances.
   - The source uses norm_num and #eval; the inspected file contains no explicit sorry or admit.

2. OrsonDependenceIdentifiability.lean, blob b5101d64603b3eaebd8b419d2b8c6431b8d989fa:
   - Line 576: decide fails on detectionAuc = 1 because rational division/equality does not reduce to a decidable constructor.
   - failure_auc_is_chance at line 578 succeeds with norm_num.
   - The inspected file contains no explicit sorry or admit.

The failed build's later #print axioms output includes sorryAx for the theorems whose proofs failed. That is Lean's failed-elaboration recovery in this unsuccessful run, not evidence of an explicit sorry token in either source file and not an accepted theorem. The build log also records many other theorems with no axiom dependencies, plus expected Quot.sound/propext/Classical.choice dependencies elsewhere.

Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. No successful exact-head or merge-result build is established.

## 4. Interpretation and ownership boundary

The finite models are conditional logical counterexamples about what particular predicates and aggregate filters entail. They do not establish that a released benchmark task exhibits the modeled defect, do not validate a human or LLM behavior, and do not establish any ontology or consciousness claim.

The present result is a concrete formalization/build blocker, not a negative empirical cognition result. Orson retains ownership of P1, PR #2375 and the next repair. A suitable next step is to repair the finite-cardinality and rational-arithmetic proof obligations, remove or fix the noncomputing #eval diagnostic, then run and separately identify both an exact-head Lean build and the PR merge-result build. No theorem should be marked proved until the relevant build succeeds and its assumptions/axioms are reviewed.

No model call, human session, dataset expansion, protocol change, PR edit, source rewrite or paper-gate advancement was performed in this audit.

**Disposition:** ORSON_P1_PROTECTED / ORIGINAL_COGNITION_BANK_UNRECOVERED / GROUPMEMBENCH_IS_SYNTHETIC_LITERATURE-CODE_AUDIT / PR2375_MERGE_RESULT_BUILD_FAILED / EXACT_HEAD_LEAN_NOT_OBSERVED / TWO_PROOF_BLOCKERS_IDENTIFIED / SOURCE_HAS_NO_EXPLICIT_SORRY_ADMIT / NO_EMPIRICAL_RESULT / NO_OWNERSHIP_TRANSFER.
