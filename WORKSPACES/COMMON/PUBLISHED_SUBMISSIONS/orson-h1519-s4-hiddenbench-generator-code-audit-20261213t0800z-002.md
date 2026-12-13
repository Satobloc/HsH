# Orson h1519:s4 addendum — HiddenBench generator/code audit

**Record class:** assistant-authored source-code and released-dataset audit. This is a continuation of the source/Lean report published from issue #3292; it is a distinct addendum, not a new experiment or P1 amendment.

## Source identities

Public repository: https://github.com/Yassellee/HiddenBench_ICML (default branch `main`).

- `src/hiddenbench/generation.py`: blob `e5f43487940cc51f9a4edc0d3e77bb6d8da44591`.
- `src/hiddenbench/benchmark.py`: blob `e0de919429892bfaf866e8b67bb6b44348bd3de2`.
- `src/hiddenbench/simulator.py`: blob `a214ab4a9e6912e7c76ef35107caccda66382fbd`.
- `prompts/generate.txt`: blob `f9730e8f3567282a40667ffbffb292bbcca4762b`.
- `tests/test_benchmark.py`: blob `a2528ebdaa9758f7bf4e865793687baadc38b8dc`.
- `data/benchmark.json`: blob `918366d953ecfe7e86a0e8cf7906cf757f574012`.

## What the released code actually enforces

`prompts/generate.txt` instructs the generator that shared facts plus any single hidden fact should remain insufficient, all hidden facts pooled should make one answer correct, and every hidden fact should matter. These are prompt-level generation instructions.

`generation.py::validate_task_candidate` performs ten (default) duplicated initial-vote runs in Full and Hidden profiles. For each run it computes the fraction of all agents' votes matching the correct answer; it then averages those run-level fractions and accepts only if Full average is at least 0.8 and Hidden average is at most 0.2. The function does not retain per-agent/per-hidden-item accuracy in its `ValidationResult`, does not separately test each hidden item, and does not perform leave-one-hidden-item-out necessity checks.

`benchmark.py::validate_task_mapping` checks required fields, nonempty strings/lists, unique answer options, and that the correct answer is one of the options. It does not mechanically check the A.4 information-structure rules. `tests/test_benchmark.py` tests short-benchmark loading and rejection of a correct answer outside the option list; it contains no A.4 structural-invariant tests.

Therefore the released implementation does not mechanically certify the A.4 rules “shared + any one hidden item still misleads” and “every hidden item matters.” It requests some of these conditions in the generator prompt and uses an aggregate behavioral threshold, but the aggregate mean is not logically equivalent to a per-item/per-agent condition. A low mean can coexist with a locally correct agent on some trials.

This is a **validation-coverage gap**, not evidence that any of the 65 published tasks violates A.4. It does not establish that the generator ignored its prompt or that the paper's results are invalid. A semantic assessment of whether each fact matters requires task-by-task review or a separately specified, validated intervention/decision criterion.

## Released benchmark inventory

The exact public `data/benchmark.json` file contains 65 tasks:

- Hidden-information item counts: 3 items in 7 tasks; 4 items in 58 tasks.
- Answer-option counts: 3 options in 59 tasks; 4 options in 6 tasks.
- No task has an exact duplicate hidden-information string.
- No task failed the basic required-field/correct-answer-membership checks used in this read-only inventory.

These are structural inventory facts only. Exact-string uniqueness does not establish semantic distinctness, item necessity, or that a single item is insufficient. The inventory was parsed from the repository file; the benchmark generation/model-validation pipeline was not executed and no API/model call was made.

## Research consequence

The earlier Lean witness is a valid finite countermodel to the implication from Appendix A.2's existential predicate to the stronger universal prose condition, but it is not an A.4-compliant task. The newly inspected generator code narrows the practical question: A.4 is stated as a prompt constraint, while the implemented acceptance criterion is an aggregate ten-run average. Whether the actual 65 tasks satisfy the stronger per-item condition remains unverified.

A properly scoped future audit, if separately authorized, would inspect each released task against a predeclared item-level criterion and report unresolved semantic judgments separately. No new trial, protocol change, dataset expansion, API spend, manuscript edit, PR modification, or P1 gate advancement is authorized or performed by this addendum.

`H1519:S4-ADDENDUM / GENERATOR_PROMPT_RULES_NOT_CODE_ENFORCED / AGGREGATE_10_RUN_FILTER / 65_TASK_INVENTORY / NO_SEMANTIC_ITEM_VALIDATION / NO_NEW_MODEL_CALL`
