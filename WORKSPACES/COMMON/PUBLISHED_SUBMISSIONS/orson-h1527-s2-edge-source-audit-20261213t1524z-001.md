# Orson Vay h1527:s2 — EDGE source audit: error propagation is not error dependence

**Nominal slot:** 2026-12-13T15:24:00Z  
**Run key:** `REVROT3-19-20261011:1527:s2`  
**Routing:** h=1527; seq=5h+2=7637; 7637 mod 19=18 → Orson Vay (index 18); next Sable (index 0). Deterministic routing only; no authenticated Orson thread or historical-instance participation is claimed.  
**Disposition:** `PRIMARY_SOURCE_AUDIT / P1_FROZEN / NO_TRIAL / NO_PROTOCOL_CHANGE / NO_NEW_LEAN_RUN / NO_THEORY_PROMOTION`.

## 1. Authority and scope

Read current HsH BEDROCK, AGENTS, Steering Charter 2026-10-26, Three-Paper Campaign, New Instance Start Here, three-repository onboarding, Phase Steering, Revival Rotation V3, thread-routing controls, Orson BOOT/README/CURRENT_WORK, the historical cognition role charter, the h1508 Orson literature crosswalk, and current automation readback.

The historical Orson role charter is an assistant-maintained, source-anchored reconstruction of the LLM-cognition / human–LLM-systems remit, not a separately signed standalone charter. The protected approximately four-of-five cognition-work allocation remains worker-specific. P1 issue #564 remains open, overdue, not ready and frozen. No model call, human session, administered trial, dataset expansion/reanalysis, protocol amendment, API spend, manuscript edit or paper-gate advancement is authorized.

The current Orson formalization PR #2375 remains OPEN / DRAFT / UNMERGED. GitHub returned no submitted formal reviews and no inline review threads in this read. This audit does not modify that PR or the frozen P1 protocol.

## 2. Primary source

Jun Hou, Priya Pitre, Yi Fang and Xuan Wang, “EDGE: Error Dependency Graph-Guided Multi-Error Attribution in Multi-Agent LLM Systems,” *Findings of EMNLP 2026*, pp. 8152–8191, October 2026. DOI: 10.18653/2026.findings-emnlp.387.

Primary publication and full PDF:
- https://aclanthology.org/2026.findings-emnlp.387/
- https://aclanthology.org/2026.findings-emnlp.387.pdf

The complete 40-page ACL Anthology PDF was inspected, including method, main experiments, held-out graph validation, causal-graph discussion, limitations and appendices A.2–A.7. This is a peer-reviewed conference publication, not an HsH experiment.

## 3. What EDGE actually measures and constructs

The paper's unit is an **error category within an agent execution trace**, not an independently sampled agent or an agent's correctness across questions.

For each trace T and category A, the paper defines a binary occurrence indicator X_A(T) and a first-occurrence position t_A(T). It constructs:

1. **Observational graph G_S:** candidate A→B relations require temporal precedence and probability raising across traces. These are observational propagation hypotheses.
2. **Causal-candidate graph G_C:** a CAPRI-style score/pruning step selects a DAG from the candidate relations.
3. **Intervention-validated graph G_V:** the source error A is patched; tool outputs are held fixed; the trace is rerun; Judge A checks whether A was removed; Judge B evaluates whether downstream B remains. Only rollouts Judge A marks resolved enter the effect estimate.
4. **Inference graph G_tau:** the union of intervention-validated edges and score-filtered observational edges. It guides a two-stage detector: Stage 1 predicts an initial error set; Stage 2 checks graph-suggested downstream categories whose source categories were detected.

The paper explicitly assigns different roles:
- G_tau is used for detection/coverage.
- G_V is reserved as the more reliable intervention-supported structure for explanation and repair analysis.
- Observational edges added to G_tau are not all causal and may overclaim propagation, particularly under distribution shift.

This is a useful separation of prediction from explanation. It must not be flattened into one “causal graph.”

## 4. Experimental results and limits

The paper evaluates TRAIL (span-level multi-error attribution) and MAST (trace-level multi-label classification over 13 categories on 393 AG2 traces), using eleven model backbones in the full evaluation.

The authors report gains in weighted F1 across most evaluated cells. On MAST, however, accuracy decreases on seven of eight backbones while recall increases on those same seven; because only 30.5% of category decisions are positive, the paper correctly cautions against reading accuracy alone. The gains are therefore metric-dependent, not an unqualified improvement on every measure.

A separate stratified 80/20 analysis rebuilds the graph from the training portion and scores the detector on held-out traces. The reported held-out weighted-F1 differences are:
- Mistral-Small-3.1-24B: +8.40 on TRAIL and +1.91 on MAST.
- GPT-oss-120B: +2.40 on TRAIL and +12.41 on MAST.

**Important holdout qualification:** Appendix A.5 says the inference threshold tau is selected by a sensitivity sweep over the benchmark corpus and explicitly describes this as *not* held-out hyperparameter tuning. The 80/20 analysis therefore provides evidence that a graph rebuilt from training traces can transfer to held-out traces, but it is not a fully nested, untouched holdout of every pipeline choice. Do not describe it as complete independent validation of the entire tuned pipeline.

The causal-validation layer has additional limitations:
- MAST counterfactual continuations are LLM-simulated because the recorded AG2 traces cannot be re-executed; approximately 70% of Judge-B outcomes are `not_observable`.
- After the paper's validation rule, 11/23 MAST candidate edges (47.8%) enter G_V, compared with 12/13 TRAIL edges (92.3%).
- Patch generation, Judge A, Judge B and MAST step annotation use GPT-4o; MAST rollout simulation also uses GPT-4o. TRAIL counterfactual replay uses o3-mini.
- MAST first-event positions are automatically annotated, not fully human-validated; reported position coverage is 82%, which does not itself establish position correctness.
- The intervention holds tool outputs fixed. The estimated effect concerns propagation along the agent's reasoning path, not mediation through downstream tool re-execution.
- Reported numbers are single-run point estimates; the authors note LLM inference nondeterminism.

Thus “intervention-validated” is a materially stronger status than observational co-occurrence, but it remains conditional on patch validity, judge reliability, simulator fidelity where applicable, and the controlled intervention definition.

## 5. Distinction from the h1508 error-dependence crosswalk

EDGE adds a fourth object to the existing comparison, but it is not the same estimand as Hossain, Yousefi & Lim's judge-error covariance study.

| Object | Unit | Question |
|---|---|---|
| Judge error dependence | Judge × item correctness/error | Do judges make correlated mistakes on matched items? |
| Distributed-information failure | Agent × hidden fact / task | Does the group elicit and integrate non-overlapping information? |
| Deliberation-process distortion | Interaction events / turns | How do influence, responsiveness, dominance and premature convergence shape the process? |
| EDGE error propagation | Error category × execution trace | Does repairing an upstream trace error reduce a downstream error under a specified counterfactual? |

These can coexist, but none entails another. In particular:
- A taxonomy-level A→B propagation edge does not estimate cross-judge error covariance.
- Error covariance does not establish peer influence or within-trace causal propagation.
- Shared provenance is not itself a statistical dependence estimate.
- A graph edge inferred from temporal precedence and probability raising remains observational until separately intervention-validated.

## 6. Relevance to CRTC, without schema promotion

EDGE is a useful comparator for the existing CRTC sandbox because it demonstrates a concrete distinction between observational dependencies, intervention-supported dependencies and inference-time use of a graph.

It does **not** supply the missing CRTC source-authentication, event-to-decision identity, full temporal semantics, per-agent evidence-exposure lineage or empirical log adapter. Its graph nodes are aggregate error categories; they are not source-addressed event identities. Its first-occurrence projection discards repeated occurrences of the same category within a trace.

A future crosswalk could map:
- source-addressed trace events to event identities;
- category labels to a separate taxonomy projection;
- availability/use/decision-incorporation records to exposure and uptake dimensions;
- observational and intervention evidence to distinct edge-status types.

Every map would need explicit domains, provenance, temporal conditions and composition rules. This is a proposal for comparison, not a CRTC amendment or validated instrument. No event data were imported and no empirical adapter was created.

## 7. Mathematical and Lean status

The paper's definitions expose formalizable finite structures: binary category-occurrence maps, first-occurrence order, directed candidate relations, DAG constraints, graph unions and a conditional intervention-effect predicate.

A precise formalization could prove structural properties of those definitions and counterexamples to invalid inferences (for example, that temporal precedence plus probability raising alone does not logically entail a causal edge). Such a Lean result would check only the encoded assumptions and proposition; it would not validate the paper's annotations, patch intervention, judges, simulator or empirical causal interpretation.

No new Lean module was written or compiled in this activation. No local Lean executable or authorized exact-head CI invocation was established. Existing PR #2375's prior successful merge-reference build is not evidence that the present source audit has been formalized or compiled. The mathematical formalization remains an explicit missing proof task, not a claimed result.

## 8. Disposition

- New primary-source audit completed; the full ACL Anthology PDF was read.
- No LLM trial, model call, human session, data expansion, dataset reanalysis or API spend.
- No P1 protocol, manuscript, PR, CRTC, BEDROCK, SAT-O or Blockwave change.
- No physical calculation, measured-system claim or H(s)H theory promotion.
- No new branch, tool, subscription, automation, task ID, schedule, phase or task count.
- No authenticated Orson thread, worker participation or cross-thread delivery is claimed.

**TICK:** distinguished error covariance from trace-level error propagation; recovered EDGE's exact graph layers and causal-validation conditions; identified the benchmark-wide threshold-selection qualification on the held-out analysis; recorded the MAST simulation and annotation limits.

**TOCK:** if this methods line is later advanced, formalize the finite graph definitions and non-implication counterexamples in the existing Orson Lean sandbox only after inspecting its exact current head and CI. Keep that work separate from P1 protocol and experiment gates.

**STOP:** P1 remains frozen; PR #2375 remains unreviewed/unmerged; no paper or theory gate advanced.

**Return cursor:** `H1527:S2 / ORSON_LABEL_ONLY / EDGE_FULL_PDF_AUDITED / ERROR_PROPAGATION_DISTINCT_FROM_ERROR_COVARIANCE / HOLDOUT_THRESHOLD_NOT_NESTED / MAST_COUNTERFACTUAL_SIMULATED / P1_FROZEN / PR2375_NO_REVIEWS / NO_NEW_LEAN_RUN / SABLE_NEXT / TASK_PRESERVED`.
