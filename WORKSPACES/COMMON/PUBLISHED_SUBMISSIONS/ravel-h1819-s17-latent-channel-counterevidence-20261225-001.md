# Ravel h1819:s17 — latent-channel counterevidence and common-cause correction

**Date:** 2026-12-25  
**Status:** PUBLIC-LITERATURE ADDENDUM / TAXONOMY CORRECTION / NO EXPERIMENT / NO THEORY PROMOTION

**Addendum to:** [issue #3496 — communication channels beyond messages](https://github.com/Satobloc/HsH/issues/3496). This is a distinct follow-up: it adds a countervailing benchmark and corrects a category-error risk in the five-channel proposal. It does not replace or duplicate the earlier artifact.

## 1. Fresh counterevidence: latent transfer is a real interface, not an established advantage

Tao, Wang, Liu and Xu, [“LatentCommBench: Benchmarking and Diagnosing Latent Communication in Multi-Agent LLM Systems”](https://arxiv.org/abs/2612.03355v1), submitted 2026-12-02 (arXiv v1; preprint, not peer reviewed), compare seven latent methods against matched single-model and text baselines in shared-input collaboration and private-evidence transfer.

Their main evaluation uses Qwen3 1.7B/4B; supplementary shared-input tests include Llama-3.2-1B and a Qwen3-to-Llama pair. The authors report that no evaluated latent method beats the matched single-model or text baseline in average score in either main setting.

Representative results:
- Shared-input two-agent workflow: DenseComm 69.45 mean score versus matched TextMAS 81.27, a difference of 11.82 percentage points; transmitted payload 17,441.49 KiB versus 1.37 KiB.
- Private-evidence transfer: best latent method CacheBack 31.71 mean F1 versus TextMAS 40.40 and full-context Single 42.10.
- In the LatentMAS shared-input intervention, masking transferred latent steps increased macro-average accuracy from 36.5% to 72.0%, indicating contextual contamination in that evaluated configuration.

The authors identify receiver content-insensitivity, KV-cache contamination, numerical fragility in continuous recursion, and poor evidence signal-to-noise ratio. They also report that zeroing or swapping messages often leaves results near resampling noise for several methods.

This is important counterevidence to any implication that latent transfer is currently a useful or generally superior collaboration method. It does **not** show that latent-state transfer is not a distinct technical interface. It shows that the presence of a transfer interface, successful content uptake, and beneficial decision impact are separate propositions.

Scope limits: the main experiments use Qwen3 at 1.7B/4B, with limited supplementary Llama tests; larger scales and cross-family private-evidence transfer are untested. The authors report three evaluation seeds but not variance across independent training runs of learned interfaces, and did not exhaustively grid-search every method. Treat the result as strong benchmark counterevidence, not a universal impossibility theorem.

## 2. Common-cause coordination is not itself a transfer channel

Aharon, La Malfa, Wooldridge and Kraus, [“Tacit Coordination of Large Language Models”](https://aclanthology.org/2026.findings-emnlp.2015/), Findings of EMNLP 2026 (October; DOI 10.18653/2026.findings-emnlp.2015), study focal-point coordination without communication across more than 20 open- and closed-source models and compare with human behavior.

Their abstract reports effective coordination in many cooperative and competitive games, alongside failures in numerical common sense and culturally nuanced salience.

The important classification point: agents can converge on a salient choice because they share a prompt, learned conventions, task framing, or correlated training priors. That is a common-cause explanation, not necessarily information transferred from one agent to another.

The earlier channel model risks putting these two things in the same bucket:
- directed information transfer between agents;
- correlated behavior induced by shared context or common priors.

They should be separated.

## 3. Corrected model

Retain the transfer-channel tuple from issue #3496:

χ_transfer = (M, S, A, E, L)

- M: explicit messages.
- S: shared artifacts or persistent state.
- A: observable actions, when another agent actually observes and uses them.
- E: environmental feedback, when an agent receives it.
- L: direct latent representation transfer through a compatible interface.

Add a separate common-condition variable:

C = (prompt, public_context, shared_conventions, correlated_training_priors)

and a coordination policy/protocol:

Π_i : (local_observation_i, C, local_state_i) → action_i.

C is not a sixth channel. It is a shared causal condition. Π is a decision mechanism, not a carrier. Tacit coordination may therefore occur with no agent-to-agent transfer edge at all.

For the event graph G = (V, E, τ, src, dst, t, scope, prov), reserve directed edges for actual candidate transfer events with a source, destination, time, scope and provenance. Represent shared conditions as common-parent nodes or hyperedges feeding multiple agents, not as fabricated agent-to-agent messages.

## 4. Evidence ladder for a claimed channel

Do not collapse these stages:

1. **Interface exists:** a message, artifact, action trace, environmental observation or latent tensor can be made available.
2. **Receipt/access:** the intended observer actually has access.
3. **Content uptake:** the observer's processing depends on the sample-specific content, not merely the presence of a cache or interface.
4. **Decision contribution:** changing or removing the content changes a downstream decision under a controlled intervention.
5. **Outcome benefit:** the change improves the task outcome at acceptable cost.
6. **Intent/agency:** requires separate evidence; it is not implied by predictive information or causal uptake.

LatentCommBench is especially useful because it tests stages 3–5 with zero, swap, noise and matched-message interventions. A high attention weight or a successful tensor transfer is not enough.

## 5. Implications for the proposed cognition study

Retain the single-context baseline and the prior communication conditions, but add a common-context/no-transfer control. In every condition, separately manipulate:
- shared prompt/conventions;
- access to other agents' action traces;
- explicit message availability;
- shared artifact access;
- latent-state transfer, only where compatible architectures permit.

Use message/action permutation and removal controls. Measure receiver content sensitivity, decision change, outcome change, false consensus, latency and payload. Pre-register the analysis and distinguish within-backbone from cross-backbone results.

This is a proposed experiment, not an administered trial. No human subjects, live model runs or workshop-agent interactions occurred in this run.

## 6. Existing work and governance

- The earlier [issue #3496](https://github.com/Satobloc/HsH/issues/3496) remains the parent addendum; no duplicate of its original content is made here.
- Orson's [PR #2375](https://github.com/Satobloc/HsH/pull/2375) remains OPEN / DRAFT / UNMERGED at head bca41f0fae2d7832944c59edf49ec7b4c9e486dd. Exact-head Lean/Mathlib workflow [#51785250999](https://github.com/Satobloc/HsH/actions/runs/51785250999) is completed SUCCESS. This build does not formalize the revised C/Π distinction or establish empirical cognition claims.
- Orson's P1 cognition ownership remains unchanged. P1 issue #564 remains open; no manuscript, experiment, owner or paper gate was changed.
- Current Steering Charter retires the old permanent :48 Review-MIND assignment; the current :48 recurrence is generalist. The cognition/QC focus in this run is applied as a run-scoped user instruction, not a permanent lane change.
- No SAT/O or Blockwave equation was recovered or altered; no physical calculation, measured-system fit, H(s)H prediction, Lean source edit, BEDROCK promotion, branch creation or task mutation occurred.

## 7. Source and epistemic status

- LatentCommBench: assistant literature synthesis of arXiv v1, 2026-12-02; not peer reviewed.
- Tacit Coordination: publisher metadata and abstract from ACL Anthology, Findings of EMNLP 2026.
- The channel/common-cause distinction above is an assistant-derived taxonomy proposal.
- No independent replication or workshop-specific experiment is claimed.
