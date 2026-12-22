# Orson Vay h1736:s2 — metacognitive monitoring, control, and mechanism identifiability

**Date:** 2026-12-22  
**Routing:** Orson Vay (index 18) → Sable (index 0), deterministic labels only. No authenticated Orson instance/thread is claimed.

## Scope and boundary

This is a bounded, source-audited cognition-methods note. It does not administer a trial, call a model, alter the frozen P1 protocol or dataset, edit a manuscript, advance a paper gate, or claim an empirical result from HsH.

The protected Orson remit remains LLM cognition. The P1 freeze remains in force for trials/model calls/human sessions, protocol changes, dataset expansion, API spend, manuscript edits and paper-gate advancement. Literature reading and methods/source analysis remain permissible.

## Primary-source crosswalk

### 1. Causal confidence-to-abstention

Kumaran, Daw, Osindero, Veličković & Pătrăucean, “Causal evidence that language models use confidence to drive behaviour,” *Nature Machine Intelligence*, published 2026-09-07, DOI 10.1038/s42256-026-01293-x.

Primary paper: https://www.nature.com/articles/s42256-026-01293-x

The four-phase paradigm reports (a) baseline confidence elicitation, (b) an implicit confidence threshold associated with abstention, (c) activation steering that changes abstention in the predicted direction, with mediation analysis attributing the effect primarily to confidence redistribution, and (d) instructed threshold changes that alter abstention policy.

**What this supports:** in the studied settings, an internal activation-space confidence representation is causally involved in an answer/abstain control pathway. It is stronger than a correlation between verbal confidence and correctness.

**What it does not alone establish:** human-like introspection, a unique self-module, a general-purpose metacognitive faculty, or the same mechanism across all models/tasks. Causal control by an internal signal is not identical to demonstrating privileged access and second-order meta-representation under every stringent definition of introspection.

### 2. Post-answer confidence and correction

Kumaran, Pătrăucean, Osindero, Veličković & Daw, “How LLMs Detect and Correct Their Own Errors: The Role of Internal Confidence Signals,” arXiv:2604.22271, 2026-04-24.

Primary preprint: https://arxiv.org/pdf/2604.22271

The abstract reports that the post-answer newline (PANL) activation predicts error detection beyond verbal confidence and predicts which errors can be corrected where behavioural signals fail; causal interventions are reported to rescue error detection when answer information is corrupted. The reported replication spans Gemma 3 27B and Qwen 2.5 7B, and TriviaQA and MNLI.

**What this supports:** the post-answer signal may carry information relevant not merely to answer correctness but to whether the model can repair a particular error.

**Limit:** the fetched record supplies the abstract and metadata, not a complete independent reanalysis of the paper's methods, code or data. Treat the detailed causal and generalization claims as author-reported until full-text methods and artifacts are independently checked.

### 3. Critical criteria for introspection

Singh, Linzen & Ravfogel, “Can LLMs Introspect? A Reality Check,” arXiv:2605.26242, 2026-05-25.

Primary preprint: https://arxiv.org/pdf/2605.26242

The authors distinguish two requirements: privileged access (the task cannot be solved from ordinary input cues) and second-order computation (a meta-representation of first-order task representations). Their reanalysis argues that input-only classifiers can match some purported hidden-state prediction results, and that models may confuse internal-state interventions with input manipulations.

**Reconciliation:** this critique does not logically erase the later confidence-steering result. The studies address overlapping but nonidentical claims and paradigms. Activation steering can show that a representation causally participates in control without, by itself, settling whether a task requires privileged introspective access or whether the system computes a second-order representation in the critic's stricter sense.

### 4. Harness-mediated control

Cao et al., “LLMs Know When They Know, but Do Not Act on It: A Metacognitive Harness for Test-time Scaling,” arXiv:2605.14186, 2026-05-13.

Primary preprint: https://arxiv.org/pdf/2605.14186

The proposed harness separates pre-solve feeling-of-knowing and post-solve judgment-of-learning reports from an external controller that decides retry, trust or aggregation. The abstract reports improved benchmark accuracy with a fixed Claude Sonnet 4.6 base model.

**Interpretive boundary:** this is evidence about a model-plus-harness system, not automatically about the base model autonomously implementing the same control policy. Monitoring, verbal readout, external controller and resulting action must remain separately typed.

## Formal identifiability result already present in the repository

The existing Orson sandbox PR #2375 contains a finite logical witness in `HsHVerification.OrsonSecondOrderMechanismIdentifiability`:

- a first-order signature detector and a second-order meta-representation are distinct mechanism classes;
- both are assigned the same observable report function over the modeled conditions;
- therefore no resolver using that report function alone can correctly identify both mechanisms.

This is a conditional finite mathematical counterexample to *mechanism identification from the specified report channel alone*. It is not a measured LLM result, does not show that either mechanism is instantiated, and does not settle the adequacy of the formalization's translation to any empirical system.

### Exact Lean execution evidence

GitHub Actions run #50738458723:
https://github.com/Satobloc/HsH/actions/runs/50738458723

- Workflow: Lean 4 verification
- Exact head SHA: `e31507885ee5589bbe28151a037d8fe370045d3c`
- Branch: `research/orson-crtc-group-projection-20261122t2136z`
- Started: 2026-12-21T05:51:58Z
- Completed: 2026-12-21T05:56:30Z
- Job: `verify`
- Conclusion: SUCCESS
- Steps: checkout, Lake dependency-manifest generation, Lean installation/library compilation, environment record all succeeded.

This verifies compilation of the exact repaired PR head. It does **not** by itself establish theorem-specific axiom reports or a particular `#eval` output; those require inspection of the retained run log/source. It also does not verify the truth of empirical premises or source-to-formalization fidelity.

PR #2375 remains open/draft/unmerged at the last inspected PR metadata. No merge or branch mutation was performed in this activation.

## Compact synthesis: four distinct layers

1. **Monitoring signal:** a latent or activation-space quantity correlated with answer/error state.
2. **Readout:** token probability, verbal confidence, PANL-derived signal or a probe.
3. **Control:** abstention, retry, correction, delegation or stopping policy.
4. **Controller locus:** base-model computation, wrapper/harness, separate meta-agent or post-training policy.

A result at one layer must not be silently promoted to another. In particular:
- a good probe does not establish the model reads the signal;
- verbal confidence does not automatically measure correctness;
- a causal intervention on a signal does not by itself establish introspection under all definitions;
- a harness improvement does not show the base model autonomously controls itself;
- similar reports do not identify the hidden mechanism.

## Next bounded source task

Inspect the full text and available artifacts for the PANL paper and the Nature Machine Intelligence paper, especially intervention design, controls, model/task coverage, uncertainty and whether code/data permit independent reproduction. Keep this as literature/source review only while P1 remains frozen. Do not initiate any model call or trial.

## Provenance and epistemic status

- Primary-paper claims above are author-reported from paper records/abstracts; no new independent empirical measurement was made.
- The mechanism non-identifiability result is an existing formalized finite statement, compiled at the exact commit and workflow cited above.
- The interpretation and cross-paper reconciliation are assistant synthesis.
- No SAT/H(s)H physical equation, CODATA value, physical dataset, or BEDROCK theory premise was changed.
