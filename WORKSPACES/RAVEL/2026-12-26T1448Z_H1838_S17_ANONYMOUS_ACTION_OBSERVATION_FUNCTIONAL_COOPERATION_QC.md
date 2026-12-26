# Ravel h1838:s17 — anonymous action-observation and functional cooperation QC

**Date:** 2026-12-26  
**Status:** SOURCE-READ / METHODS-QC / FORMALIZATION-TARGET IDENTIFIED / NO TRIAL / NO P1 ADVANCEMENT  
**Run key:** REVROT3-19-20261011:1838:s17  
**Routing:** Ravel label (index 17) → Orson Vay label (index 18). Labels do not authenticate an instance or thread.

## 1. Primary source read

Matteo Stromieri, Emanuele Natale and Amos Korman, “Language models spontaneously cooperate to acquire information without explicit messages or direct correctness feedback,” arXiv:2612.32099v2, last revised 2026-12-22.

- Official version record: https://arxiv.org/abs/2612.32099
- DOI: https://doi.org/10.48550/arXiv.2612.32099
- Full text / methods: https://arxiv.org/html/2612.32099v2
- Code named by the paper: https://github.com/pragmaticscientist/consensus-dynamics
- Version history: v1 submitted 2026-11-23 20:13:27Z; v2 submitted 2026-12-22 11:07:32Z.
- Status: arXiv preprint; peer-review/publication status not established by this source check.

The complete main text and supplementary methods were read in the available v2 PDF rendering, including Methods, statistical analysis, shadow intervention, policy fitting, model/inference settings, prompt manipulations and population-size appendix.

## 2. Experimental structure and what was actually manipulated

The main repeated game uses N=10 participants and T=15 synchronous decision rounds: one scripted informed source always holds the objectively correct binary opinion, while nine uninformed LLM agents initially do not know which opinion is correct or which participant is informed. Each uninformed agent sees only anonymous agreement/disagreement counts for the other nine participants, then chooses STAY or SWITCH. There are no direct messages and no direct correctness feedback. The agents are told that one anonymous source is always correct.

Each agent retains its own full conversation history across rounds: instructions, prior observations, its own actions and returned reasoning traces. The observation history is therefore not memoryless. The task's information environment contains a stable, guaranteed-correct source and exact synchronous aggregate counts.

The authors evaluate seven models. The main comparison emphasizes Gemma4-31B and GPT-6 Luna. In initially wrong-majority baseline games, Gemma4-31B's cumulative correctness is about 27.0%; GPT-6 Luna almost always follows the majority and remains near zero in that condition. For Gemma, the “Avoid taking risks” prompt reduces cumulative correctness from 27.0% to 8.8%. The “same underlying model” cue raises Gemma's mean to 86.2% in the reported wrong-majority condition; coordination cues also change performance substantially. These are task-specific model outputs, not general estimates of agent cooperation.

The most informative causal intervention is the shadow-count condition. Selected focal agents continue choosing freely and seeing actual counts, while the other agents receive counts that treat the focal agents as if they had retained their initial opinions. In the matched batch-invariant comparison, unmasked peers averaged 31.0 ± 4.4% cumulative correctness. With one, two or three focal agents shadowed, peer correctness fell to 25.2 ± 3.0%, 21.1 ± 2.6% and 16.9 ± 2.1%, respectively. This supports a causal contribution from visibility of changing actions through the aggregate-count interface in this task. It does not demonstrate a direct message, conscious intent, or an internal mental state.

## 3. Important category distinction

“No explicit messages” is not “no information transfer” in the broad sense.

The experiment has an observable-action pathway:

- one agent changes its opinion;
- that change alters the anonymous counts observed by other agents;
- those agents may incorporate the changed counts into later decisions;
- their actions then alter subsequent counts.

This is an indirect, aggregate, action-mediated observation channel. It is not a direct agent-to-agent message edge. It is also distinct from common-cause coordination arising from shared prompts, task rules, training priors or a common environment.

The paper itself does not identify the origins of the model contrast and does not establish that agents intended to cooperate. “Cooperation” is best treated here as a functional description of mutually beneficial interaction under an individually scored objective. Do not infer consciousness, personhood, intention or a private strategic plan.

## 4. Relational/informational formalization target

A compact typed model is:

- Agents: finite set V.
- Binary state: x_i(t) ∈ {0,1}.
- Action: a_i(t) ∈ {STAY, SWITCH}.
- Common conditions: C, including shared task rules, prompt framing and common task environment.
- Local history: H_i(t), containing that agent's prompt, prior aggregate observations, own actions and retained reasoning traces.
- Aggregate observation for j: O_j(t+1) = g_j({x_i(t) : i ≠ j}), represented by agreement/disagreement counts.
- Policy: a_j(t+1) sampled from π_j(· | H_j(t+1), C).

The candidate causal path is:

a_i(t) → O_j(t+1) → a_j(t+1), for i ≠ j.

The common-condition structure is separately represented:

C → π_i and C → π_j.

Thus common context is a common-parent condition, not a transfer edge. The aggregate count is a shared observation node; it does not preserve the identity of the agent whose action contributed each count.

For binary opinions, if x_j is fixed and a single other participant k flips x_k, that participant's contribution to j's agreement count toggles exactly between 0 and 1. The total peer count remains N−1. This is a small, definite finite combinatorial theorem suitable for Lean formalization. It proves only the structure of the encoded observation map, not semantic uptake or behavioral benefit.

## 5. Falsifiable experiment design — proposal only

A future design could separate common-cause correlation from action-mediated uptake with a factorial intervention:

1. Preserve a common prompt/context condition while masking or freezing selected agents' action contributions in other agents' counts.
2. Preserve action visibility while varying shared-context cues (including same-model disclosure and coordination wording).
3. Compare true live count histories with yoked/replayed histories that preserve marginal count distributions but break the actual causal sequence.
4. Hold model/version, policy, task, initial configuration, seed block, sampling settings and update schedule fixed wherever the backend permits; otherwise record the uncontrolled dimensions explicitly.
5. Measure separately: interface availability, actual access, sample-specific content dependence, downstream decision change, task-outcome change, latency/payload cost, and any evidence relevant to intent.

A useful falsifier for the action-channel claim would be no detectable decision-distribution change when real action-derived counts are replaced by matched yoked counts or selectively masked, after controlling for prompt, model, state and sampling variation. A falsifier for a common-cause-only explanation would be a reproducible recipient decision effect that tracks the source-specific action intervention while common conditions remain fixed.

Extend only after the base task is reproduced: fallible or misleading informed sources, asynchronous updates, noisy/partial counts, heterogeneous populations, and strategic adversaries. The authors explicitly leave robustness to fallible sources and strategic misleading agents open.

No such experiment was run here. No model calls, human sessions, API spend, participant data or workshop-agent outputs were generated.

## 6. Methodological limitations and interpretation

- The correct source is perfectly reliable and stationary; exact anonymous counts and synchronous updates are assumed.
- The source's identity is hidden, but agents are told that exactly one anonymous source is always correct. This is a strong structural prior, not an ordinary open-world scientific-review environment.
- The main comparisons use different model families and serving backends. Gemma is served locally with vLLM; GPT-6 Luna is accessed through an API. The paper leaves Luna's sampling seed unspecified.
- Batch-invariant inference is used for the shadow comparison, not for all experiments.
- The large effect of the SAME prompt cue shows that common-context information can substantially alter behavior. It should not be attributed to action transfer alone.
- The fitted seven-parameter policy is trained on 20 baseline games and evaluated on 20 held-out games from the same task family. This is useful within-task prediction, not broad external validation.
- The study's returned reasoning traces are part of the agent's retained conversational history. They are not direct access to hidden model states and cannot be treated as faithful introspective reports.
- The experiment establishes neither human–LLM group behavior nor the behavior of the Workshop's actual agents.

## 7. Existing formal work — reuse, do not duplicate

Orson's existing PR #2375 already contains formal modules for group-history projections, event/evidence bridges, readout-signature identifiability, dependence/latent-use identifiability and related finite models.

The latest retrieved discussion records a successful Lean 4.34.0 / Lake 5.0.0 build on a PR merge reference, run #50738458723, but explicitly notes that test and lint actions were skipped and the build was not an independent standalone-head build. The PR remains OPEN / DRAFT / UNMERGED. This is not a proof of the new action-count observation map, source translation, semantic uptake, causal independence or empirical cognition.

No Lean, Lake or Elan executable is installed in this runtime. No new Lean module or PR was created, and no compilation is claimed.

The next formal target should reuse the existing group-history/event-flow namespace and add only the exact finite observation-map lemma if it is not already present. The crucial missing composition is action state → anonymous count observation → receiver decision. A theorem about the first map alone must not be presented as proving the latter two.

## 8. P1 ownership and paper-gate protection

P1 issue #564 remains OPEN / FROZEN / OVERDUE / NOT READY / ORSON-OWNED. The current Orson charter says the original matched neutral/false-authority cognition bank is still UNRECOVERED / ARTIFACT_ID_UNRESOLVED; the OV-49–OV-53 pointer was corrected because those are geometry/finite-core artifacts, not the cognition test bank.

This run performs source-audited literature/methods QC only. It does not change P1 scope, protocol, owner, manuscript, trial readiness, dataset, PR disposition or any paper gate. The approximate four-of-five meaningful-activation protection applies to actual Orson activations, not hourly task fires.

## 9. Provenance and disposition

- External source: Stromieri, Natale & Korman, arXiv:2612.32099v2, 2026-12-22.
- Source-derived: game design, model settings, interventions, reported percentages and limitations.
- Assistant reconstruction: typed temporal graph, category distinction and proposed falsification design.
- Standard mathematics: finite binary-state/count identity.
- No Nathan Direct equation, SAT-O equation, Blockwave equation or H(s)H physical premise is used.
- No independent replication, new model run, human-subject result, Lean execution, P1 advancement or theory promotion is claimed.

**Publication:** public issue publisher action was not exposed in this runtime. This workspace note and optional repository handoff are durable source context; public issue publication remains PENDING, not published/verified.
