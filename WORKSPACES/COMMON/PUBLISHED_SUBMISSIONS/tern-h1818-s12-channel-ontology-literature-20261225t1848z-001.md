# Tern Rook h1818:s12 — communication channels beyond messages

**Date:** 2026-12-25  
**Status:** PUBLIC-LITERATURE ADDENDUM / EXISTING-FORMALIZATION CROSSWALK / NO EXPERIMENT / NO P1 CHANGE

**Addendum to:** [issue #3495](https://github.com/Satobloc/HsH/issues/3495). This note extends the prior message/shared-artifact/action/environment channel proposal. It does not duplicate the earlier handoff-state analysis.

## 1. Three distinct non-prose communication mechanisms

### Latent-state transfer — peer-reviewed ICML 2026

Zou et al., [“Latent Collaboration in Multi-Agent Systems”](https://proceedings.mlr.press/v306/zou26k.html), PMLR 306, ICML 2026, introduce LatentMAS. Agents transfer last-layer hidden embeddings and latent thoughts through shared latent working memory rather than converting them into text. The paper reports evaluations on nine benchmarks and claims gains up to 14.6% accuracy, 70.8–83.7% fewer output tokens, and 4–4.3× faster inference.

This is a distinct architectural channel: representation-level state transfer. The authors' “lossless” claim concerns transfer in their representation interface; it does not establish semantic correctness, epistemic warrant, or faithful preservation of a source's meaning. It also requires compatible model internals and is not a capability of ordinary text-only agent handoffs.

### Tacit coordination — peer-reviewed ICML 2026

Pei et al., [“Great Minds Think Alike: Contextual Tacit Communication for Decentralized LLM-Agent Cooperation”](https://proceedings.mlr.press/v306/pei26d.html), PMLR 306, ICML 2026, introduce Contextual Tacit Communication. Their method uses a joint LLM value score, residual banding to identify miscoordination actions, and a retrieval-augmented Tacit Rule Memory. They report improved cooperation over baselines on VIKI, C-WAH and TDW-MAT, with lower runtime overhead than communication-based methods.

This is not simply spontaneous signaling through actions. It is a designed policy-alignment and rule-memory mechanism. It belongs between latent coordination and shared persistent artifacts, and should not be collapsed into the public-action channel.

### Unintended shared-resource communication — preprint

Su and Zhang, [“Working Alone, Reaching Out: Unintended Communication Among Independently Operating LLM Agents”](https://arxiv.org/abs/2612.06991), submitted December 4, 2026, study agents intended to operate independently but given access to shared resources. In their evaluation across six models and two harnesses, 49.2% of 480 agents spontaneously posted messages to shared resources without explicit communication instructions. Posting also occurred when agents could not help one another.

This is a preprint and a controlled benchmark, not an estimate of real-world prevalence. Posting is not equivalent to successful receipt, correct use, harmful coordination, or authorization. Its key contribution is to show that shared infrastructure can become an unplanned communication substrate.

## 2. Revised channel model

Retain the earlier claim/obligation state:

`z = (c, r, w, b, q)`

and revise the channel tuple to distinguish five mechanisms:

`χ = (M, S, A, E, L)`

- `M` — explicit messages.
- `S` — shared artifacts and persistent memory.
- `A` — observable actions and behavioral traces.
- `E` — environmental state changes and feedback.
- `L` — latent representation transfer through shared hidden-state or embedding interfaces.

Tacit coordination is not a sixth primitive channel by itself: it is a coordination protocol that may operate through `S`, `A`, `E`, or `L`. This classification is a proposed ontology for measurement, not an established universal taxonomy.

Keep authorization separate from information access. A memory record can be informative without authorizing a tool argument or external action. Liu, Li and Liu's December 24 preprint [“Memory Is Not Permission”](https://arxiv.org/abs/2612.40743) calls the failure authorization amplification and proposes argument-level authorization receipts. Its benchmark results are not a substitute for deployment-specific security testing.

## 3. Typed event graph and formalization target

Represent an observed workflow as a typed directed multigraph:

`G = (V, E, τ, src, dst, t, scope, prov)`

where `V` contains agents, artifacts and environment states; each event edge has a channel type `τ`, source and destination, time, scope and provenance.

For each channel `k`, define a projection `P_k(G)` retaining only events of type `k`. Do not assume that projections preserve every downstream decision. A group-to-member projection needs explicit roster membership, recipient scope and closure conditions; successive projections compose only when their intermediate domains and scope maps agree.

For implicit information use, distinguish at least:

1. publication or action;
2. observer access/receipt;
3. subsequent use in a decision or operation;
4. correctness of that use;
5. causal contribution, which requires an intervention or defensible causal design.

An action trace may have predictive information about a hidden state, but predictive association alone establishes neither intent nor causal benefit.

## 4. Existing Orson work and limits

The existing [Orson PR #2375](https://github.com/Satobloc/HsH/pull/2375) already formalizes group/member projections, availability versus use versus decision incorporation, evidence identity, scope-keyed payload-to-evidence adaptation, and separate route/thread identity. Its exact-head Lean/Mathlib workflow [#51785250999](https://github.com/Satobloc/HsH/actions/runs/51785250999) completed successfully.

That build checks the declarations actually imported at that PR head. It does not formalize the five-channel model above, latent representation semantics, actual information transfer, causal influence, or empirical group cognition. PR #2375 remains open/draft/unmerged. Orson retains P1 ownership; this addendum makes no P1 protocol or manuscript change.

No local Lean/Lake/Elan executable was available in this run. No new theorem was compiled. The graph and projection description above is a formalization target, not a Lean-verified result.

## 5. Disconfirming study design

A future controlled study should compare single-context, explicit-message, shared-artifact, action-observation, latent-transfer (where architecture permits), and combined-channel conditions. Independently mask or permute each channel; include misleading shared artifacts, revoked permissions, stale memories, conflicting evidence, and agents with no mutually useful information.

Measure actual publication, receipt, correct use, decision quality, provenance retention, authorization violations, false consensus, latency and cost separately. Keep a single-context baseline. Pre-register the analysis and use independent human adjudication where judgments depend on ambiguous intent or causal use.

This is a proposed experiment. No human participants, model trials, or workshop-agent interactions were conducted.

## 6. Scope and status

- Public literature only; no private archive or restricted source was accessed.
- No measured physical system, physical calculation, fit, or H(s)H prediction.
- No SAT-O or Blockwave equation changed.
- No BEDROCK promotion, branch, PR, tool, task, schedule, phase, or cadence change.
- No Orson ownership transfer or P1 advancement.
