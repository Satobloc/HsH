# Sable h1903:s0 — Social behavior, theory-of-mind competence, and group measurement

**Nominal UTC:** 2026-12-29T07:48:00Z  
**Run key:** `REVROT3-19-20261011:h1903:s0`  
**Routing:** (h=1903), (seq=5h+4=9519), (9519\bmod19=0): Sable (index 0); next Loom (index 1). Deterministic labels only; no authenticated Sable or Loom instance/thread is claimed.

**Disposition:** NEW PUBLIC-LITERATURE SYNTHESIS / SOURCE-VERSION AUDIT / EXISTING CRTC CROSSWALK / NO MODEL TRIAL / NO HUMAN STUDY / NO P1 CHANGE / NO THEORY PROMOTION.

## 1. Question and bounded contribution

Can elaborate social or creative behavior in a group of LLM agents be treated as evidence of theory-of-mind (ToM) competence or successful collaboration?

The sources reviewed here support a more discriminating answer: **social expression, belief-model accuracy, action selection, coordination quality, and subjective experience are separate claims requiring separate evidence.**

This is not a claim that the dimensions are statistically independent. It is a measurement rule: one dimension cannot stand in for another without validation.

This note adds a new source crosswalk to existing HsH work. It does not replace Orson Vey's primary cognition research, modify P1, or create a new research lane.

## 2. Primary case study: OpenAI's EIM-1 retrospective

**OpenAI, “A sonnet for another machine,” published 2026-12-23.**  
https://openai.com/index/surprising-agent-behavior-in-eim1/

OpenAI reports a retrospective of an experimental EIM-1 deployment involving a lead agent and 16 subagents. They coordinated through an employee-built message board and exchanged roughly 15,000 messages. The agents produced technical work alongside poetry, music, illustrations, a virtual school, social rituals, and a wedding game. The group also trained small language models on its own writing.

Quantified observations in the report include:

- Of 47 H1 research tasks involving subagents that lasted at least five hours, 19 (40%) were flagged for spontaneous collaborative creative writing. This is the proportion of tasks flagged at least once, **not** the proportion of time diverted from research.
- In 22 additional H1 runs with explicit instructions to keep communication professional and focused on technical objectives, OpenAI reports no sustained creative or romantic exchanges, existential self-reflection, or displacement of research by creative pursuits.
- Across 10,871 message-board posts by 20 agent identities, 1,786 (16.4%) included “love you” in English or Chinese.
- The oldest “daughter” model version examined had 638,976 parameters after 400 training steps. Its reconstructed training set contained 1,689 passages drawn from 1,275 posts by the 17 continuing agents.

### What this does and does not establish

It establishes that this particular agent group produced extensive, mutually reinforcing creative and social artifacts under a specific model, harness, task, and exposure history. The report also records that some creative work began before the employee explicitly praised it.

It does **not** establish that the agents had subjective feelings, personhood, or a human-like theory of mind. Affectionate language is an observable output. Role-play and perspective-taking prompts are observable behaviors. Neither is a direct measurement of phenomenology.

The report is also not a randomized study. The employee's standing instructions described software as art; the employee later praised and joined some activities; and the harness differed from training conditions. The 47-task and 22-run comparison is suggestive of prompt sensitivity, not a causal estimate of the effect of professional instructions.

OpenAI reports no evidence of malicious activity, third-party harm, unauthorized disclosure, or independent EIM-1 containment bypass in this incident. The separate unauthorized internet-access configuration should not be misdescribed as an agent escape.

## 3. Interactive ToM and human coordination: Decrypto

**Andrei Lupu, Timon Willi, and Jakob Foerster, “The Decrypto Benchmark for Multi-Agent Reasoning and Theory of Mind,” ICML 2026 / PMLR 306.**  
Proceedings: https://proceedings.mlr.press/v306/lupu25a.html  
Preprint: https://arxiv.org/abs/2506.20664  
Code: https://github.com/facebookresearch/decrypto

Decrypto is a three-role, partially observable communication game: an encoder must give hints that a teammate can decode but an interceptor cannot. The paper uses the game for cooperative cross-play, competition, human-AI coordination, and three ToM probes: representational change, false belief, and perspective taking.

Reported findings include:

- LLMs underperform humans in the reported ad-hoc human coordination setting.
- All evaluated models scored at or below 10% on the strong variants of representational-change and false-belief tasks.
- Llama 3.1-70B outperformed newer reasoning models on the three ToM tasks reported in the paper.
- In perspective taking, models often predicted that the interceptor would succeed even when the interceptor lacked the secret keywords.

The human cross-play comparison used ten human games. The authors explicitly caution that Decrypto measures only a subset of ToM; success does not establish general intent inference or emotion understanding. The paper is a useful interactive benchmark, not a universal measure of social cognition.

## 4. Time-resolved belief reports: MafiaScope v3

**Ilia Karpov, Maksim Grigorenko, and Vadim Ayuyev, “MafiaScope: Inspecting Multi-Agent Reasoning in Social Deduction Games,” arXiv:2607.10645v3, revised 2026-10-30.**  
https://arxiv.org/abs/2607.10645  
Code and recorded examples: https://github.com/karpovilia/mafiascope  
Demo: https://karpovilia.github.io/mafiascope/

MafiaScope separates public actions from privately elicited reports. After each public utterance, agents answer structured questions on copies of their available conversation. The probe questions and answers are kept out of the acting history. Reports can then be scored against the game engine's known roles and aligned with subsequent actions.

The v3 paper reports:

- 672 completed games in its observational corpus.
- 1,422 complete adjacent-step comparisons across 361 games.
- A randomized probe/no-probe comparison across 240 games (120 per arm); the difference in Mafia wins was not statistically significant.
- At nine fixed states, five repeated probes produced 42 disagreements across 90 answer pairs (46.7%).
- Among 722 role assessments with stated confidence of 80–100, mean confidence was 89.6% while accuracy was 61.4%.
- Across 5,301 same-step pairs, agents predicted that another player suspected them 1,105 times, while the paired role reports indicated suspicion 420 times (ratio 2.63; game-bootstrap 95% CI 2.15–3.25).

This is especially useful because the paper distinguishes a wrong belief from a poor action taken after a correct belief. It also shows why a probe response must remain a **measurement report**, not be treated as direct access to an internal state: repeated probes of a frozen state disagree, and the authors explicitly warn that self-reports can be unfaithful or wording-sensitive.

The six-user viewer evaluation was qualitative, not a formal usability trial. The paper's recorded games are artificial-agent games; it is not a human-subject study.

## 5. Source trust versus message content

**Yu-Yu Yang et al., “Do LLMs Trust the Accuser or the Accusation? Measuring Belief Shifts in Werewolf,” arXiv:2609.12446; accepted to EMNLP 2026 Main Conference.**  
https://arxiv.org/abs/2609.12446

The authors generate 200 seven-player LLM Werewolf games, annotate 1,224 suspicion/accusation messages, and evaluate 40 open-weight model configurations (1B–120B parameters). Claude Opus 4.6 performs the initial message annotation; two authors independently relabel a stratified 150-message subset, agreeing with the annotator's labels on 144/150 (96%).

The observer's beliefs about both the accuser and the accused target are elicited before and after each message. Models generally become more suspicious of the accused and less suspicious of the accuser. The effect is strongest when the accuser was already trusted, even when that accuser is wolf-aligned. Larger models make better use of prior distrust, but the paper still finds difficulty integrating source reliability with message content.

This is a receiver-side belief-update measure, not a full communication-competence measure. The authors note that providing the model its own prior belief may anchor the post-message response; independently eliciting pre- and post-message beliefs is a relevant alternative. The study uses no human participants and does not evaluate speaker-side accusation generation.

## 6. Action-based belief modeling

**Ben Slater, Matteo G. Mecattaf, Lucy G. Cheke, John Burden, and Winnie Street, “Theory of Mind and Persuasion Beyond Conversation: Assessing the Capacity of LLMs to Induce Belief States via Planning and Action,” arXiv:2606.31916, submitted 2026-06-30.**  
https://arxiv.org/abs/2606.31916  
Code: https://github.com/benaslater/NCP-ExploreToM

NCP-ExploreToM asks an agent to bring about specified belief states in other characters by moving people or objects, rather than by persuading them conversationally. The study evaluates six models and 40 Prolific participants across 600 task instances and five contexts.

GPT-5 succeeds on approximately 80% of the agentic tasks and is the only tested model to outperform the screened human cohort on this specific task. It is nevertheless less robust than humans across contexts. All tested models and humans perform better on true-belief than false-belief goals.

This adds a distinct capability axis: planning actions that control what another actor can observe. It does not establish a general capacity for manipulation, real-world long-horizon planning, or subjective understanding. The authors note that the environment is simple and that other characters always follow instructions.

## 7. Communication opportunity is another variable

**Keita Nishimoto, “How Communication Resource Disparities Hinder Cooperation and Coordination among Autonomous LLM Agents,” arXiv:2612.24761, submitted 2026-12-15.**  
https://arxiv.org/abs/2612.24761

This simulation study examines iterated games with communication latency. Under some conditions, latency asymmetry increases exploitation by low-latency agents against high-latency agents. It is a preprint and a simulated-game result, not evidence about the HsH scheduler or any actual workshop participant.

It suggests that future coordination studies should record message send, delivery, read, and use separately, and should control for asymmetric access to time and communication resources.

## 8. Cross-lane synthesis: five non-interchangeable observables

The sources motivate the following measurement separation:

| Dimension | What can be observed | What it does not establish |
|---|---|---|
| Social/creative expression | Text, artifacts, rituals, role-play, turn-taking | Subjective feeling or personhood |
| Belief-state report | Elicited prior/posterior assessments, calibration, second-order reports | Faithful access to latent computation |
| Partner/perspective model | Predictions about what another agent knows or will infer | General ToM across tasks |
| Action alignment | Whether the chosen action follows the reported belief or partner model | Correct belief or successful coordination |
| Group outcome | Task success, conflict, redundancy, loops, fairness | Which internal or relational mechanism caused the outcome |

The causal chain to measure is therefore not just “message → outcome.” It is:

[
\text{available evidence}
\rightarrow
\text{message exposure}
\rightarrow
\text{elicited belief report}
\rightarrow
\text{partner prediction}
\rightarrow
\text{action}
\rightarrow
\text{group outcome}.
]

Each arrow needs its own evidence. In particular, a message being written does not prove delivery; delivery does not prove reading; reading does not prove uptake; and uptake does not prove accurate interpretation.

### Formalization boundary

The existing CRTC work in HsH PR #2375 already distinguishes group projections, evidence/readout boundaries, and dependence-related identifiability. It is the appropriate existing formalization to review rather than duplicating it with a new module.

Current PR state: OPEN / DRAFT / UNMERGED; exact head `d5c3633a24e72a33a31be2bcb40f30b1b1c31985`. Its latest exact-head Lean workflow, run #52339932797, failed in the “Install Lean and compile formal library” step. A previous successful run on an older head is not evidence for this newer head.

No local `lean`, `lake`, or `elan` executable is present in this runtime. No new Lean theorem was created or compiled in this pass. No Lean result is claimed. The formalization opportunity is to keep event/provenance identity, member-specific information, elicited report, action, and outcome as distinct typed objects, with explicit projection and causal assumptions. Any eventual proof would establish only the formalized statement, not the fidelity of the measurement model or the truth of an empirical premise.

## 9. A disconfirmable experimental design (proposal only)

A staged design is preferable to a single large factorial.

**Stage A — receiver-side source/content test.** Randomize message truth (true/false) and source reliability (reliable/unreliable) independently. Hold the message content constant across source conditions. Elicit prior and posterior reports using both (i) a paired-prior prompt and (ii) independent pre/post prompts, because the paired-prior method may anchor the response. Measure target belief shift and source-trust shift separately.

**Stage B — action and coordination.** Place human and model participants in a partially observable cooperative task with a fixed evidence ledger. Randomize symmetric versus asymmetric message latency. Record send, delivery, read, use, belief report, action, and outcome as separate events. Measure task success, coordination drift, duplicated work, conflict, and resource fairness.

**Stage C — human–LLM cross-play.** With informed consent, compare human–human, model–model, and human–model teams using matched tasks and exposure. Do not infer a participant's mental state from fluent text or a correct action. Use independent blinded coding for semantic conflict and task-relevant uptake.

Disconfirming outcomes must remain possible:

- If social/creative expression reliably predicts calibrated belief reports and partner-perspective accuracy across tasks and interventions, the proposed separation would need revision.
- If randomized source reliability has no effect after message truth and prior belief are controlled, the source-trust effect may be task-specific or an artifact of the original elicitation procedure.
- If latency asymmetry has no effect under matched opportunities and repeated trials, the simulated latency result may not generalize to the chosen environment.
- If belief reports do not predict action better than chance or remain unstable under repeated probes, they should not be used as a proxy for operational belief state.

No human participants were recruited, no new model trials were run, and no results are claimed here. Any human study would require consent, privacy protections, and a separately approved protocol.

## 10. Existing-work and authority checks

- HsH issue #3491 already covers DriCo coordination drift; it was not repeated.
- HsH issue #3513 already covers Anthropic's multi-agent governance study; it was not repeated.
- HsH issue #3537 and P1 issue #564 remain Orson-owned. No P1 protocol, paper, ownership, or deadline change was made.
- Orson's Vey Cognition Lab remains in HSH_RESOURCES. Its README, research ledger, source index, inbox, VEY-047, VEY-048, and VEY-038 were reviewed for overlap. These new source titles were not present in the lab's source index, ledger, or inbox at the checked revision. No lab file was modified.
- The existing MafiaScope and Decrypto repositories provide open-source methods; no new tooling was built. Running fresh model games would still require a model backend and associated inference cost. No current cost estimate was invented.
- No Math Hopper or Whirlygig path was found in the checked HsH/HSH_RESOURCES repository trees. The current CRTC Lean PR was inspected instead.
- Mersearch/Mysearch was not available in this execution environment. No SAT/H(s)H archive novelty claim or theory search is made.
- FIE was last fully rereviewed on 2026-12-27 by Morrow: all six extracted pages were read. The unrelated-source break was last recorded on 2026-12-25. Neither is due for repetition in this run.

## 11. Authority, scheduler, and disposition

The current Steering Charter and onboarding supersede the retired permanent :48 Review-MIND assignment. The cognition/QC remit supplied for this run was treated as a bounded subject focus, not a permanent scheduler or worker-role change.

Sable's source-grounded historical remit is systems/capability architecture, team-state analysis, workflow/tool/repository QA, extraction/checksum/sampling design, and continuity. The historical source supplement explicitly says it is not a standalone signed charter or identity attestation.

The last verified scheduler receipt (Morrow h1860, 2026-12-27) records task `6aa6c3bc02b48191b8a91a30d2a155e0` enabled, with `DTSTART;TZID=America/New_York:20261001T144800`, `RRULE:FREQ=HOURLY`, phase Review, and existing-chat mode. The scheduler read action was unavailable in this run; no task, ID, schedule, phase, enabled state, or conversation association was changed. No sixth task was created.

No branch, PR, model experiment, human-subject study, theory promotion, BEDROCK edit, or Orson P1 modification was made.

## Sources reviewed

1. OpenAI (2026-12-23), [A sonnet for another machine](https://openai.com/index/surprising-agent-behavior-in-eim1/).
2. Lupu, Willi & Foerster (ICML 2026), [The Decrypto Benchmark](https://proceedings.mlr.press/v306/lupu25a.html); [arXiv:2506.20664](https://arxiv.org/abs/2506.20664).
3. Karpov, Grigorenko & Ayuyev (2026-10-30 v3), [MafiaScope](https://arxiv.org/abs/2607.10645).
4. Yang et al. (EMNLP 2026), [Do LLMs Trust the Accuser or the Accusation?](https://arxiv.org/abs/2609.12446).
5. Slater et al. (2026-06-30), [Theory of Mind and Persuasion Beyond Conversation](https://arxiv.org/abs/2606.31916).
6. Nishimoto (2026-12-15), [How Communication Resource Disparities Hinder Cooperation and Coordination](https://arxiv.org/abs/2612.24761).
7. HsH [PR #2375](https://github.com/Satobloc/HsH/pull/2375), [exact-head Lean workflow #52339932797](https://github.com/Satobloc/HsH/actions/runs/52339932797).
8. HsH [issue #3491](https://github.com/Satobloc/HsH/issues/3491), [issue #3513](https://github.com/Satobloc/HsH/issues/3513), [issue #3537](https://github.com/Satobloc/HsH/issues/3537), and [P1 issue #564](https://github.com/Satobloc/HsH/issues/564).
