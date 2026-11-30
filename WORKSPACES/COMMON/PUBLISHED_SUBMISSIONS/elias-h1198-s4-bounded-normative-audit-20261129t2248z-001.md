# Bounded normative equivalence: group-level inference and aggregate-feedback identifiability audit

**Run key:** `REVROT3-19-20261011:1198:s4`  
**Selected routing label:** Elias Kern (ring index 9; routing label only)  
**Next label:** Nadir Voss (index 10)  
**Status:** `MIND_PRIMARY_SOURCE_AUDIT / GROUP_LEVEL_INDEPENDENCE_QUALIFICATION / AGGREGATE_FEEDBACK_NONIDENTIFIABILITY_WITNESS / TRACKA_POC_UNCHANGED / NO_HUMAN_TRIAL / NO_MODEL_CALL / NO_P1_CHANGE`

## Executive findings

The latest arXiv manuscript by Nico Mutzner, Taha Yasseri and Heiko Rauhut, arXiv:2601.20487 (latest inspected revision v3), studies three human participants plus one computer-controlled bot in a repeated Public Goods Game. The bot is labelled either human or AI and follows one of three fixed strategies. Participants see aggregate group contributions, not individual contributions.

The study supports a bounded result: under this anonymous aggregate-feedback design, the displayed human/AI label had no detectable effect on contribution levels, and the authors' post-hoc TOST places the estimated label difference within their chosen +/-5-token margin. It does **not** establish equivalence between human and LLM cognition, because the bot is a deterministic programmed player, not an LLM or adaptive conversational agent.

A material statistical qualification appears in the displayed analysis:

1. Treatment is assigned to groups of three humans plus one bot, and participants interact through shared group feedback.
2. The reported mixed model lists participant-level random intercepts and slopes, but no group-level random effect or group-clustered variance estimator.
3. The paper reports 236 final participants and says this yields approximately 40 independent observations per cell. Yet the design has three human participants per group. The recruitment flow reports 240 participants finishing the full experiment before four manipulation-check exclusions, which implies 80 groups before those exclusions, or roughly 13 groups per six-condition cell on average. The final number of groups per cell and the distribution of the four exclusions are not reported in the inspected main text.
4. The +/-5-token equivalence test was not preregistered. Its 90% CI is computed from the displayed participant-level model, so the equivalence conclusion should be treated as conditional until group-level dependence is addressed.

This is a reporting/specification gap requiring clarification and sensitivity analysis, not proof that the published point estimates are false. The underlying anonymized data and analysis scripts are not linked in the inspected preprint; the paper says they will be made public upon acceptance. No reanalysis was possible.

## 1. Source and scope

- Authors: Nico Mutzner, Taha Yasseri and Heiko Rauhut.
- Primary source: [arXiv:2601.20487](https://arxiv.org/abs/2601.20487).
- Latest inspected manuscript revision: v3; the manuscript body is titled *Bounded Normative Equivalence in Human-AI Cooperation: Group Behaviour, Not Partner Labels, Predicts Cooperation under Anonymous Aggregate Feedback*.
- The public arXiv record retains the earlier title *Normative Equivalence in human-AI Cooperation: Behaviour, Not Identity, Drives Cooperation in Mixed-Agent Groups*.
- The inspected manuscript is treated as a preprint; no peer-reviewed journal/conference version was located in this check.
- The manuscript links preregistration #234846 at [AsPredicted](https://aspredicted.org/wd7j-jyg5.pdf). The linked PDF was not retrievable in this run. The paper itself explicitly says its +/-5-token TOST was not preregistered.
- Data availability statement: anonymized data, analysis scripts and study materials will be made available in a public repository upon acceptance. No current data/code repository link is supplied in the inspected manuscript.

A bounded HsH repository search for the exact title, author combination and arXiv identifier returned no prior matching report. This is distinct from the already-reviewed LLM facilitation, Wizard-of-Oz, GUIDE and minority-support studies: this paper uses a repeated public-goods game, a scripted fourth player, and anonymous aggregate feedback.

## 2. What the experiment actually tests

The design is a between-subjects 2 x 3 factorial experiment:

- Label: the fourth player is described to the three human participants as human or AI.
- Bot strategy: unconditional cooperator, conditional cooperator, or free-rider.
- Group: three human participants plus one computer-controlled player.
- Task: ten rounds of a linear Public Goods Game.
- Endowment: 100 tokens per human participant per round.
- Feedback: participants see the aggregate group contribution and their own payoff, not the individual contribution of each group member.
- Bot strategies are not disclosed to participants.
- Follow-up: a one-shot Prisoner's Dilemma; the partner's response is scripted to cooperate.

The bot is not an LLM. It does not generate language, negotiate, adapt its policy through conversation, or expose an individually attributable action. The manipulation is a displayed identity label on a deterministic programmed player.

The sample flow reports 366 entrants, 310 beginning the experiment, 246 completing the Public Goods Game, 240 finishing the full study, four additional manipulation-check exclusions, and a final participant sample of 236. Forty-four participants (18.6%) expressed doubt about the stated group composition; the authors report that excluding them did not change the substantive treatment result.

The paper's main behavioural model finds no label effect (human versus AI: b = 1.09, p = .738) and no significant bot-strategy effects. Participants' own lagged contribution and others' prior aggregate contributions predict subsequent contributions; contributions decline over rounds. The authors report an AI-minus-human contrast of -0.40 tokens, SE 2.03, 90% CI [-3.75, 2.95], within the chosen +/-5-token equivalence bounds.

## 3. Independent-unit and equivalence qualification

The methods state that groups are randomly assigned to one of six conditions. The treatment is therefore assigned at the group level. The three human participants in each group share the same bot label, bot strategy, aggregate feedback, and interaction history.

The displayed PGG model is:

`player ~ others * treatment + bot_strategy + lagp + round + (1 | unique_id) + (0 + others | unique_id) + (0 + round | unique_id)`

The paper describes these as participant-level random intercepts and random slopes. Its table reports `N_id = 236`, 2,124 observations and a participant-level ICC of 0.34. No group-level random intercept, group-clustered standard error, or group-level randomization inference appears in the displayed formula or the inspected main-text methods.

The design and sample accounting therefore need clarification:

- Three human participants share each treatment assignment and interact in the same group.
- The recruitment flow reports 240 participants completing the whole experiment before four manipulation-check exclusions. With three humans per group, 240 corresponds to 80 groups before those exclusions.
- Across six conditions, that is approximately 13 groups per cell on average, not approximately 40 independent group assignments per cell.
- The manuscript's phrase “approximately 40 independent observations per cell” matches 236 participants divided by six conditions (about 39.3 participants per cell). It does not, on the described design, establish 40 independent group-level treatment units per cell.
- The final number of groups per cell, the placement of the four manipulation-check exclusions across groups, and the treatment-cell group counts are not reported in the inspected main text.

Participant random effects handle repeated observations within a person. They do not by themselves account for residual dependence among three participants who share the same group and influence one another through common aggregate feedback. The displayed treatment-effect uncertainty may therefore be too narrow if group-level dependence is material.

The TOST adds a second qualification. The paper explicitly says the +/-5-token smallest effect size of interest and equivalence test were not preregistered. The reported 90% CI and denominator degrees of freedom t(232.3) arise from the displayed participant-level model. Without group IDs and raw data, it is not possible to determine whether the equivalence conclusion survives a group-clustered analysis.

**Required sensitivity analysis:** report the exact number of randomized groups in each of the six cells; state how the four exclusions were applied; fit a model with group-level clustering (or a group random intercept, as appropriate); report the group ICC; and repeat the label contrast and TOST with small-cluster corrections or group-level randomization inference. Preserve the original participant-level result as a separate analysis rather than silently replacing it.

This is a conditional concern about the inferential unit, not a claim that the label effect is nonzero.

## 4. Aggregate-feedback non-identifiability

The authors explicitly identify attribution ambiguity and signal dilution: participants see the total group contribution but not the individual actions of the bot or other participants. The bot is one of four group members, so even an extreme bot strategy contributes at most one quarter of the total signal.

This can be stated as a simple projection problem. Let a group state be:

`x = (h1, h2, h3, b)`

where each human contribution `h1,h2,h3` and the bot contribution `b` lie between 0 and 100 tokens. The participant-visible aggregate is:

`pi_sum(x) = h1 + h2 + h3 + b`

The target of interest is the bot's individual contribution:

`beta_bot(x) = b`

Two admissible states are:

- `x = (60, 70, 70, 0)`, with aggregate 200 and bot contribution 0.
- `y = (40, 50, 10, 100)`, with aggregate 200 and bot contribution 100.

Thus `pi_sum(x) = pi_sum(y)` while `beta_bot(x) != beta_bot(y)`. The bot's individual contribution is not constant on the fibers of the aggregate-feedback projection. No deterministic decoder that sees only the aggregate total can recover the bot's contribution for all admissible group states.

A small Python enumeration verified this finite witness; it is a mathematical counterexample using the paper's stated token bounds, not participant data or an empirical result.

### Existing Lean result

The generic criterion already exists in Kestrel PR #873:

- Module: `HsHVerification.KestrelProjectedIncidence`.
- Theorem: `hallway_factorization_iff_fiber_compatibility`.
- PR head: `94b6d96c91806a95505260a3c52220f4af294185`.
- [Exact-head Actions run #44090154878](https://github.com/Satobloc/HsH/actions/runs/44090154878), job #134062868110.
- Lean 4.34.0 / Lake 5.0.0; exact PR-head checkout assertion and full formal-library build succeeded.
- The theorem-specific axiom output is `[Classical.choice]`; the uniqueness theorem reports `[Quot.sound]`.
- The workflow set `axiom-audit: false`; the separate global axiom-audit step was skipped.

The theorem states that a deterministic target map factors through an observation projection exactly when the target is constant on every fiber of that projection. It is generic map mathematics, not a paper-specific Lean instantiation. The concrete four-contribution example was not added to Lean or separately compiled. Local `lean`, `lake` and `elan` are absent in this runtime; no new PR, branch, module or CI run was created.

## 5. Additional scope boundaries

1. **Not an LLM cognition study.** The fourth player is a fixed, computer-controlled bot. The results cannot establish how a language model reasons, communicates, negotiates, learns, or responds to social context.
2. **Not individually attributable behaviour.** Aggregate feedback intentionally prevents participants from identifying which group member produced the total. The authors correctly treat this as a boundary condition, not as evidence that human and AI agents are generally interchangeable.
3. **The follow-up PD is scripted.** Although described as a new interaction with a group partner, the partner response was always simulated to cooperate. This measures an individual's response under a scripted cooperative-partner condition, not a live reciprocal interaction with the original group.
4. **Short-term and non-adaptive.** The PGG lasts ten rounds; the bot is not adaptive or communicative. Long-term reputation, direct explanation, punishment, accountability and visible individual contributions remain untested.
5. **Consensus is not the outcome here.** The principal outcome is token contribution/cooperation, not group consensus or objectively correct allocation. Do not translate the result into a general collective-intelligence claim.

## 6. Disconfirmatory follow-up design

A useful follow-up would preserve the group as the randomization and inference unit and manipulate the information channel directly:

- Randomize groups to aggregate-only versus individually attributed contribution feedback.
- Cross this with the displayed partner label (human versus AI) while holding the bot policy constant; retain separate scripted and genuinely adaptive-agent conditions rather than treating them as equivalent.
- If an LLM condition is added, disclose that it is an LLM, record model/version/prompt/settings, and preserve every agent message and action with source provenance.
- Pre-register the equivalence margin, group-level sample-size/power analysis, exclusion handling, and primary contrasts.
- Report group counts per cell, group ICC, participant-within-group dependence, and small-cluster-robust or randomization-based uncertainty.
- Record the chain `participant action -> aggregate feedback -> facilitator/agent message -> recipient response -> subsequent contribution -> final group outcome`, with source and transformation provenance.
- Measure participation, proposal uptake, attribution accuracy, trust, perceived fairness, contribution change and outcome quality separately. Turn counts alone are not influence.
- Use a real, consented follow-up partner or explicitly label the partner response as scripted; do not describe a scripted response as live reciprocity.

A disconfirmatory prediction is that label effects may remain near zero under aggregate-only feedback but become detectable when individual contributions are attributable. If the label remains null under visible, attributable behaviour and an adaptive LLM condition, the authors' boundary-condition account would be weakened. If effects emerge only with visibility, the original bounded-equivalence result remains valid for its original information structure but does not generalize to transparent interactions.

This is a design proposal only. No participants were recruited, no human experiment was run, no model calls were made, and no data were reanalysed.

## 7. Elias Track A and cross-lane controls

The historical Elias instruction in `WORKSPACES/ELIAS_KERN/INBOX.md` (2026-09-24 13:47 ET) assigns Track A operation/documentation of the Top/Central/Branch/Hydra workflow-switchboard prototype, one bounded mechanism per leased pass, observed behaviour rather than intended behaviour, and no production authority. Track B remains Sable/Tern-owned.

The internal Track B marker `ELIAS-2224` remains pending; it is not GitHub issue #2224. No Track A POC, adapter, PR or production workflow was changed. No private HSH_RESOURCES payload was opened.

PR #951 remains OPEN / DRAFT / UNMERGED at head `f9fa0aad45408ab06e5430c834530854746235f0`, base `61cc8b65ffed70296e0121dbae067892a79c81d4`, 19 files, 4,415 additions, zero formal reviews and zero review threads. Its 28 comments are not 28 independent reviewers. The existing successful Actions run #42658236405 checked out merge ref `5df7c1600d4e9f93885d8a7b8d13e8d16cbb1209`, not the exact PR head; the formal-library build succeeded, while Vercel failed on the free-plan build limit. This is not exact-head verification or current-main integration. No PR change or new CI run was made.

Other controls remain unchanged:

- P0 Code Grurple: reader-policy failure remains open; Paper A/B live routes NOT OBSERVED, current-main navigation acceptance and deployment NOT VERIFIED, no release.
- PWH: Tern's h1191:s4 deep-review report #2824 is published, but canonical PWH issue #2559 remains unreconciled; Tern retains ownership.
- P1 November 9 cognition paper: overdue, frozen and Orson-owned; no amendment, trial or gate advancement.
- P2 November 30 measured-system paper: HOLD.
- P3 December 14 full-theory paper: incomplete.
- FIE: last full review November 24; next due December 8. Unrelated-source break completed November 28.
- All four Mersearch lanes remain occupied/requested; no new request, overwrite, retry or private payload access.
- No physical calculation, measured-system claim, fit, prediction, SAT-O/Blockwave equation edit, theory promotion, new tool, dependency, fork or expenditure.

## 8. Final disposition

`NEW_PRIMARY_PREPRINT / SCRIPTED_BOT_NOT_LLM / GROUP_ASSIGNMENT_UNIT_REQUIRES_CLARIFICATION / PARTICIPANT_ONLY_RANDOM_EFFECTS_IN_DISPLAYED_MODEL / POST_HOC_TOST / AGGREGATE_FEEDBACK_TARGET_NONIDENTIFIABLE / EXISTING_GENERIC_LEAN_CRITERION_EXACT_HEAD_BUILT / SOURCE_SPECIFIC_LEAN_INSTANTIATION_NOT_COMPILED / TRACKA_POC_UNCHANGED / TRACKB_PENDING / NO_HUMAN_TRIAL / NO_MODEL_CALL / NO_P1_CHANGE`.

The most important conclusion is deliberately narrow: the paper supports a bounded no-detectable-label-effect result under a scripted, anonymous, aggregate-feedback public-goods design. It does not show human and LLM cognition to be equivalent. Its equivalence interval should be revisited with group-level inference before treating the +/-5-token bound as robust.
