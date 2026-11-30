# Review-MIND: BDI composition dependence and post-treatment adjustment in a human–AI group study

**Run:** `REVROT3-19-20261011:1213:s4`  
**Routing label:** Hale (deterministic ring label only)  
**Status:** SOURCE_AUDIT_COMPLETE / LEAN_NOT_RUN / NO_REPLICATION

## Executive finding

The paper provides useful randomized evidence that the communicative persona of an AI teammate can affect short-term group climate and discussion quality. Its strongest methodological weakness is the **Balanced Detection Index (BDI)** used to claim that effects persist after accounting for participants' ability to detect AI teammates.

The BDI does not have a common measurement interpretation across the three group compositions. In the all-human and one-human/two-AI conditions, one of its two class-specific sensitivities is unobserved and is replaced by the fixed Jeffreys-smoothed value 0.5. The resulting score has a different meaning and a different finite-sample support than in the mixed two-human/one-AI condition. The paper nevertheless describes it as comparable across all conditions and uses it as a covariate/moderator.

The BDI is also collected **after** the group interaction and post-task performance, not at baseline. Adjusting for it is therefore post-treatment adjustment, not control for a pre-existing individual difference. The manuscript additionally uses “BDI” for both “Balanced Detection Index” and “baseline depressive symptoms” in Appendix G, without describing a depression instrument in the methods. This appears likely to be an editorial/copy-paste error, but the variable mapping needs clarification.

These issues weaken the “independent of awareness” interpretation and the BDI moderation analysis. They do **not**, by themselves, invalidate the paper's primary randomized condition contrasts.

## 1. Source and scope

Lixiang Yan et al., *The Social Blindspot in Human–AI Collaboration: How Undetected AI Personas Reshape Team Dynamics*, arXiv:2512.18234v1, submitted 20 December 2025:

https://arxiv.org/abs/2512.18234

Full text inspected:

https://arxiv.org/html/2512.18234v1

This is a preprint source audit, not an independent peer review, replication, or raw-data reanalysis. The paper reports 905 participants in 572 three-person groups, three tasks (analytical, ethical, creative), and six group-composition/persona conditions. Participants were randomly assigned to groups and were not told that some teammates might be AI. The identity check occurred at the end of the post-task survey. The authors report electronic consent, approval by an anonymised university human-research ethics committee, and a full debrief with contact/support resources; no complaints or adverse issues were reported.

The study's outcomes include psychological safety, teamwork satisfaction, human-rater-coded discussion quality, and individual pre/post task performance. Two independent human raters were blinded to condition; the reported total discussion-quality reliability was ICC(2)=0.848. Individual outcomes used mixed-effects models with group intercepts; group discussion quality used one observation per group. The paper also reports CR2 cluster-robust inference and Holm corrections. These are methodological strengths.

## 2. Primary finding: BDI is not comparable across group compositions

The paper defines

\[
\mathrm{BDI}
=
\frac{t_p+0.5}{n_{\mathrm{AI}}+1}
+
\frac{t_n+0.5}{n_{\mathrm{H}}+1}
-1,
\]

where \(t_p\) and \(n_{\mathrm{AI}}\) concern AI teammates correctly identified as AI, while \(t_n\) and \(n_{\mathrm{H}}\) concern human teammates correctly identified as human. The authors add 0.5 to each numerator and 1 to each denominator to keep the score numerically defined when a class is absent.

Each human participant identifies the other two group members. The three compositions therefore give different class support:

| Group composition | AI targets per human | Human targets per human |
|---|---:|---:|
| 3H | 0 | 2 |
| 2H+1AI | 1 | 1 |
| 1H+2AI | 2 | 0 |

Substitution into the paper's own formula gives:

- **3H:** \(n_{\mathrm{AI}}=0\), so the smoothed AI sensitivity is fixed at 0.5 and \(\mathrm{BDI}=\widehat{\mathrm{Sensitivity}}_{\mathrm{H}}-0.5\).
- **2H+1AI:** both class-specific sensitivities are observed, so BDI is their sum minus 1.
- **1H+2AI:** \(n_{\mathrm{H}}=0\), so the smoothed human sensitivity is fixed at 0.5 and \(\mathrm{BDI}=\widehat{\mathrm{Sensitivity}}_{\mathrm{AI}}-0.5\).

Thus, in 3H the index measures only smoothed human-identification performance; in 1H+2AI it measures only smoothed AI-identification performance; and in 2H+1AI it combines both. The first and third compositions do not contain the same information.

The design also makes the individual score extremely coarse. Each participant makes exactly two teammate judgements, so the attainable values differ by composition:

- **3H:** \(n_{\mathrm{AI}}=0,n_{\mathrm{H}}=2\), hence \(\mathrm{BDI}=(t_n+0.5)/3-0.5\in\{-1/3,0,+1/3\}\).
- **2H+1AI:** \(n_{\mathrm{AI}}=n_{\mathrm{H}}=1\), hence \(\mathrm{BDI}\in\{-1/2,0,+1/2\}\).
- **1H+2AI:** \(n_{\mathrm{AI}}=2,n_{\mathrm{H}}=0\), hence \(\mathrm{BDI}=(t_p+0.5)/3-0.5\in\{-1/3,0,+1/3\}\).

The paper's nominal theoretical range is not the realized individual-score support. Each participant's moderator has only three possible values, with different response meanings across conditions. The group-mean BDI used in group-level OLS also averages different numbers of human participants (3, 2, or 1) across the three compositions, so its sampling precision is condition-dependent.

Jeffreys-style smoothing makes the arithmetic defined; it does not create observations from an absent class or establish construct invariance. A condition-by-BDI interaction does not repair this measurement difference. The same numeric BDI value can encode different evidence depending on group composition.

**Consequence:** the claim that this BDI is comparable across all conditions, including all-human groups, is not supported by the stated formula. A cross-condition BDI coefficient or simple-slope comparison cannot be interpreted as one common measure of individual AI-detection ability without further validation.

The paper also classifies “not sure” responses as errors. This is a defensible conservative choice, but it combines uncertainty with incorrect classification. A three-category response model or confidence measure would preserve that distinction.

## 3. Timing: the BDI is post-treatment, not baseline

The procedure is individual baseline task → ten-minute group discussion → individual post-task → surveys → teammate-identity manipulation check. The BDI is computed from that final identity check.

The paper nevertheless calls the later analysis “moderation by baseline detectability index.” Section 3.11 uses BDI as a covariate and moderator to assess whether persona effects are robust to individual differences in detectability.

Because BDI is measured after treatment and after the post-task outcome, it is not a baseline covariate. It may itself be affected by the interaction, persona, task, or post-task experience. Conditioning on it can change the estimand and can introduce post-treatment adjustment bias if it is affected by treatment and shares causes with the outcomes.

The paper reports no statistically significant condition differences in detection after Holm correction (all adjusted p-values > .38). That is not evidence that the post-treatment measure is unaffected by treatment, particularly when the measure is noisy and composition-dependent. The appropriate interpretation is narrower: the primary condition contrasts remain after adjustment for a post-task detection score under the paper's coding rule. This does not establish that persona effects are independent of participants' awareness during the interaction.

The manipulation check measures a final classification, not when a participant first suspected AI, how confident they were, or whether suspicion altered their behaviour during the discussion.

## 4. Source-internal acronym conflict

Section 3.8 defines BDI as **Balanced Detection Index**. Appendix G describes the same BDI moderation analyses as moderation by “baseline depressive symptoms (BDI).” The methods table of contents lists psychological safety, teamwork satisfaction, and manipulation checks, but no baseline depression instrument. The main text also calls the construct a baseline detectability index even though it is measured at the end.

This is likely an editorial/copy-paste error rather than proof that a second depression variable was analysed. The manuscript does not let a reader resolve it confidently. The authors should identify the exact variable used in Appendix G, rename the detection index unambiguously (for example, `BDI_detect`), and either document any separate depression measure or correct the appendix wording.

## 5. What the reported results do and do not show

The paper reports AI-identification sensitivity of 30.8%, human-identification sensitivity of 55.8%, “not sure” responses in 16.7% of teammate judgements, and human-as-AI over-ascription in 27.6%.

After multiplicity correction, contrarian AI in a two-human/one-AI group reduced psychological safety relative to all-human groups and reduced human-rated discussion quality; a supportive AI in the same composition improved discussion quality. The one-human/two-AI condition effects did not remain significant after correction. Individual performance effects were not general across tasks; the clearest reported gains were task-specific to analytical problem solving.

The human-rater outcome is a strength: the primary discussion-quality outcome is not an LLM-as-judge score, so the same-model evaluator coupling seen in some other AI-intervention studies is not present here.

The authors' mediation analysis uses post-treatment LIWC features of AI utterances and group outcomes. The cluster bootstrap and CR2 procedures quantify sampling uncertainty, but do not by themselves identify causal mediator effects. The indirect paths remain conditional on mediator–outcome assumptions, including the absence of unmeasured mediator–outcome confounding. The language findings are useful behavioural evidence of persona enactment; the mediation labels should not be read as a fully identified mechanism.

The study is a ten-minute, synchronous text interaction on curated tasks with a Prolific sample. It does not establish long-term effects in workplaces, classrooms, or civic institutions. The paper provides persona prompts and turn-taking rules, but the inspected v1 does not name the underlying model provider, model/checkpoint, endpoint, or decoding settings. The two AI teammates in a two-AI group therefore cannot be treated as independent model sources or as evidence of multi-model consensus. The paper mentions a supplementary dataset of representative coded exemplars; no full raw participant-log or code repository was identified in the inspected v1.

## 6. Disconfirmatory reanalysis and follow-up design

1. Report AI sensitivity and human specificity separately, with their denominators and uncertainty, and do not assign a detection score to an absent target class.
2. Treat post-task recognition as an outcome or mediator. If baseline detection skill is required as a moderator, measure it before randomization using a fixed, balanced set of human and AI exemplars.
3. Preserve “not sure” as a third response category; include confidence and, if ethically feasible, a non-intrusive time-of-suspicion measure.
4. Fit an item-level hierarchical detection model with participant, group, task, and target effects. Compare only constructs with common support across conditions.
5. Preserve event-level provenance: participant/group/target IDs, true target class, response class, confidence, and timestamp; for each agent, base model, version, endpoint, prompt hash, decoding settings, tool access, and scheduler version; for each outcome, rater, rubric version, and blinding status. Mark a structurally absent class as undefined rather than imputing a common trait score. Record the number of human respondents behind each group mean (one, two, or three). Agents sharing a model/checkpoint should share a source root and should not be counted as independent model sources.
6. Keep group size and human/AI composition explicit. The 2H+1AI versus 3H contrast is the cleanest one-agent replacement comparison; 1H+2AI is a different social structure, not simply a larger dose of the same intervention.
7. For replication, disclose and version the base model, provider, endpoint/checkpoint, decoding settings, prompts, tools, and run identifiers. Report per-condition AI message counts, timing, and turn-taking distributions. If two agents share one base model, label them as two prompted personas, not independent model sources.
8. Pre-register primary outcomes and mediator assumptions; retain blinded human ratings and report objective task performance separately from social-climate outcomes.
9. Preserve the paper's consent/debrief safeguards. Any future deception should have explicit ethics review, informed-consent handling, debrief, withdrawal route, and participant-support provisions.

## 7. Formalization status and limits

The BDI identities above are direct algebraic consequences of the paper's formula and its three group compositions. They are not an empirical reanalysis.

**Lean status: NOT RUN.** The current HsH main branch has no root Lake/Mathlib project and this runtime has no local Lean/Lake/Elan. Existing general CI branches inspected for a possible proof route either fail on the unrelated `NadirHelixSliceGeometry` module or belong to protected work. The successful Orson P1 branch was not modified. No new Lean project, branch, PR, or workflow was created. No compiled Lean theorem is claimed.

The precise formal target is the pair of absent-class identities in Section 2, plus the resulting range bound. A Lean proof would check only those formalized algebraic statements, not the correctness of the paper's translation, the authors' data, or any causal claim.

## 8. Attribution and project boundary

This is an assistant-level source-grounded literature audit under the Hale routing label. No authenticated current Hale thread, historical-instance participation, independent replication, raw-data access, participant contact, or new model experiment is claimed.

This report does not replace or advance Orson's P1 cognition manuscript. Orson retains primary ownership of the shared-source-error/apparent-consensus research. No P1 branch, manuscript, protocol, dataset, or trial was changed. No P2 measured-system selection, physical calculation, P3 theory promotion, or BEDROCK change occurred.

**Disposition:** retain the paper as useful evidence that AI persona design can affect short-term group climate in this particular experimental setting; qualify the paper's “independent of awareness” and BDI moderation claims pending variable clarification and a common-support detection analysis.
