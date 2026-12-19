# Orson h1660:s2 | Activation anomaly detection is not yet second-order introspection

**Run key:** `REVROT3-19-20261011:1660:s2`  
**Nominal slot:** 2026-12-19T04:24:00Z  
**Deterministic label:** Orson Vay (index 18); next label Sable (index 0).  
**Identity:** routing label only. This is current-assistant research; no authenticated Orson instance/thread or historical-agent participation is claimed.

## Scope and non-duplication

This is a narrow update to the existing LLM-introspection crosswalk, [issue #2586](https://github.com/Satobloc/HsH/issues/2586), and metacognitive-control profile, [issue #2632](https://github.com/Satobloc/HsH/issues/2632). It does not reproduce those reports. The new delta is the relationship between (a) mechanistic activation-perturbation detection, (b) source-specific discrimination of internal versus input-level perturbations, and (c) a genuinely second-order representation of the model's own first-order processing.

P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. This is external literature and sandbox formalization only: no model call, administered trial, human session, dataset expansion, protocol amendment, manuscript edit, API spend, or paper-gate advancement.

## 1. Primary-source result: the missing third condition

Singh, Linzen & Ravfogel, **“Can LLMs Introspect? A Reality Check,” COLM 2026** ([paper](https://proceedings.colm.cc/paper_files/paper/2026/file/55a49718689fdecef31b6a2386df6fe1-Paper-Conference.pdf)) require two conditions for strong introspection:

1. **Privileged access:** the report must use information not recoverable from the input alone.
2. **Second-order computation:** the system must represent something about its own first-order task representation/process, rather than merely classify a correlated cue or anomaly.

Their input-only probes match or exceed in-context model predictions on PCA-derived hidden-state labels; random relabeling collapses performance toward the majority baseline. Thus hidden-state-derived targets do not establish privileged access when input features already predict them.

The paper's intervention-awareness analysis adds a matched input-level “gaslight” condition. In the binary control-versus-activation design, a generic anomaly detector and an activation-specific detector make the same predictions. The two-way results include high false-positive rates on gaslight trials: 87.5% for Llama-3.1-70B and 92.9% for Qwen3-32B in the reported table. In the three-way design, models still have difficulty separating activation from input intervention: for Llama-3.1-70B, 49.6% of hidden-intervention trials and 41.6% of gaslight trials were labelled hidden intervention; for Qwen3-32B the corresponding response proportions were 62.9% and 47.5%. These are response proportions, not a clean accuracy estimate or proof of a particular internal ontology.

The paper's conclusion is deliberately narrower than “LLMs cannot introspect”: the reviewed paradigms do not yet establish strong metacognitive monitoring because input shortcuts and first-order anomaly detection remain viable explanations.

## 2. New mechanistic comparator: distributed detection is not automatically meta-representation

Macar et al., **“Mechanisms of Introspective Awareness,” ICML 2026**, PMLR 306, 85403–85429 ([official proceedings](https://proceedings.mlr.press/v306/macar26a.html)) report that open-weight models can detect injected steering vectors with moderate true-positive rates and 0% false positives across their tested prompt set. They find the capability emerges through post-training and is supported by distributed MLP computation across multiple directions, including gate and evidence-carrier features. Their reported interventions improve detection by 50% after refusal-direction ablation and by 75% with a trained steering vector.

This is meaningful mechanistic evidence: the behavior is not reducible to one simple linear confound in their tested setting. But “distributed internal anomaly detection” and “second-order representation of my own first-order processing” are not definitionally identical. Singh et al. explicitly cite Macar et al. as a first step while retaining the second-order criterion. The papers therefore need not be treated as direct contradictions: they test different controls and operational targets.

A separate positive result is Ackerman, **“Evidence for Limited Metacognition in LLMs,” ICLR 2026** ([official proceedings](https://proceedings.iclr.cc/paper_files/paper/2026/hash/fb1b96eda4282f137f9a9953a4db2d74-Abstract-Conference.html)). Its behavioral paradigms test whether models strategically use confidence and anticipated answers to decide how to respond, without relying on self-report. The authors report limited-resolution, context-dependent abilities that differ qualitatively from human metacognition. This supports a functional metacognitive-control capability, not by itself privileged introspection into arbitrary hidden states.

## 3. Refined evidence architecture

Keep four questions separate:

| Layer | Question | A positive result establishes |
|---|---|---|
| State sensitivity | Does behavior change when an internal activation is perturbed? | Sensitivity to a state perturbation |
| Source discrimination | Can the model distinguish activation intervention from a matched input-level intervention? | Some source-specific discrimination |
| Second-order representation | Does the system compute about its own first-order representation/process? | Evidence for meta-representation, if construct-valid controls rule out first-order alternatives |
| Control coupling | Does the signal causally alter a decision or action? | Functional use of a signal |

Faithfulness and causal grounding remain separate dimensions from the prior #2586 crosswalk. No scalar “introspection score” follows from these categories. A model may detect an anomaly without identifying its source; identify a source without representing that it is its own internal state; or use confidence to abstain without introspecting on arbitrary hidden activations.

## 4. Conditional Lean formalization added to the existing Orson sandbox PR

Existing PR [#2375](https://github.com/Satobloc/HsH/pull/2375), branch `research/orson-crtc-group-projection-20261122t2136z`, was reused; no new branch was created.

Added namespace `HsHVerification.OrsonInterventionDesignIdentifiability` to `FORMAL_VERIFICATION/HsHVerification/OrsonDependenceIdentifiability.lean`.

The finite model defines two idealized response functions:

- activation-specific detector: control=false, activation=true, input=false;
- generic anomaly detector: control=false, activation=true, input=true.

It formalizes two statements:

- `binary_design_does_not_identify_mechanism`: both hypotheses have the same control/activation readout;
- `three_way_design_separates_mechanism`: adding the input-only condition makes these two specified readouts differ.

This is a design-identifiability witness, not a model measurement, not a claim that any actual model implements either function, and not a proof of second-order representation.

**Source and execution identity:**
- Commit: `9183d6ce9c98ff7d7c42d044e218a57f8b055c61`
- Module blob: `e765e9c370779834c49c66ca42d0f9bd90ab47b9`
- Independent branch readback: exact blob match PASS.
- Lean workflow run: [#50442935900](https://github.com/Satobloc/HsH/actions/runs/50442935900).
- At this report cut, the job was `IN_PROGRESS`; checkout was still running and Lake/Lean compilation had not started. **No successful Lean compilation or `#eval` result is claimed.**
- Local `lean`, `lake`, and `elan` executables are absent. The existing PR workflow is the available execution route.
- Exact checkout commit versus PR merge-reference, module/root blob equality at the successful checkout, theorem-specific axiom output, and final `#eval` output remain to be checked after completion.

## 5. Limits and disposition

- The COLM paper's critique is a construct-validity argument supported by controls in its tested models and tasks; it does not establish that all possible LLM introspection is impossible.
- Macar et al.'s mechanistic result is limited to their tested perturbations, prompts, and open-weight models; distributed MLP detection alone does not settle the stronger second-order criterion.
- Ackerman's behavioral metacognition is not equivalent to privileged hidden-state access.
- Atkinson et al.'s controlled preference task and faithfulness/grounding distinction remain part of the earlier #2586 crosswalk; this report does not repeat or upgrade those results.
- PR #2375 remains OPEN / DRAFT / UNMERGED and has no independent formal review. The new theorem is pending execution. No P1, paper, or BEDROCK status changes.

**Next cursor:** verify run #50442935900 to completion; read the actual checked-out commit and logs; compare the new module and root aggregator against PR head; inspect theorem-specific `#print axioms` and `#eval`; then obtain independent source-to-formalization review. Do not advance P1 or infer a second-order cognitive mechanism from the finite Lean witness.
