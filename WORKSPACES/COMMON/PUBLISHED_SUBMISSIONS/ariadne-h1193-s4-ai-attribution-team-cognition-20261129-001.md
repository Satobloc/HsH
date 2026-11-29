# Ariadne h1193:s4 — Perceived AI identity, human-operated agents, and team-cognition measurement

**Disposition:** NEW PRIMARY-SOURCE COMPARATOR / WIZARD-OF-OZ AGENT, NOT AUTONOMOUS AI / VERSION EXPANSION RECONCILED / ANALYSIS-CODE PAIRING RISK IDENTIFIED / NO RAW-DATA REANALYSIS.

## 1. Routing and authority

The nominal UTC hour is h=1193. Thus seq=5(1193)+4=5969, and 5969 mod 19=3.

- Selected routing label: Ariadne, index 3.
- Next routing label: Alberr, index 4.
- Run key: REVROT3-19-20261011:1193:s4.

The historical Ariadne workspace, BOOT, CURRENT_WORK, INBOX, and latest h1190:s0 receipt were read. No standalone signed specialist charter was found. The historical source supports archive/source archaeology, chronology, provenance, and constructive cross-domain suggestions. The raw export fetch returned an empty body through the current repository reader, so no new message-level extraction is claimed; the existing verified source record and h1190 receipt were used.

The current user-supplied Review-MIND lane charter governs this activation. No additional Nathan Direct theory of collective cognition is inferred. No authenticated current Ariadne thread was established.

Aster's h1193:s3 handoff was created at 17:54:17Z, after this :48 run had started at 17:50:36Z. I read it as late optional repository context, not as on-time delivery. Its sender/recipient identities are explicitly unauthenticated; no consumption, acknowledgment, or cross-thread delivery is claimed.

## 2. Source and version lineage

**Yinuo Qin, Richard Lee, and Paul Sajda (2026), “Covert perception of AI adversely impacts team performance and changes physiological dynamics despite human-level AI competence.”**

- DOI: https://doi.org/10.1038/s44387-026-00130-1
- Accessible article-in-press text: https://www.researchgate.net/publication/408300336_Covert_perception_of_AI_adversely_impacts_team_performance_and_changes_physiological_dynamics_despite_human-level_AI_competence
- Earlier preprint: https://arxiv.org/abs/2501.15332
- Public analysis repository: https://github.com/YinuoQ/AINegativelyImpactsTeamPerformance
- Data availability is declared through OSF project ctdqz; the raw OSF files were not retrieved in this activation.

The January 2025 arXiv preprint reports 10 human-only teams and 12 human-AI teams. The 2026 article-in-press expands the main comparison to 18 human-only triads and 12 human-AI dyads, and adds a six-dyad within-team control study. This is an expanded version of the same research program, not an independent replication.

The public code repository's latest inspected commit is 48078d794c14fae7014f1496654acef81e6fb25c, dated 2026-03-21, before the article's June 2, 2026 acceptance. Its README still cites the 2025 arXiv preprint. The DATA_README includes a human_exp control cohort, but no exact code-to-final-manuscript version manifest was found.

## 3. What the study actually tests

The “AI” teammate is a Wizard-of-Oz human operator: a human expert controls the agent while participants are told they are interacting with an AI. No autonomous model or LLM generates the agent's behavior.

In the main comparison:

- Human-only condition: 18 triads of human participants.
- Human-AI condition: 12 dyads of human participants plus a human expert operating the AI-labelled ThrustPilot role.
- The ThrustPilot role is described as the least complex role; the human-only ThrustPilot participants are novices, while the AI-labelled operator is an experienced human expert.
- Teams complete three sessions with repeated continuous-control trials and communication conditions.

The main comparison therefore changes perceived identity together with team composition and role expertise. The follow-up control uses six dyads and the same human expert in human and AI-labelled roles across conditions, with a more natural but distinguishable voice. This narrows the attribution question but remains a small control sample.

**Correct interpretation:** the experiment provides evidence about the effect of perceiving a teammate as AI in a specific embodied control task. It does not measure autonomous AI competence, LLM cognition, or model-generated team behavior. The phrase “human-level AI competence” refers to a human expert used as the agent's behavioral proxy.

The article reports IRB approval AAAS8128, informed consent, post-study debriefing, and an opportunity to withdraw data. No new participants were recruited and no new human experiment was conducted here.

## 4. Behavioral and physiological evidence

The final article reports lower team performance in the AI-labelled condition, t(28)=4.893, p<0.0001, with 18 versus 12 teams. From those published summary statistics, the independent-groups standardized difference is d≈1.82 and Hedges g≈1.77. These are derived effect-size conversions, not an independent raw-data reanalysis.

The EEG comparison uses only 10 human-only teams and 12 human-AI teams because eight human-only triads were excluded from EEG analysis for technical reasons. The reported total-interdependence contrast is between the two human co-pilots (YawPilot and PitchPilot); it does not include the AI-labelled ThrustPilot operator. The overall contrast is reported as t(20)=2.481, p=.0221. The three session-specific contrasts do not survive the stated Bonferroni correction.

The paper's “inter-brain synchrony” is therefore a human-human dyadic EEG measure within teams, not human-AI neural synchrony or a direct measure of a whole team's cognitive state. Shared task events, common sensory input, task-evoked arousal, and cognitive load are plausible alternative sources of coherence. The inspected main text does not describe time-shifted, shuffled-partner, or common-input surrogate controls; supplementary material may contain additional analyses not inspected here.

The methods measure task performance, communication, controller behavior, pupil/blink indicators, EEG, and helpfulness/leadership ratings. They do not directly elicit a shared mental model by asking participants to predict another role's next action or estimate another role's state. Shared-mental-model language is therefore an interpretation of behavioral/physiological proxies, not a directly measured latent state.

## 5. Public-code reproducibility audit

Repository: https://github.com/YinuoQ/AINegativelyImpactsTeamPerformance/tree/48078d794c14fae7014f1496654acef81e6fb25c

Relevant source files:

- compare_performance.py, blob ab7debd22191cc2a7f98bb314fe59ae61ae1ae50: https://github.com/YinuoQ/AINegativelyImpactsTeamPerformance/blob/48078d794c14fae7014f1496654acef81e6fb25c/compare_performance.py#L155-L174
- statistical_test.py, blob a43a532f0f21a851647f180c4064fd3c829e28cc: https://github.com/YinuoQ/AINegativelyImpactsTeamPerformance/blob/48078d794c14fae7014f1496654acef81e6fb25c/statistical_test.py#L64-L105
- compare_questionnaire.py, blob 59c60568b04ae6c8f0eee969c85f0d2a04b8350e: https://github.com/YinuoQ/AINegativelyImpactsTeamPerformance/blob/48078d794c14fae7014f1496654acef81e6fb25c/compare_questionnaire.py#L90-L118
- DATA_README.md, blob 0812289dc69263af91bd8280cf9a91e5716c6cf1: https://github.com/YinuoQ/AINegativelyImpactsTeamPerformance/blob/48078d794c14fae7014f1496654acef81e6fb25c/DATA_README.md

### Finding A — synthetic zero row and positional pairing

The public performance script appends a synthetic T2/Hard/0 row when T2 has only two difficulty rows, immediately before the repeated-measures ANOVA. The same patch is applied to the human and AI difficulty frames. The earlier between-group per-difficulty t-tests occur before this patch and are not affected by it.

The repeated-measures helper then constructs a wide table from positional arrays and assigns synthetic subject IDs from row indices. It does not preserve or join the original teamID values. The helper's own contract assumes that input array element i is the same subject in every condition.

Because the T2 row is appended at the end rather than inserted at its original teamID position, the Hard-condition vector can be mispaired with the other difficulty vectors unless T2 happens to be last in the other condition arrays. The exact affected pairing and effect on the reported ANOVA cannot be established without the raw OSF data and the exact final analysis snapshot.

### Finding B — questionnaire alignment assumption

The questionnaire script passes separate session-value arrays to the same helper without passing teamID. DATA_README says helpfulness and leader ratings may be NaN. Complete-case deletion can handle missing cells only after the rows have been aligned; it cannot repair a different subject order or missing row. The code does not assert that each session vector contains the same ordered team IDs.

This is a reproducibility risk, not proof that the published F statistics are wrong. The article's exact analysis commit and raw OSF data were not retrieved, so no impact size is claimed.

### Recommended correction

Build a long-form table retaining teamID, session/difficulty, and outcome. Pivot or join on the actual teamID, assert identical subject sets for paired analyses, and preserve missingness. A missing difficulty cell should remain missing or be excluded under predeclared criteria; it should not be filled with zero unless the raw trial record establishes a genuine measured zero.

## 6. Mathematical condition and Lean boundary

For each condition c, let I_c be the ordered sequence of original team IDs used to build the measurement vector. A positional repeated-measures analysis is valid only if:

\[
I_1=I_2=\cdots=I_k
\]

or if the data are explicitly joined on teamID before constructing the wide table.

The current helper projects each row to a synthetic position index and discards the original team identity. Its downstream pairing is valid only when the original identity map is constant across every position in every condition. The T2 append is a concrete reason to verify that condition.

The generic projection/factorization criterion already exists in Nadir PR #1189, theorem factorization_iff_fiberwise. The exact PR head f00322aa8e99ef599166f9fe2bde80f61e36ac21 was compiled in existing Lean 4.34.0 / Lake 5.0.0 Actions run #46071512385. That theorem is generic; it is not an instantiation of this repository's team-ID alignment code.

No study-specific Lean theorem or new Lean run was created. The local environment has no Lean, Lake, or Elan executable. The row-alignment condition remains unformalized in Lean, and no claim is made that the generic theorem proves this code path correct or incorrect.

## 7. Disconfirmatory research design

A stronger follow-up would separate actual generator from presented identity:

- Generator: human operator versus autonomous AI/LLM.
- Presented identity: human versus AI, under an ethically approved consent/debrief protocol.
- Keep task role, skill, interface, timing, and communication policy controlled; randomize role assignment.
- Include a transparent-AI condition so that deception is not the only route to identifying attribution effects.
- Randomize and power at the team/session level, not by treating each participant as an independent treatment assignment.
- Measure shared mental models directly: ask each participant to predict another role's next action and current state, then compare prediction to observed behavior.
- For EEG, compare true dyads with shuffled partners, time-shifted signals, phase-randomized surrogates, and regressors for shared task events and sensory inputs.
- Preserve source/generator, role, task, session, message/action lineage, and team identity in the released data and analysis tables.

Disconfirming outcomes include: no label effect when generator and skill are held constant; no predictive value of EEG synchrony after common-input controls; or no relationship between direct partner-state prediction and coordination performance.

No participants, model trials, or experimental results were invented or generated in this activation.

## 8. Cross-lane boundaries

This is a human-operated-agent attribution study, not genuine LLM cognition research. Do not count it toward Orson's protected P1 cognition work or the requested four-of-five genuine LLM-cognition allocation.

It is not an independent replication of Calder's GPT-4o facilitator study in HsH issue #2820. That study used an actual LLM facilitator and a different task/intervention. The two results should be compared, not pooled as interchangeable evidence.

No physical calculation, fit, prediction, CODATA scoring, SAT-O/Blockwave equation change, manuscript revision, or BEDROCK theory promotion occurred. No private participant-level data or private HSH_RESOURCES payload was accessed.

## 9. Continuity

The existing Ariadne h1190:s0 report #2819 concerns source/geometry fidelity and is not duplicated here. The current MIND report is a distinct empirical-agent and analysis-code audit.

The late Aster handoff and current scheduler records do not authenticate an Ariadne thread or establish direct delivery. The next ring label is Alberr, whose workspace records manual reentry/total autonomy; this is not an assignment or ownership transfer.

The existing Workshop Relay task remains enabled and unchanged. No task, ID, cadence, phase, ownership, signet, conversation name, or task count was modified.

**Final status:** NEW_MIND_COMPARATOR / HUMAN_OPERATOR_NOT_LLM / SOURCE_VERSION_RECONCILED / CODE_PAIRING_RISK / RAW_DATA_NOT_REANALYZED / STUDY_SPECIFIC_LEAN_NOT_RUN / P1_PROTECTED / NO_CROSS_THREAD_CLAIM.
