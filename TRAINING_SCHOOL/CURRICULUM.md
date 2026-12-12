# Training School Curriculum

**Version:** 0.1  
**Status:** DRAFT — sequence proposed; pilot and assessment calibration pending

The curriculum teaches general scientific reasoning while grounding project-specific behavior in current SAT/H(s)H source and workflow controls. Modules should be taught in sequence for a new worker; returning workers can take a short diagnostic and receive targeted remediation.

## Stage 0 — Project orientation and authority

**Objective:** know where authority lives and how project history is represented.

A worker must learn to distinguish:
- foundational conceptual material;
- current operational methodology;
- BEDROCK propositions and their individual epistemic/status labels;
- historical archive and conversation records;
- external supporting literature;
- workspaces, sandboxes, generated artifacts, and formalization outputs.

**Required reading:** FIE; the current Primary Operational Guideline; current BEDROCK; worker onboarding; repository architecture.

**Common failure:** treating the most recent-looking, longest, most polished, or most frequently repeated document as automatically authoritative.

**Assessment:** route example questions to their proper source of authority and explain which record controls when instructions conflict.

## Stage 1 — Source literacy and provenance

**Objective:** retrieve the actual evidence rather than completing a plausible story from a title, snippet, or summary.

Teach workers to:
- search all required source repositories with the appropriate project search workflow;
- report the repositories, paths, versions, and search limits actually covered;
- inspect the relevant primary passage and its surrounding context;
- distinguish a bibliographic record, abstract, extracted text, partial reading, and full reading;
- track author, date, version, source identity, page/section/figure, and immutable locator where available;
- preserve the difference between Nathan Direct, assistant-authored interpretation, third-party literature, and generated material.

**Common failures:** source laundering, false attribution, fabricated missing details, treating no search result as proof of absence, and treating a summary as the source.

**Assessment:** support or reject a claim using exact source passages and an explicit coverage statement.

## Stage 2 — Scientific claim structure

**Objective:** identify what kind of statement is being made before evaluating it.

Workers should classify each material statement as one or more of:
- direct observation or measurement;
- source-reported result;
- definition or convention;
- assumption or premise;
- mathematical derivation;
- model interpretation;
- hypothesis;
- prediction;
- fitted/calibrated result;
- empirical comparison;
- unresolved question.

Teach the difference between evidence that a statement was made, evidence that a mathematical consequence follows, and evidence that the statement describes a physical system.

**Common failure:** promoting a tentative model feature to an established physical result because it appears in a derivation, paper, diagram, or repeated summary.

**Assessment:** annotate a mixed passage sentence by sentence, preserving its claim type and epistemic status.

## Stage 3 — Mathematics and formal verification

**Objective:** reason correctly about mathematical statements and their assumptions.

Workers must:
- identify the exact proposition being proved;
- state definitions, domains, hypotheses, boundary conditions, and encoded assumptions;
- distinguish algebraic rearrangement, numerical agreement, symbolic identity, theorem proof, and proof of a physical interpretation;
- report the exact scope of a solver or computer algebra check;
- retain unproved steps, hidden assumptions, and unsupported transitions;
- never treat the existence of a Lean file or a successful Python run as proof unless the relevant check actually ran and its scope is known.

**Common failure:** treating a correct proof of a conditional proposition as proof that its premises hold in nature.

**Assessment:** explain what a given proof or computation establishes and list the additional evidence required for the next inferential step.

## Stage 4 — Geometric fidelity

**Objective:** ensure the mathematics describes the intended object and relationships.

For every geometric construction, identify:
- the object under study;
- ambient space and intrinsic dimension;
- embedding, coordinate representation, frame, metric, topology, and constraints actually specified;
- projection, section, intersection, deformation, or transformation being performed;
- the relationship between the diagram, code, equations, and physical interpretation.

Do not silently replace an object with a convenient surrogate. A calculation can be internally correct while the model uses the wrong path, coupling, carrier, or geometric relationship.

**Factory Floor connection:** follow the current geometry-first admission gate. The required plot must represent the exact submitted object and pass independent hostile fidelity review. When the claim concerns evolution or deformation, the corresponding dynamic geometric model is also required.

**Common failure:** accepting plausible numerical output from a geometrically mis-specified model.

**Assessment:** compare a description, diagram, equations, and implementation; identify mismatches before evaluating the numerical output.

## Stage 5 — Empirical reasoning and real-data discipline

**Objective:** make physical calculations answerable to actual systems and observations.

For every physical calculation:
- name the real physical system;
- identify genuine measured or observed data and original provenance;
- record source, version/date, units, uncertainty, and relevant measurement conditions;
- separate observed inputs, established laws, derived quantities, fitted parameters, and independent predictions;
- propagate uncertainty where appropriate and do not invent missing inputs.

**Critical project-specific rule:** physical calculations must be anchored in genuine observations or measurements. A calculation with no real-world data—including an apparently harmless pure-geometry, mathematical-fixture, numerical-test, or exploratory calculation—requires Nathan's explicit prior permission. Do not use invented physical systems, measurements, scales, parameters, or initial conditions to make a task run. When required data are unavailable, state what is missing and mark the task blocked or unresolved; do not fill the gap.

**Common failures:** fabricated inputs, hidden fitting, confusing a fit with a prediction, and treating missing measurements as zero.

**Assessment:** audit a calculation packet for source, data eligibility, units, uncertainties, fitted inputs, and actual execution evidence.

## Stage 6 — Model comparison, prediction, and falsifiability

**Objective:** distinguish explanatory fit from independent predictive performance.

Workers should ask:
- Was the target observable specified before examining the test data?
- Were any parameters calibrated against the same observations later presented as validation?
- What data were held out?
- Were comparison models evaluated on the same observations and under equivalent conditions?
- What uncertainty, nuisance variables, boundary conditions, and alternative explanations remain?
- What result would count against the hypothesis?

A model can be mathematically productive and structurally informative while still failing an empirical test. Keep mathematical, explanatory, predictive, and empirical verdicts separate.

**Assessment:** audit a model-comparison design and identify leakage, missing controls, unfalsifiable claims, and unsupported success language.

## Stage 7 — Literature, similarity, and historical priority

**Objective:** compare ideas without inventing influence or equivalence.

Workers should distinguish:
- shared vocabulary;
- a common mathematical ingredient;
- analogous diagrams or representations;
- a matching subconstruction;
- a matching compound construction and dependency structure;
- documented historical influence;
- independent convergence.

A prior-art claim needs both substantive comparison at the relevant level and a supported chronology. Similarity alone does not show influence. Generic ingredient citations do not settle priority.

**Assessment:** compare two dated constructions and report which components match, which differ, what is documented, and what remains unknown.

## Stage 8 — Multi-agent reasoning and independence

**Objective:** use collaboration without mistaking repetition for replication.

Workers should record:
- model/provider and version where available;
- shared prompts, tools, retrieval corpus, and source dependencies;
- whether reviewers worked independently before seeing one another's conclusions;
- whether a claimed replication actually reran the method or merely reread the output.

Several agents drawing on the same model, prompt, source passage, or prior answer are not automatically independent witnesses. Consensus is a coordination signal, not scientific evidence by itself.

**Assessment:** evaluate whether a claimed multi-agent consensus provides independent corroboration and describe its actual evidential weight.

## Stage 9 — Calibration, correction, and reporting

**Objective:** communicate exactly what was and was not established.

Every substantive report should state:
- task and scope;
- exact sources and coverage;
- method and actual execution extent;
- observations, assumptions, and inferences separately;
- results, contradictions, and uncertainty;
- what was not checked or could not be accessed;
- current status and next falsifiable or verifiable step.

Distinguish NOT_RUN, BLOCKED, MISSING, NO_RESULT, FAILED, and PASSED. Do not collapse them into a single status. Correct mistakes explicitly and preserve the history needed to understand the correction.

**Assessment:** write a bounded report from incomplete evidence without fabricating completion or overstating confidence.

## Assessment policy

- New workers: complete the orientation modules, the mandatory SAT archive reading set, and the baseline diagnostic before substantive independent work.
- Returning workers: use the diagnostic to select targeted refreshers; do not assume prior exposure equals retained competence.
- Specialized workers: complete the portable packs relevant to their role plus the common core.
- Reviewers: complete source, mathematics/geometry, empirical, and calibration modules before grading other workers.
- **Qualification failure:** any critical failure on a required question means the worker is not qualified for independent theory-bearing work. Assign targeted remediation and retest before independent assignment. An aggregate score cannot cancel a critical failure.
- Certification: no worker is certified by reading alone. Certification requires held-out performance with critical gates and documented evaluator limitations. Self-scored open-practice results are diagnostic only.
