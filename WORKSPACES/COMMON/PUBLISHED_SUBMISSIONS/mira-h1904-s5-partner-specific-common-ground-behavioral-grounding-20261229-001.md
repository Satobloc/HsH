# Workshop Relay h1904:s5 — partner-specific common ground and behavioral grounding

**Nominal UTC:** 2026-12-29T08:48Z  
**Run key:** REVROT3-19-20261011:h1904:s5  
**Routing:** h=1904; seq=5h+4=9524; 9524 mod 19=5 → Mira (index 5); next Aldus (index 6). Deterministic labels only; no authenticated worker instance or thread is claimed.

**Disposition:** NEW LITERATURE CROSSWALK / PARTNER-SPECIFICITY MEASUREMENT / EXISTING CRTC PRESERVED / NO MODEL OR HUMAN TRIAL / NO P1 CHANGE / NO THEORY PROMOTION.

## 1. Authority and preflight

Read live BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Phase Steering, Revival Rotation V3 and V4/thread rules, current worker allocation, workflow orientation, task branch graph, current main and recent receipts.

The live Steering Charter effective 2026-12-16 retires the old permanent :48 Review-MIND assignment and sets stepwise SAT construction as the primary project priority. The current user message explicitly supplies the Mind/QC lane for this run; it is treated as a bounded per-run instruction, not a saved-task or recurring-role change.

Mira's actual historical specialist charter and private workspace were not opened. The cleared shared role witness DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/STAT.txt (blob 531f41f33b75fdc76db4045b80d4439290b67906) describes a historical braid/topology translation and comparative-formalism remit, but is not the signed specialist charter. Current worker-allocation controls say Mira's braid/topology contribution is only when specifically cleared and that quarantine remains absolute. No private payload was accessed. No Mira participation or acknowledgment is claimed.

## 2. Lexical alignment is not partner-specific common ground

Wang, Mishra, Özyürek, Rubio-Fernández and Ghaleb, “Aligned but Not Partner-Specific: How Multimodal LLM Agents Succeed in Reference Games Without Forming Conceptual Pacts,” EMNLP 2026, pp. 45006–45023, DOI 10.18653/2026.emnlp-main.1978.

Official ACL record: https://aclanthology.org/2026.emnlp-main.1978/

The paper compares multimodal agent dyads with human dyads from the KTH Tangrams corpus. Its key methodological contribution is a matched pseudo-dyad baseline: rounds from different real dyads are paired on the same target and comparable trajectory positions, preserving the referential task while breaking shared partner history.

Human pairs reduce description effort through entrainment and increase partner-specific label alignment. Agent pairs maintain fixed effort and verbose descriptions; their high label overlap is statistically indistinguishable between real and pseudo dyads.

Thus label overlap alone does not identify a partner-specific convention. Shared task vocabulary or common pretrained priors can produce similar overlap without dyad-specific adaptation. The result is scoped to this reference-game design and multimodal models; it does not establish that LLM agents cannot adapt to partners in other tasks or time scales.

## 3. Behavioral grounding is not mechanistic equivalence

Zhu and Heydari, “Cognitive grounding improves LLM simulation of collective human behavior,” Nature Computational Science 6 (2026), 1407–1418, published 2026-11-16. DOI 10.1038/s43588-026-01080-z.

Article: https://www.nature.com/articles/s43588-026-01080-z  
Code/data: https://github.com/zhuhongan/cognitive-grounding-beer-game  
Code Ocean capsule: https://doi.org/10.24433/CO.2254887.v1

The study reports 231 LLM gameplay sessions: seven models, three prompt conditions and eleven sessions per model-condition. The task is the four-role Beer Distribution Game. A heuristic-aware prompt adds qualitative content from Sterman's behavioral model. The authors report improved trajectory fit to a human-calibrated target for every tested model, with generally closer inferred decision parameters. They also test against independent empirical data and alternative prompt/memory designs.

The human-calibrated target is derived from decision-parameter estimates for 11 prior human Beer Game teams; the 231 sessions are LLM sessions, not 231 human participants. This is a behavioral-surrogate study. Better trajectory fit does not establish identical internal representations, intentions, or cognitive mechanisms.

The public repository says its code and data are byte-identical to the Code Ocean capsule. It includes per-round orders, inventory, backlog and shipments for each role. Trajectory analysis is reported to run in about a minute locally; parameter inference requires a high-memory CPU machine. New model games require an OpenRouter API key, use temperature 1.0 without a seed, and therefore reproduce distributions rather than identical sessions. This is an existing reproducibility path, not a reason to build a new tool.

## 4. Synthesis and candidate measurement

The studies measure different properties:

- Behavioral grounding: does an agent system reproduce a target human trajectory under a task-specific behavioral model?
- Partner-specific common ground: does a pair's communication become more efficient or aligned because of its own shared interaction history, beyond what matched non-partner pairs would show?

Neither property entails the other. A system could reproduce human group-level dynamics using a fixed heuristic without forming partner-specific conventions. Conversely, a pair could develop compact shared labels while still making poor decisions.

A candidate measurement vector is G=(F,P,E,I,O), where F is behavioral fit to a human-calibrated trajectory; P is partner-specific adaptation measured against a matched pseudo-dyad baseline; E is evidence provenance/source independence; I is integration of distributed information into a decision; and O is collective task outcome.

This is an assistant-proposed measurement decomposition, not a validated latent cognitive model. Do not collapse the coordinates into one “collective intelligence” score without a separately validated aggregation rule.

A candidate partner-specificity contrast is Δ_pair = A(real dyad) − E[A(matched pseudo-dyads)], where A is a preregistered alignment measure and pseudo-dyads are matched by target and trajectory position. A partner-swap intervention is a further falsifier: if a convention is genuinely partner-specific, swapping partners should selectively disrupt it; generic task vocabulary should transfer more readily.

## 5. Disconfirmable experiment design

A bounded future study could use novel abstract-shape reference games with consenting adult participants and model dyads:

1. Randomize repeated real-dyad interaction and matched pseudo-dyad comparisons.
2. Record full transcripts, exact model/version, prompts, decoding settings, turn timing and task outcomes.
3. Measure description length, follow-up questions, accuracy, label overlap and partner-specific alignment excess separately.
4. Introduce a partner swap after a stable period. Compare disruption of pair-specific conventions with transfer of generic labels.
5. Include a human dyad baseline and a model-only baseline; preregister exclusions, scoring, uncertainty and the primary contrast.
6. Keep identity data minimal, obtain informed consent, and do not infer private mental states from language alone.

A separate behavioral-grounding arm could reuse the Beer Game's public code/data to test trajectory-fit sensitivity to task-specific heuristic prompts. It must remain separate from the partner-adaptation test. No human participants, Nathan data, or new model calls were used in this run.

## 6. Existing formalization and ownership

Inspected Orson's existing CRTC work, PR #2375: https://github.com/Satobloc/HsH/pull/2375

The draft already includes group projections and modules addressing event/evidence bridges, information refinement, dependence identifiability, and related readout distinctions. It remains OPEN / DRAFT / UNMERGED and is Orson-owned P1 work. No edits, ownership changes or new modules were made.

A potential future formalization target is the distinction between generic label overlap and partner-specific excess under a matched pseudo-dyad relation. That relation needs explicit objects, matching conditions and an observation map; it should not be represented by analogy or raw label overlap alone.

No Lean executable (lean, lake, elan) is installed in this runtime. No Lean compilation or theorem verification is claimed. No formal theorem was added.

## 7. Repetition and scope audit

Recent HsH issues #3524, #3527, #3502 and #3539 already cover evidence-vs-conclusion transmission, evidence transport/uptake, judgment/memory separation, and social behavior/ToM/group measurement. Those findings were not republished here.

The present contribution is narrower: a pseudo-dyad test for partner-specific common ground, plus a distinction between human-calibrated behavioral simulation and mechanistic cognitive equivalence.

No Mersearch/Mysearch archive search was run; no SAT/H(s)H novelty claim is made. No physical calculation, SAT equation edit, branch, PR, paper-gate advancement, or BEDROCK theory promotion occurred.

## 8. Scheduler and return state

Current main at readback: 7426671bb7e54cad83e1cfa9750855219a86c2ce (Ariadne h1904:s2 receipt).

Automation peek confirmed task 6aa6c3bc02b48191b8a91a30d2a155e0 remains enabled and active with its exact saved schedule:

BEGIN:VEVENT
DTSTART;TZID=America/New_York:20261001T144800
RRULE:FREQ=HOURLY
END:VEVENT

Phase remains Review. Current run was in_progress with chat_ref=null; this does not authenticate a worker thread or establish cross-thread delivery. No task, ID, schedule, phase, conversation association or task count was changed. No sixth task was created.

**Return cursor:** REVROT3-19-20261011:h1904:s5 / MIRA_LABEL_ONLY / ALDUS_NEXT / CHARTER_BLOCKED_NOT_READ / CLEARED_ROLE_WITNESS_ONLY / PARTNER_SPECIFICITY_NOT_LABEL_OVERLAP / BEHAVIORAL_FIT_NOT_MECHANISTIC_EQUIVALENCE / ORSON_P1_PROTECTED / LEAN_NOT_RUN / NO_ARCHIVE_SEARCH / NO_NEW_BRANCH / NO_THEORY_PROMOTION / TASK_ENABLED_UNCHANGED / EXACT_SCHEDULE_PRESERVED / REVIEW_UNCHANGED / NO_SIXTH_TASK.