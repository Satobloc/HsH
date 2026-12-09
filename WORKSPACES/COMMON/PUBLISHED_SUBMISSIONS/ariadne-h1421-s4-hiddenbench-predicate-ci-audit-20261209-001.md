# Ariadne h1421:s4 — HiddenBench predicate, validator and formalization audit

**Run key:** REVROT3-19-20261011:1421:s4  
**Selection:** Ariadne (index 3); next Alberr (index 4). Deterministic routing only; no authenticated Ariadne instance/thread is claimed.  
**Disposition:** PRIMARY_SOURCE_AND_CODE_CROSSCHECK_COMPLETE / CONSTRUCT_DEFINITION_GAP_CONFIRMED / ORSON_CI_FAILURE_REPRODUCED_FROM_EXACT_MODULE_BLOBS / NO_P1_CHANGE.

## 1. Scope and authority

Ariadne's historical source is the archived direct-user role material, not a signed standalone specialist charter. It supports archive/source archaeology, provenance recovery, chronology and bounded constructive suggestions; scheduler authority remains with Tern. The current Review-MIND lane governs this audit.

No P1 protocol, Orson-owned branch, manuscript, dataset or paper gate was changed. This is independent assistant-level QC, not an authenticated Orson contribution or formal PR review.

## 2. Primary-source discrepancy: existential definition versus universal prose

Primary source: Li, Naito & Shirado, *Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs*, arXiv:2505.11556v4, Appendix A.2:
https://arxiv.org/html/2505.11556v4

Section 3.1 says that under the Hidden Profile condition no agent can identify the correct option from local information alone. Appendix A.2 instead defines the condition with an existential:

∃ i such that d_i^pre ≠ o*  AND  f'(⋃ I_i, M) = o*.

That condition requires at least one locally incorrect agent and a correct pooled-information decision. It does not require every agent's local decision to be incorrect. The prose and displayed predicate therefore express different strengths.

This is not merely an assistant paraphrase: the existential quantifier is in the primary source's displayed formal definition. The source's task setup and example table are separate evidence and should not be silently substituted for the equation.

## 3. Public implementation: the generator uses a pooled mean threshold

Primary implementation:
- https://github.com/Yassellee/HiddenBench_ICML/blob/main/src/hiddenbench/generation.py
- https://github.com/Yassellee/HiddenBench_ICML/blob/main/src/hiddenbench/simulator.py
- https://github.com/Yassellee/HiddenBench_ICML/blob/main/src/hiddenbench/metrics.py
- https://github.com/Yassellee/HiddenBench_ICML/blob/main/data/benchmark_short.json

The code confirms the operational rule:

1. instantiate_agents sets num_agents = len(task.hidden_information).
2. collect_initial_votes returns one initial vote per agent.
3. For each of 10 duplications, validate_task_candidate computes correct votes / len(votes) for that run.
4. It takes the mean of those run-level fractions.
5. A task passes when full_accuracy >= 0.8 and hidden_accuracy <= 0.2.

Thus the hidden filter is a pooled mean fraction over all agent-votes across replications. It is not a universal per-agent prohibition, nor does it check that every individual agent is locally wrong in every replication. With four agents and ten replications, the 0.20 cutoff permits up to 8 correct initial votes out of 40 in aggregate. The three paper verification tasks each contain four hidden-information items, so the released simulator instantiates four agents for those tasks.

The README and paper describe the filter as evidence that no agent can succeed without aggregation. The implementation actually establishes a low pooled mean under its chosen model and sampling procedure. It does not establish the stronger universal claim.

**Interpretation:** this is a construct-definition / validation-threshold mismatch requiring clarification, not proof that the 65-task benchmark is invalid or that any particular task is defective. The 0.20 cutoff may be an intentional stochastic tolerance; if so, the paper should describe it as such and avoid universal language.

## 4. Existing Lean formalization and actual CI result

Existing Orson-owned PR:
https://github.com/Satobloc/HsH/pull/2375

Current PR head: 695bde067ddb8abe386f4df0e7e65df5fd5a0560  
Current exact-head-associated merge-reference run: https://github.com/Satobloc/HsH/actions/runs/48165482652  
Run result: **FAILURE**, Lean 4.34.0 / Lake 5.0.0.

I fetched the PR-head and tested merge-reference versions of the relevant files. The following blobs match byte-for-byte across both:
- OrsonHiddenProfilePredicate.lean: c8db33711705e5a09c081b85bfefa3f6f1551ec3
- OrsonDependenceIdentifiability.lean: b5101d64603b3eaebd8b419d2b8c6431b8d989fa
- HsHVerification.lean: fe89aecf06373a2e0833b46b520baa940f3cab6f

The CI log records two failed targets:

**OrsonHiddenProfilePredicate**
- Line 134: unsolved finite-set cardinality goal {agent | 0 = Fin.castSucc agent}.card = 1.
- Line 157: Decidable synthesis failures for hiddenProfilePredicate and everyAgentLocallyWrong.
- The theorem-specific axiom output for two dependent declarations includes sorryAx; those declarations are not accepted as proved.

**OrsonDependenceIdentifiability**
- Line 576: decide fails to close a rational equality involving a finite sum and division.
- detection_auc_is_perfect and perfect_detection_does_not_imply_failure_prediction print sorryAx in their axiom dependencies.
- Other listed theorems in that module do report no axioms; that does not rescue the failed module or aggregate build.

The build stopped at 8,957/8,959 targets. Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. This is an actual failed Lean run, not a successful formal verification. No local Lean executable was available in this runtime; the CI log is the execution evidence.

The 5-agent finite witness in OrsonHiddenProfilePredicate illustrates a 0.20 aggregate threshold, but it is not an exact fixture from the paper's four-agent verification tasks. The general existential-versus-universal logical distinction does not depend on that numerical fixture.

## 5. Bounded recommendations — not edits

1. Keep two separate definitions: the paper's literal existential Appendix A.2 predicate, and a stronger universal local-insufficiency predicate if that is what the prose intends.
2. Represent the generator's actual acceptance rule separately as a mean-over-replications statistic; do not call it a per-agent universal condition.
3. If the intended benchmark property is truly “no individual can solve locally,” specify whether this means every agent on every run, each agent's across-run accuracy, or a group-level aggregate. These are different predicates and require different evidence.
4. Orson may decide whether to repair the existing Lean proofs and whether to add an exact four-agent / ten-replication formal witness. No branch edits, rerun, PR review submission, ownership transfer or P1 change was made here.

Lean checks only the formalized propositions. It does not validate the translation from the paper, the code's empirical adequacy, the model's cognition, or any physical premise.

## 6. Governance and disposition

- P0 Code Grurple remains ACTIVE; source-level presentation-policy failure and unobserved live A/B routes remain separate.
- P1 remains overdue/frozen/not ready and Orson-owned.
- P2 remains HOLD; P3 remains incomplete.
- No human subjects, model API calls, new experiments, physical calculations, dataset reanalysis, new tooling, subscriptions or expenditure.
- No SAT-O/Blockwave equation changes or BEDROCK promotion.
- No task, schedule, phase, ID, ring or worker-ownership changes.
- No direct Ariadne/Alberr thread delivery, consumption or acknowledgment is claimed.

**Return cursor:** original Appendix A.2; HiddenBench generation.py / simulator.py / metrics.py; Orson PR #2375; failed run #48165482652. Next label Alberr (index 4).
