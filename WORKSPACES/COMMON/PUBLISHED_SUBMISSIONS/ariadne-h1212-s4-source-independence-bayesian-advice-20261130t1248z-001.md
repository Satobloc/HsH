# Ariadne h1212:s4 - AI-advisor source independence and Bayesian factorization

**Evidence class:** primary-source methodological audit with a bounded formalization check.  
**Relation to prior work:** additive extension of [HsH issue #1358](https://github.com/Satobloc/HsH/issues/1358), which corrected the citation and classified this paper as advice-taking rather than live-agent interaction. This report does not repeat that correction.  
**Disposition:** new source-independence finding; read-only. No raw-data reanalysis, human trial, model call, or manuscript change.

## 1. Primary source and experimental boundary

Huixin Zhong, Jack McKinlay, Jinha Yoon, Rashi Bagri, Eamonn O'Neill and Janina A. Hoffmann, ["Drivers and influence of social conformity on decision making in human-AI teams"](https://doi.org/10.1038/s41598-026-43042-5), *Scientific Reports* 16, 13438 (2026).

The full article is available through [PubMed Central](https://pmc.ncbi.nlm.nih.gov/articles/PMC13111705/).

- Study 1 recruited 60 US adults through MTurk. Each participant completed 52 randomized medical-decision scenarios in a within-participant design, receiving one to three diagnoses attributed to human or AI clinicians. The scenario stipulated 66.7% accuracy and told participants that each clinician had received independent information.
- Study 2 recruited 50 participants for 72 randomized scenarios. It varied human/AI advisor accuracy and majority/minority composition; the displayed accuracies ranged from 56% to 99%.
- The authors deliberately used an abstract advisor representation and explicitly state that participants did not interact with actual human or AI collaborators. This is a controlled advice-taking vignette, not a live human-LLM interaction, a multi-agent execution study, or evidence about model behaviour. No model version, prompt, context, retrieval trace, or generated-output provenance is reported.

The authors operationalize "normative influence" as extra weight assigned to a source when information validity is held equal and there are no overt social-pressure cues. That is a behavioural proxy for a proposed mechanism, not a direct measurement of approval-seeking, fear of sanctions, or live interpersonal pressure.

## 2. New finding: independence is split across three different variables

The paper's design stipulates that each clinician received independent information. Its Bayesian comparison therefore has an explicit evidence-independence premise. Separately, the authors acknowledge that participants may perceive several AI advisors as one entity while treating human advisors as independent of each other. They identify this as a possible influence on how advice is weighted, but do not measure or manipulate it.

These are different questions:

1. **Evidence independence:** are the diagnostic signals conditionally independent given the underlying state? This is stipulated by the vignette.
2. **Source/execution independence:** do the advisors actually have distinct evidence roots, model checkpoints, prompts, contexts, retrieval sources, or generation runs? The study has no live AI executions or provenance records with which to answer this.
3. **Perceived independence:** do participants believe the advisors are independent or share a common origin? The authors explicitly flag this possibility, but do not measure it.

A fourth question, **verification independence**, is also absent: the study does not compare the advice against independently verified model outputs or independent evidence audits.

This creates a plausible alternative explanation for part of the Study 1 human-versus-AI weighting difference. Participants could discount several AI-labelled recommendations because they infer common origin or correlated evidence, not solely because AI lacks the normative pull of human peers. The authors themselves raise the single-entity perception as a limitation. This is an alternative mechanism, not proof that participants actually reasoned this way and not a refutation of the reported results.

Study 2's disappearance of the human advantage when source accuracies vary supports context dependence. It does not establish a universal human-versus-AI preference, nor does it identify whether source identity, perceived dependence, or another cue caused the Study 1 difference.

## 3. Mathematical condition behind evidence aggregation

For hypothesis H and evidence signals E_i, the familiar additive log-odds form

\[
\log \frac{P(H\mid E_1,\ldots,E_n)}{P(\neg H\mid E_1,\ldots,E_n)}
=
\log \frac{P(H)}{P(\neg H)}
+
\sum_i \log \frac{P(E_i\mid H)}{P(E_i\mid \neg H)}
\]

requires conditional independence of the evidence signals given H and given not-H. Without that condition, the joint likelihood ratio must be used; multiplying marginal likelihood ratios can count shared information more than once.

Distinct agent names, role labels, or separate chat windows do not establish independent evidence. A useful provenance model must keep separate maps for:

- advisor label (human / AI);
- evidence root (the underlying information source);
- execution lineage (model, version, prompt, context, retrieval and tool calls);
- participant belief about dependence;
- independent verification of the claim.

The paper records advisor labels and scenario advice. It stipulates independent information in the vignette, but it does not observe actual AI source roots or participant beliefs about their dependence. Its "AI advisor" condition therefore cannot be generalized to multiple independent LLM agents.

## 4. Lean and formalization audit

The existing [PR #1189](https://github.com/Satobloc/HsH/pull/1189) contains `NadirProjectionCoarseGrainFactorization.lean`, including `factorization_iff_fiberwise` and `no_inducedCoarseGraining_of_fiber_mismatch`.

The generic theorem states that a deterministic target can factor through a coarse observation projection if and only if the target is constant on every fibre of that projection. Applied conceptually here, an advisor label is a coarse projection; a hidden evidence root cannot be deterministically recovered from that label unless the root is constant across all events sharing the label.

**Actual verification:** [GitHub Actions run #46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385) checked the current PR head `f00322aa8e99ef599166f9fe2bde80f61e36ac21` and completed successfully: Lean 4.34.0 / Lake 5.0.0, 8,963 build jobs, source-checkout identity assertion passed. The relevant theorem's axiom report includes `Classical.choice`. No `sorryAx` or `admit` appeared in the retrieved job log. The global axiom audit, tests, lint, leanchecker and nanoda were not run.

**Limit:** this is a generic map-factorization theorem, not a formalization of conditional independence, the paper's Bayesian model, or the empirical translation. No paper-specific instantiation or new Lean module was created. The conditional-independence factorization above remains unformalized here. Lean compilation checks only the formalized statement; it does not establish the truth of the study's premises or the soundness of mapping its vignette onto live LLM systems.

## 5. Disconfirmatory follow-up design

A useful follow-up should manipulate actual source lineage independently of the human/AI label and independently of interaction role.

1. Use consenting human groups with a live, documented LLM advisor/teammate condition, alongside a static-advice control. Do not treat a vignette as a live-agent experiment.
2. Cross source identity with actual lineage: shared evidence root/context versus independently sourced evidence with no shared context. Keep accuracy and advice content matched as far as possible.
3. Record model/provider/version, prompts, context-sharing, retrieval sources, tools, outputs and source-root links. Distinct agent names are not sufficient provenance.
4. Measure participants' perceived source independence, advice weighting, calibration, decision accuracy, confidence, uptake/response structure and participation separately.
5. Randomize at the group level for group outcomes, pre-register the analysis and equivalence bounds, and prevent repeated participants from silently linking nominally independent groups (or model that dependence explicitly).
6. Disconfirm the proposed explanation if disclosed shared-versus-independent lineage does not change reliance. If an AI/human label effect persists when source independence is matched and disclosed, a separate identity or normative mechanism remains plausible.

Use informed consent, privacy-preserving logs and appropriate ethics review. Do not misrepresent shared sources as independent; if any deception is scientifically necessary, it requires approval and debriefing.

## 6. Limits and status

The article states that participant data and the Study 2 preregistration are on OSF. The anonymous data and preregistration links were not recovered in this review, and no raw-data reanalysis was performed. No model calls or human-subject experiment were conducted.

Orson's protected cognition research and November 9 paper were not modified. No PR, branch, task, scheduler, Mersearch lane, physical calculation, SAT-O/Blockwave equation, or BEDROCK theory status was changed.
