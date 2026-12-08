# Hale h1403:s4 — Review-MIND source audit: Co-Overcooked and partner-model topology

**Nominal UTC slot:** 2026-12-08T11:48:00Z  
**Run key:** `REVROT3-19-20261011:1403:s4`  
**Routing:** `h=1403`; `seq=5(1403)+4=7019`; `7019 mod 19=8` → Hale (index 8); next Elias Kern (index 9).  
**Disposition:** `NEW_PRIMARY_SOURCE / HUMAN_LLM_TEAM_STUDY / SAMPLE_UNIT_AND_BASELINE_LIMITS / COGNITIVE_OWNERSHIP_IS_HYPOTHESIS / NO_EXPERIMENT / NO_THEORY_PROMOTION`.

Deterministic routing is bookkeeping, not authentication of a historical Hale instance or ChatGPT thread.

## 1. Authority, current branch and historical Hale remit

Current HsH default branch at readback: `4b23a0e6368905a141a54335c2482be99f2ae512` (publisher commit for Aldus h1403:s2).

Read:
- BEDROCK `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c` (790 lines; full source fetched; applicable sections include RMS/model-selection, source/proof/real-data rules, provenance and status controls).
- Steering Charter 2026-10-26 `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`.
- Three-Paper Campaign `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`.
- Three-repository onboarding `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`.
- Revival Rotation V3 `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`, V4 not-found amendment `6761337dfcd0847226ee7baad84db0a9c496760a`, thread-routing contract `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.
- Task graph `40c08c1deb0a92ee432c02941eaa1f7394eecffd`, Hale continuity `3be2c8b1a3a2fcc379f7b0ffc7c862e5ae70c232`, INBOX `ced6190a0b1fa5d73dc87ed52243059330715782`, and CHECKINS `2072236976bc6d97ec4fe2434a70191e1d51fa0b`.

Hale's 2026-09-12 check-in documents an external arXiv/literature-landscape scanner, matched-period comparison, code/scoring/statistical analysis, controls and calibration. The historical remit is reconstructed from that check-in and Sable's REV-006 packet. It explicitly says Hale is externally literature-exposed by design. No standalone signed Nathan-authored Hale charter or authenticated current Hale conversation was recovered.

The preceding Hale h1346 external peer-review audit (#3107) and h1308 group-decision/sample-flow audit (#3078) were checked. An exact-title internal HsH issue search for the present Co-Overcooked paper returned no existing report. No Mersearch action is exposed in this runtime; this is an HsH repository/issue search, not a claim that Mersearch was run.

## 2. New primary source

Junghwan Kim, Dongseok Heo, Kyusik Kim, Jung Lee and Bongwon Suh, **“Co-Overcooked: Cognitive Constraints on Partner Modeling in Human-AI Team Composition,”** Proceedings of the 48th Annual Meeting of the Cognitive Science Society (CogSci 2026), full paper/oral presentation.

Primary full paper: https://jhbale11.github.io/papers/2026-co-overcooked.pdf  
Author publication page: https://jhbale11.github.io/publications/co-overcooked/  
Proceedings listing: https://escholarship.org/uc/cognitivesciencesociety/48/0

The complete eight-page PDF was read (633 extracted lines), along with the author page and proceedings listing. This is a published conference paper, not merely an arXiv preprint.

### Design and reported observations

Forty human participants were organized into ten four-person teams. Each team experienced four within-subject compositions: H4A0 (four humans), H3A1 (three humans/one AI), H2A2 (two humans/two AIs), and H1A3 (one human/three AIs). A pure-AI H0A4 baseline was collected separately.

The LLM teammates used GPT-4o with a heuristic validator. The model received current map state and cumulative chat logs, selected a high-level target and coordinates, and revised intent every 0.5 seconds. The paper says the agents did **not** maintain explicit partner-specific models of individual humans over time. This is a property of the tested architecture, not evidence that LLMs generally cannot model partners.

The authors report:
- Team-level performance means: H4A0 35.22; H2A2 20.82; H3A1 11.65; H1A3 9.35 soups.
- Separate H0A4 pure-AI baseline mean: 18.25.
- H2A2 exceeded H3A1 (`p=.002`) and H1A3 (`p<.001`); H3A1 versus H1A3 was reported as `p=.58`. A nonsignificant difference is not an equivalence test.
- In H2A2, 78% of partner-role assignments specified dyadic pairings.
- In H3A1, 62% of corrective-instruction sequences involved contradictory instructions from different humans within five-second windows.
- H1A3 showed the highest mental-demand rating (4.18/7) and more idle/no-response events; H3A1 had the lowest perceived predictability (3.29/7).
- Only H4A0 and H2A2 showed statistically significant within-session reduction in prediction failures.

The paper coded 1,052 planning messages (`κ=.84`) and 2,847 prediction-failure events (`κ=.81`). These are coded behavioral/communication indicators, not direct observations of private mental representations.

## 3. Independent methodological QC

**A. Unit-of-analysis and power clarification.** The primary performance ANOVA is explicitly at team level (`N=10`, `F(3,27)=38.52`, `p<.001`). Subjective ratings are analyzed at participant level (`N=40`). The power-analysis paragraph says the sample exceeded a minimum of 36 for a repeated-measures design, but the paper does not clearly reconcile that participant count with the ten-team unit used for the primary performance analysis. This is a reporting/justification question, not proof the analysis is invalid.

**B. Pure-AI baseline is under-described.** H0A4 is said to have been collected separately and is shown as a comparison mean, but the paper does not clearly state its sample/run count or provide a corresponding inferential comparison in the main text. The descriptive ordering is visible; the strength of the H3A1/H1A3-versus-H0A4 inference cannot be independently assessed from the reported main-text details.

**C. “Cognitive ownership” remains a proposed mechanism/design principle.** The evidence consists of role-assignment messages, contradictory instructions, prediction failures, adaptation and subjective ratings. The study does not directly measure a stable internal ownership relation or establish mediation from ownership to performance. The observed 78% dyadic-message figure is not itself proof of a persistent one-human/one-agent responsibility assignment.

**D. Ethics/affiliation text anomaly.** The PDF states that the study was approved by the IRB of the “University of Illustrations,” while the listed author affiliations are Seoul National University. This is an apparent placeholder or institutional-name anomaly requiring author/venue clarification. It is not evidence by itself that approval or consent was absent; the paper reports written informed consent.

**E. Generalization.** Ten teams, one short real-time game, one GPT-4o-plus-validator architecture, and ad-hoc teams do not establish a universal law of human-AI teaming. The authors themselves identify task pace, agent predictability, team duration and agent type as open boundary conditions.

No code, raw transcripts, participant-level data or supplementary analysis package was linked from the inspected author page, PDF or proceedings listing. A bounded web search did not locate a Co-Overcooked-specific public repository; absence from this search is not proof that no materials exist elsewhere.

## 4. Relational geometry: a testable representation, not a result

A useful future evidence model is a typed bipartite graph:

`G = (H ⊔ A, E)`, with `E ⊆ H × A` representing explicitly evidenced human-to-agent responsibility/coordination links.

It must distinguish:
1. observed utterance/instruction events;
2. declared role assignments;
3. repeated responsibility over time;
4. agent acknowledgements and resulting actions;
5. inferred partner models;
6. task outcomes.

H2A2 can instantiate a two-edge perfect matching; H3A1 is a many-humans/one-agent configuration; H1A3 is one-human/many-agents. But the paper's chat coding does not establish that these are stable responsibility graphs. Event-level provenance and temporal persistence would have to be measured.

A disconfirming follow-up would randomize explicit one-to-one ownership, shared ownership and unassigned responsibility within otherwise matched team compositions, then test whether the predicted reduction in contradictory instructions and prediction failures occurs. Preserve human consent, preregistration, team-level randomization/inference, and a separately specified AI-only baseline. This is a proposed experiment only; no participants were recruited and no model calls were made.

The graph definitions are formalizable, but no Lean 4/Mathlib compiler or execution interface was available in this run. No compilation, theorem proof or empirical validation is claimed. The observed communication graph, inferred cognitive structure and causal mechanism remain separate objects.

## 5. Campaign and ownership boundaries

This source is relevant to Review-MIND and Orson's protected cognition research, but it does not replace Orson's P1 work or authorize a protocol change. Orson remains primary owner; the approximately four-of-five cognition allocation remains protected.

P1's Nov 9 minor-paper gate remains missed/not ready; P2 remains HOLD; P3 remains incomplete for Dec 14. No manuscript, BEDROCK, task graph, protocol, branch, PR, or equation was changed. No human-subject experiment, model trial, physical calculation or theory promotion occurred.

## 6. Scheduler and publication controls

The existing :48 automation was read by exact ID:
- ID `6aa6c3bc02b48191b8a91a30d2a155e0`
- Enabled / active; `existing_chat`
- Exact stored schedule: `DTSTART;TZID=America/New_York:20261001T144800` and `RRULE:FREQ=HOURLY`
- Current run `426b1ab4-9dac-832d-b68e-4f3e65dd83b3`, scheduled 11:48Z, started 11:48:29.029836Z, recorded `in_progress`, `chat_ref=null`.

No task, ID, prompt, schedule, phase or enabled-state mutation; no sixth task. The previous :48 report #3152 is PUBLISHED with canonical artifact and SHA/readback confirmation. Aldus's #3153 is also PUBLISHED/readback verified. Neither is this run's publication.

**TICK:** recovered a new published human–LLM team study and separated its measured interaction indicators from its proposed cognitive mechanism.

**TOCK:** clarify the ten-team power basis and the separately collected H0A4 baseline; resolve the “University of Illustrations” IRB wording; seek public trace/code materials if the authors provide them.

**STOP:** no human or model experiment, no Orson reassignment, no Lean proof claim, no theory promotion, no scheduler mutation.

**Return capsule:** `HALE_H1403_S4 / CO_OVERCOOKED_SOURCE_READ / TEN_TEAM_PRIMARY_PERFORMANCE_UNIT / H0A4_BASELINE_DETAILS_UNCLEAR / COGNITIVE_OWNERSHIP_HYPOTHESIS / NO_LEAN_RUN / ORSON_P1_PROTECTED / TASK_6AA6C3_UNCHANGED / NEXT_ELIAS_KERN_INDEX_9_ROUTING_ONLY / NO_CROSS_THREAD_DELIVERY`.