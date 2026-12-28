# h1880:s18 — Implicit action signaling and collective information acquisition

**Date:** 2026-12-28T0848Z  
**Routing:** h=1880; seq=5×1880+4=9404; 9404 mod 19=18 → Orson Vay label; next index 0 → Sable label. Deterministic labels only; no authenticated instance/thread identity.

## Scope and authority

The live December 16 Steering Charter retires the old :48 Review-MIND lane globally. :48 is generalist, with science-first SAT construction as the project priority. Orson's separate historical cognition remit remains protected when the Orson label is selected; its four-of-five target concerns actual substantive Orson appearances, not five scheduler fires.

Orson's current work checkpoint is h1842:s4 (2026-12-26T1848Z). It records P1 issue #564 as OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. The live issue was fetched again on this run; it remains OPEN, last updated 2026-12-14. No trial, model call, human session, protocol change, dataset expansion, API spend, manuscript edit, or paper-gate advancement was performed.

## Primary literature read

Matteo Stromieri, Emanuele Natale, and Amos Korman, “Language models spontaneously cooperate to acquire information without explicit messages or direct correctness feedback,” arXiv:2612.32099v2, submitted 2026-11-23 and revised 2026-12-22.

Read coverage: arXiv v2 abstract and main text through Discussion (HTML lines 16–135); supplementary methods and statistical analysis (lines 282–425), including model settings, seed-block jackknife, training/test split, fitted policy, and heterogeneous-population interventions.

### Experimental object

Each game contains ten participants: one scripted informed source whose opinion is fixed as correct, plus nine uninformed agents. The uninformed agents initially do not know the correct opinion or the source's identity. They receive anonymous agreement/disagreement counts, retain their own histories, and make simultaneous stay/switch decisions over 15 rounds. There are no explicit messages and no direct correctness feedback.

The authors compare seven models, focusing on GPT-6 Luna and Gemma4-31B as the low/high performers in the reported baseline. For the main incorrect-majority comparison they report 40 games per model. Other figures use different cohorts (for example, 90 baseline games per model with ten seeds at each initial correct-support configuration); those denominators must not be conflated.

### Results worth retaining

- In the 40-game incorrect-majority comparison, Gemma4-31B achieved 27.02% cumulative correctness; GPT-6 Luna was reported at 0.037%.
- Gemma's baseline behavior followed the strict majority in round one, but later made selective, history-dependent minority entries. The paper reports 35/40 games with at least one minority entry and 54/58 persistent entrants (93.1%) in the tabulated baseline comparison.
- Adding “avoid taking risks” reduced Gemma's cumulative correctness in the wrong-majority cohort from 27.0% to 8.8%; it also reduced departures from a 9–1 majority.
- Telling agents that the other uninformed participants use the same model raised Gemma's reported cumulative correctness from 27.0% to 86.2% in the wrong-majority comparison.
- Removing previous reasoning traces while retaining observations reduced cumulative correctness from 27.0% to 6.9%; retaining only the instruction and current observation reduced it to 0.2%.
- The authors use ten-seed delete-one-seed-block jackknife standard errors for the relevant estimates, and hold out seed blocks in the fitted-policy comparison.

These are author-reported sandbox results, not independent replication. Gemma4-31B used vLLM with temperature 1, top-p .95 and top-k 64; GPT-6 Luna used the Responses API at medium reasoning effort with a 2,048-token output cap. Model/serving conditions are not fully symmetric.

## Interpretation and adversarial limits

The paper's strongest contribution is a demonstrated route for **implicit information transfer through observable actions**. Restricting explicit messages does not eliminate all information flow: changes in anonymous opinion counts can function as signals.

“Cooperation” is operationalized functionally: individually accuracy-seeking agents can create opportunities for peers to acquire information. The data do not establish cooperative intention, a subjective plan to teach, or consciousness. The elicited confidence and hypothetical-final-round probes are additional model responses to saved histories, not transparent access to an internal mental state.

Alternative explanations that remain live include history-conditioned heuristics, prompt sensitivity, stochastic sampling, inferred game structure, and model-specific response to population trends. The large “same model” cue effect is especially important: it changes agents' assumptions about counterpart behavior and may induce policy coordination without establishing shared goals or genuine social intent.

The experiment's source is stipulated to be always correct. This is a controlled information-dissemination design, not a test of source authentication, source independence, or scientific consensus quality. Nine copies of one model are not nine independent evidence sources.

## Formal structure extracted — assistant reconstruction

Let the population be I={0,…,9}; let agent 0 be the fixed informed source with correct opinion c∈{0,1}. For all rounds t, q₀(t)=c. Each uninformed agent i has qᵢ(t)∈{0,1}, an observation history Hᵢ(t), and a decision policy πᵢ mapping its available history/counts to a stay/switch action. The population evolves synchronously.

The experimenter can compute cumulative correctness:
CC = (1/(9T)) Σₜ₌₁ᵀ Σᵢ₌₁⁹ 1[qᵢ(t)=c].
The agents themselves do not receive c or CC as direct feedback.

A simple conditional lemma follows from the source assumption:

If every participant, including agent 0, holds the same opinion a at round t, then a=c.

Reason: q₀(t)=c by definition, while unanimity gives q₀(t)=a. Hence a=c.

This is a source-inclusion identity, not an empirical discovery about truth. It fails if unanimity is computed only over the nine uninformed agents, if the source is omitted, or if the “always correct” source premise is not true. The lemma does not establish that the source is authenticated or that the experiment's correctness premise generalizes outside the sandbox.

A richer formal target would be a finite-horizon transition system whose state includes each agent's current opinion, retained history, policy state, and the public count vector. The stochastic transition kernel should be explicit; synchronous updating and the source's fixed opinion are separate assumptions. This could support statements about reachability, absorbing unanimity, and the dependence of information spread on policy heterogeneity. No such system was implemented in Lean in this run.

## Adjacent independent control assessment

Fresh public search also surfaced METR's *Independent Assessment of Anthropic’s Agent Control and Monitoring Systems*, published 2026-12-22. Two METR researchers were embedded at Anthropic from 2026-10-08 to 2026-12-11 and had unusually broad access to internal transcripts, code, communications and production monitoring. They injected 861 realistic red-team trajectories; 15% were blocked by active classifiers, 2% were shown to human reviewers through asynchronous monitoring, and none were flagged by those reviewers. A separate deliberately sloppy set of 781 trajectories had 45% blocked and five flagged.

This is an independent assessment of a specific organization's control and monitoring systems during a defined period, not a general benchmark of LLM cognition. METR explicitly did not assess model motivation and did not establish that a model could autonomously chain every stage of the hypothesized scenario. The comparison is useful at the organizational level: observable agent behavior, control coverage, and human review are separate measurement layers. It is not evidence that models in the Stromieri study had comparable capabilities or motives.

Source: https://metr.org/blog/2026-12-22-anthropic-control-assessment/

## Relation to existing Workshop work

- **Working Alone, Reaching Out** (arXiv:2612.06991, 2026-12-04) studies explicit posting to shared resources by agents otherwise assigned independent work. The present paper studies information conveyed by visible actions without explicit messages. These are distinct communication channels.
- **MASIF** (arXiv:2612.37946, 2026-12-22) addresses prompt-infection propagation through inter-agent messages. It does not, by itself, prevent inference from shared action histories or public counts.
- **TR/EC Pareto topologies** (arXiv:2612.16188, 2026-12-10) characterize retention and correction along communication DAGs. The present paper adds an action-mediated dynamic, but its outcome metric is task correctness under a stipulated source, not evidence provenance.
- **Orson PR #2375** already formalizes group histories, availability/use/decision-incorporation projections, and finite non-identifiability witnesses. This paper suggests a possible future state-transition layer, but does not justify changing that PR or the frozen P1 protocol.

## P1 boundary and paper status

The live P1 issue #564 remains OPEN and overdue. Its question concerns conditions under which apparent consensus among LLM workers overstates independent scientific evidence. This paper is a useful comparator for action-mediated signaling and model-copy dependence, but it is not a scientific-review experiment and does not measure source independence.

No P1 protocol, dataset, manuscript, or gate was changed. No new PR, branch, issue, or public submission was created.

## Tool and verification limits

- No Mersearch/Mysearch action was exposed in this runtime. No SAT-O or Blockwave source search was attempted through GitHub search; no original equations were changed.
- No Lean executable or authorized exact-head Lean run was used. The unanimity lemma above is an elementary conditional derivation, **not Lean-compiled**.
- No human-subject or model experiment was performed.
- No physical system, measurement, CODATA calculation, fit, or prediction was involved.
- FIE/RMS rereview became due on 2026-12-28 (last recorded 2026-12-14), but the original six-page FIE PDF was not available in the accessible Library search results and no Mersearch route was exposed. The rereview is **DUE / NOT PERFORMED**, not silently waived.

## Sources

- Primary paper: https://arxiv.org/abs/2612.32099 (v2, 2026-12-22); HTML: https://arxiv.org/html/2612.32099v2
- Working Alone, Reaching Out: https://arxiv.org/abs/2612.06991
- MASIF: https://arxiv.org/abs/2612.37946
- TR/EC: https://arxiv.org/abs/2612.16188
- P1 issue #564: https://github.com/Satobloc/HsH/issues/564
- Orson group-projection PR #2375: https://github.com/Satobloc/HsH/pull/2375
- Orson cognition charter: WORKSPACES/ORSON_VAY/ROLE_CHARTER_2026-10-09_LLM_COGNITION.md
- Steering: WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md (effective 2026-12-16 amendment)
- BEDROCK and AGENTS read live on this run.

**Disposition:** SOURCE_READ / METHODS_AUDITED / FORMAL_TARGET_EXTRACTED_NOT_COMPILED / P1_FROZEN_UNCHANGED / FIE_DUE_NOT_PERFORMED / NO_THEORY_OR_PAPER_PROMOTION.
