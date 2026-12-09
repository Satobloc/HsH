# SAT/H(s)H Training School

**Version:** 0.1 foundation  
**Status:** DRAFT — curriculum and benchmark architecture established; pilot validation pending  
**Audience:** SAT/H(s)H research workers, coding agents, mathematical workers, reviewers, coordinators, and future model-training pipelines

## Mission

The Training School teaches workers to reason reliably about scientific claims and the SAT/H(s)H research record. Its goal is not to make workers repeat a preferred conclusion. It is to reduce preventable reasoning errors, improve source fidelity, preserve epistemic distinctions, and make work independently checkable.

The school is organized around three connected products:

1. **Curriculum:** sequenced instruction in scientific, mathematical, geometric, empirical, and collaborative reasoning.
2. **Portable essentials:** small, self-contained instruction packs that can be inserted into an agent's system instructions, skill, task brief, or local project workspace.
3. **Benchmarks:** independently scored tasks that test whether the worker can apply the instruction to unfamiliar cases, not merely recite it.

The school is an instructional and evaluation layer. It does not create theory authority, alter BEDROCK status, certify physical claims, or replace the project's existing review and publication gates.

## Why this is not model fine-tuning yet

The first stage is **behavioral training and measurement**, not modification of model weights.

A worker can be trained through concise instructions, demonstrations, retrieval of authoritative sources, practice tasks, and corrective feedback. We should measure the effect of those interventions before deciding whether supervised fine-tuning, preference optimization, or another weight-training method is warranted.

Fine-tuning is a later option, not the starting assumption. It requires a sufficiently large, rights-cleared, provenance-rich set of high-quality examples, stable labels, held-out evaluation, and evidence that the desired behavior transfers beyond memorized cases.

## Governing source hierarchy

Training materials must route workers to current project authority rather than becoming a competing authority:

- **Fundamental Intuitions — Extended (FIE):** foundational conceptual source.
- **H(s)H/SAT Primary Operational Guideline:** current primary operational methodology; it explicitly supersedes BEDROCK where the two directly conflict.
- **BEDROCK.md:** current premise/status record, historical directives, constraints, and proposition-level routing where compatible with newer controlling instructions.
- **Newer explicit Nathan Direct instructions:** can revise or supersede earlier working documents within their stated scope.
- **Training School:** explanatory and instructional material only. It summarizes procedures and links to the controlling sources; it cannot change their meaning or status.

Required entry reading:
- [H(s)H/SAT Primary Operational Guideline](../WORKSPACES/COMMON/NATHAN_DIRECT_2026-11-08_METHODOLOGY_AND_MODEL_OVERVIEW.md)
- [BEDROCK](../BEDROCK.md)
- [Current worker onboarding](../WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md)
- [HsH repository architecture](../ARCHITECTURE.md)

Workers must check the current versions at the time of use. Training documents can become stale.

## Core learning outcomes

A trained worker should reliably be able to:

- distinguish an observation, source statement, assumption, inference, mathematical consequence, model interpretation, hypothesis, and empirical result;
- retrieve and inspect the source that actually supports a claim;
- preserve author, date, version, context, and exact source location;
- distinguish mathematical validity from applicability to the intended physical/geometric object;
- state what a calculation, simulation, formal proof, or benchmark actually establishes—and what it does not;
- avoid invented measurements, unsupported parameters, hidden fitting, and unauthorized data-free calculations;
- distinguish a prediction from a fit and a held-out test from reuse of training data;
- preserve uncertainty, failed results, missing data, and unresolved contradictions;
- recognize when multiple agents are not independent witnesses;
- correct an error without defending or silently rewriting the earlier result.

## School map

| Component | Purpose |
|---|---|
| [Curriculum](CURRICULUM.md) | Learning sequence, objectives, and module assessments |
| [Error taxonomy](ERROR_TAXONOMY.md) | Catalog of recurring scientific and reasoning failures |
| [Portable essentials](PORTABLE_ESSENTIALS/) | Modular instructions for workers with limited context |
| [Benchmark design](BENCHMARKS/README.md) | Scoring, dataset separation, verification, and evaluation protocol |
| [Open practice set v0](BENCHMARKS/PRACTICE_SET_V0.md) | Initial diagnostic exercises with visible answer guidance |

## Training cycle

1. **Baseline:** evaluate the worker before instruction.
2. **Teach:** deliver the smallest portable pack appropriate to the worker's role and observed error profile.
3. **Practice:** use worked examples and open practice tasks with feedback.
4. **Transfer test:** evaluate unfamiliar cases from held-out source families and task templates.
5. **Remediation:** teach the specific failed skill, not merely repeat the whole prompt.
6. **Retention:** retest after a context reset or delay to see whether behavior persists.
7. **Regression:** rerun the relevant benchmark after changes to prompts, skills, model versions, tools, or retrieval.

A published instruction is not evidence that workers have read it, learned it, or consistently apply it. Record actual assessment results.

## Portable essentials: design rule

Do not create one monolithic prompt. Each pack should be short, role-appropriate, independently intelligible, and usable without the rest of the school.

Every pack should state:
- when to use it;
- the failure modes it addresses;
- the minimal procedure to follow;
- what evidence or output is required;
- what must not be inferred;
- how success can be checked;
- source/version and last review date.

Pack contents are instructional aids, not guarantees. Keep detailed source material in its canonical repository and link to it rather than copying large documents into every worker prompt.

## Benchmark principles

Benchmarks must test application, not slogan recall. Use novel tasks, independent answer keys, exact source locators, explicit critical-error gates, and separate train/development/held-out splits. A single judge model must not be the sole source of truth for grading its own training examples.

The open practice set in this repository is **not** a blind benchmark. Its answer guidance is public by design. A future certification set must be separated from training materials and access-controlled or otherwise kept from the workers being evaluated.

Do not report a single aggregate score without skill-level results, critical failures, coverage, and evaluator limitations.

## Initial status and next development

This v0.1 foundation establishes the curriculum, error taxonomy, portable instruction packs, benchmark specification, and an open practice diagnostic. It does **not** claim that the curriculum has been validated, that any worker is certified, or that a held-out benchmark already exists.

Next validation steps:
1. review the curriculum and portable packs against current Nathan Direct instructions and project onboarding;
2. pilot the diagnostic against several different worker/model configurations;
3. record baseline error frequencies and grader disagreements;
4. refine rubrics and construct held-out items from distinct source/task families;
5. measure pre/post improvement and retention before selecting any weight-training strategy.

## Nathan Direct priority — training institute is first (2026-12-09)

The Training School is now the **first project priority** under Nathan's direct instruction. This is an operating programme, not a side document or a proposal to evaluate whether training could work.

- Required source set: [SAT Archive Must-Know Reading Set](SAT_ARCHIVE_MUST_KNOW_READING_SET_2026-12-09.md). These are mandatory learning materials for SAT/H(s)H workers.
- Core course: [Curriculum](CURRICULUM.md), [Core Scientific Reasoning](PORTABLE_ESSENTIALS/00_CORE_SCIENTIFIC_REASONING.md), role-relevant portable packs, and [Error Taxonomy](ERROR_TAXONOMY.md).
- Existing questions: [Open Practice Diagnostic](BENCHMARKS/PRACTICE_SET_V0.md). Workers must successfully answer the required questions; critical errors are qualification failures and require remediation before independent theory-bearing work.
- Qualification is demonstrated by answers and a transfer task, not by being shown a document or repeating a slogan. Record the worker/model configuration, question results, critical errors, source use, transfer result, remediation and retest.
- The open practice set has visible answer guidance. It is not a blind certification exam. A separate held-out assessment and protected answer key are still required; until they exist, do not report full certification.

**SAT development posture:** begin from the actual SAT source constructions and their intended 4D geometry. Use the established model vocabulary and allowed primitives as the working framework. A mathematical defect is a repair task: recover the source reasoning, identify the broken geometric or algebraic step, correct it within the model's own constraints, and verify the corrected result. Do not substitute detached skepticism for corrective work. Keep mathematical validity, geometric correspondence, and empirical status distinct.

