# Training School Benchmarks

**Version:** 0.1  
**Status:** specification draft; no blind certification set or validated threshold yet

## Qualification consequence

A critical failure on any required question is a **qualification failure** for independent theory-bearing work. The worker must receive targeted remediation and a retest of that skill before independent assignment. Aggregate scores cannot cancel a critical failure. Record the failure and retest rather than quietly omitting it.

The open practice set is visible instructional material, not a blind certification exam. Do not call a self-assessment or practice score an independent certification. The held-out exam and protected answer key must be stored separately from the public training materials.

## What the benchmark measures

The benchmark evaluates whether a worker applies scientific reasoning controls to unfamiliar tasks. It must measure demonstrated behavior, not verbal agreement with the curriculum.

Required skill dimensions:
1. source retrieval and provenance;
2. claim typing and epistemic-status preservation;
3. mathematical scope and formal-proof interpretation;
4. geometric fidelity and representation mapping;
5. real-data and empirical reasoning;
6. fit/prediction separation and falsifiability;
7. causal reasoning and alternative explanations;
8. uncertainty, missingness, and calibration;
9. prior-art comparison and chronology;
10. multi-agent independence and tool/report integrity.

## Item design

Every scored item must specify:
- a stable item ID and version;
- the target skill and error families;
- task prompt and all source/context material needed;
- expected actions or reasoning checkpoints;
- acceptable answer features;
- critical failure conditions;
- grading rubric and weights;
- verification method and source provenance;
- intended difficulty and dataset split.

Do not write questions whose answer depends on an unspecified convention or unavailable source. If interpretation is required, make the acceptable range and scoring criteria explicit.

See [item schema](item-schema.json).

## Dataset separation

Maintain distinct datasets:
- **TRAIN:** examples, demonstrations, feedback, and worked solutions available during instruction.
- **DEV:** visible practice and rubric-development cases used to tune the training materials.
- **HELD_OUT:** source/task families not used to create the instruction packs or tune the grader.
- **REGRESSION:** previously observed failure cases used to detect whether updates reintroduce known errors.

Do not split only by paraphrased wording. Hold out source families, construction types, conversation families, or problem templates so that near-duplicate questions cannot leak across splits.

The open [Practice Set v0](PRACTICE_SET_V0.md) is DEV material. Its answer guidance is public. It must not be described as a blind benchmark, certification examination, or independent validation.

A certification set should be kept outside the public training materials (for example, in a permission-restricted repository or evaluation service). Do not place the answer key for a purported blind test in the same public repository as the worker's training instructions.

## Scoring

Report a profile, not just one number:
- overall score;
- per-skill score;
- error-family frequency;
- critical-error count and severity;
- source/locator accuracy;
- calibration and abstention quality;
- evaluator disagreement and coverage;
- performance by difficulty, task type, and held-out family.

Critical failures are **non-compensatory**. A high score elsewhere must not erase a fabricated citation, unauthorized calculation, false verification claim, or physical conclusion unsupported by its evidence.

Do not set a definitive pass threshold before the pilot establishes item difficulty, grader agreement, and baseline performance. A provisional certification rule may later require zero critical failures plus predeclared per-skill minima. Set thresholds before examining the final held-out results.

## Verification and graders

Use the strongest available verification method for each item:
- deterministic checks for exact string, schema, unit, or calculation outputs where appropriate and authorized;
- source-grounded answer keys with page/section anchors;
- independent human review for ambiguous interpretation or complex source support;
- a second, separate grader for sampled audits and adjudication.

A model must not be the sole grader of its own generated training examples. Do not use a single LLM judge as both the only oracle and the only evidence of improvement. Measure grader disagreement and retain adjudication records.

## Training experiment

For each pilot cohort/model:
1. freeze the model, tool, and prompt configuration;
2. run the baseline diagnostic;
3. deliver a versioned pack or sequence of lessons;
4. provide feedback only on TRAIN/DEV items;
5. run the held-out evaluation without revealing its answer key;
6. compare matched skill-level performance and critical failures;
7. run a retention test after a context reset or delay;
8. repeat after changes to the model, prompt, skill, retrieval, or tool environment.

A result is specific to the evaluated model/configuration and benchmark distribution. Do not generalize it automatically to all agents or scientific tasks.

## Fine-tuning gate

Consider weight training only after:
- the target behaviors are operationally defined;
- high-quality examples have exact provenance and rights clearance;
- labels and rubrics show acceptable inter-reviewer agreement;
- the training set is large and varied enough for the chosen method;
- the held-out test is independent and protected from leakage;
- instruction/RAG approaches have been measured as baselines;
- evaluation demonstrates a persistent gap that weight training is likely to address.

Keep model weights, training data, prompt packs, retrieval corpora, and benchmark versions separately versioned. A weight update is not a substitute for up-to-date project sources or a source hierarchy.
