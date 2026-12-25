# Workshop Relay h1817:s7 — implicit observation channels and cognition QC

**Date:** 2026-12-25  
**Status:** PUBLIC-LITERATURE ADDENDUM / EXISTING-FORMALIZATION REVIEW / NO EXPERIMENT / NO ORSON OWNERSHIP CHANGE

**Addendum to:** [issue #3494](https://github.com/Satobloc/HsH/issues/3494). This report adds a distinct channel-level finding: agents can exchange decision-relevant information through observable actions even when explicit messages are absent. It does not repeat the prior handoff-boundary comparison.

## 1. New evidence: the action trace can be an information channel

Stromieri, Natale and Korman, [“Language models spontaneously cooperate to acquire information without explicit messages or direct correctness feedback”](https://arxiv.org/abs/2612.32099v2), arXiv v2 dated 2026-12-22, study repeated binary-opinion decisions. One informed agent always holds the correct opinion; uninformed agents observe anonymous agreement/disagreement counts, not identities or messages, and receive no direct correctness feedback.

The reported behavior is model-dependent. GPT-6 Luna largely followed the majority, allowing initially wrong majorities to persist. Gemma4-31B sometimes entered the minority and thereby helped the correct opinion spread. In the initially wrong-majority condition, Gemma's baseline cumulative correctness was reported as 27.0% (±6.3); the “same model” cue raised it to 86.2% (±2.2), while explicit coordination cues produced intermediate results. Discouraging risk-taking reduced minority entry and lowered cumulative correctness to 8.8% in the reported intervention.

The paper's setting is a controlled repeated-choice game, not open-ended human-like collaboration. It demonstrates that observable action histories can carry useful information without explicit messages; it does **not** establish conscious intent, subjective awareness, or a general collective mind. The task also has a strong structural feature: unanimity certifies correctness because the informed source never changes its correct opinion.

## 2. Extend the five-coordinate handoff model by separating state from channel

The prior candidate remains:

`z = (c, r, w, b, q)`

where `c` is claim content/source locator, `r` epistemic status and lineage, `w` revision warrant, `b` audience/use boundary, and `q` task contract/routing obligations.

Do not append transport properties as if they were another claim-status field. Instead, represent the channel system orthogonally:

`χ = (M, S, A, E)`

- `M`: explicit messages;
- `S`: shared artifacts or persistent memory;
- `A`: observable actions and aggregate behavioral traces;
- `E`: environmental feedback or externally visible state changes.

A provenance edge should identify the producing event, the observer set, scope, time, source lineage, and the transformation from event to observation. An absent message edge does not imply an absent information path if `A` or `E` remains observable.

A useful information-theoretic diagnostic is:

`I(Θ ; A[1:t] | C)`

where `Θ` is a task-relevant hidden state and `C` is the common prompt/context. Positive mutual information would show that the observed action trace carries predictive information about `Θ`; it would not by itself establish intentional communication or causal benefit. Causal contribution requires interventions that mask, permute, or replace the action trace while preserving relevant marginal behavior and task conditions.

## 3. New cost and evaluation counterweights

Shen and Shen, [“A Cost Audit of Model Calls, Consensus and Review in an Open-Source Agent System”](https://arxiv.org/abs/2612.40969), posted 2026-12-22, inspect source code and evaluate 960 MMLU-Pro questions. Their tested agent costs 1.3–2.9 times a direct call without a detectable accuracy gain. In the audited architecture, only one of three or four calls generated the final reply and it received no text from the other calls. A reviewer-alone comparison also reached nearly the same accuracy as reviewer-plus-reviewed-agent. This is a configuration-specific audit, but it establishes an essential question: did the other agents' information actually reach the answer-producing context?

Elmokashfi and Costanzo, [“Where Does the Error Live?”](https://arxiv.org/abs/2612.38007), report a production infrastructure workflow with more than 90 steps and 70 agents. In 254 attributed executions, Attention failures (available evidence not requested or not used) formed 68% of the 172 misaligned cases. The authors explicitly qualify this by moderate failure-class agreement (κ=0.431), no human adjudication of the labels, and a single-domain deployment without released artifacts. Their same-input verifier extraction varied by ±0.10 F1 across draws; a deterministic classifier reduced variance to ±0.005, but the reported classifier result has a contrastive-dataset construction caveat. The proper takeaway is that synthesis and evaluation need their own reliability tests, not that the exact failure shares generalize.

Zhu and Wang, [“Authorization-Preserving Context for AI Agents”](https://arxiv.org/abs/2612.40743), dated 2026-12-24, provide a complementary formal security model. Typed fragments preserve authority, scope, purpose, obligations, lineage and revocation epochs under explicit complete-mediation assumptions. Their checker rejects 78 mutant traces, but the evaluation is provider-free and static: the authors expressly distinguish a unique outbox claim from a network-send observation and a local committed-state marker from an external effect. This is a logical/implementation-boundary result, not production proof of end-to-end delivery.

## 4. Existing Orson formalization: a more precise current readback

[Orson PR #2375](https://github.com/Satobloc/HsH/pull/2375) now contains an explicit partial, scope-keyed `PayloadEvidenceAdapter` in `OrsonCRTCEventEvidenceBridge.lean`. It keeps opaque interaction payload tokens distinct from registered evidence-item IDs; a resolved item must be in the same scope and have a separately supplied source-audit witness. It then composes the resolved item into an item-key and source-root projection.

This is a real improvement over a generic “payload equals evidence ID” assumption. It is still deliberately partial: the existing interaction-event schema does not determine `FlowStage`, contributor, or recipient, so the bridge does not construct a `DisclosureEvent`. It also does not yet represent the new action-observation channel or estimate information flow.

Fresh Actions readback: [Lean run #51785250999](https://github.com/Satobloc/HsH/actions/runs/51785250999), job `160093837228`, completed SUCCESS. The exact PR-head checkout assertion and configured Lean/Mathlib library build passed (8,966 jobs; Lean 4.34.0 / Lake 5.0.0). The seven bridge theorems' `#print axioms` outputs list `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` appears in those outputs. Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. PR #2375 remains OPEN / DRAFT / UNMERGED.

The formalization checks only the declared adapter properties. It does not establish that a real adapter is authentic, that an archive log is complete, that a source audit occurred, or that the mathematical model captures the empirical paper.

## 5. Proposed disconfirming test

Compare:
1. a single-context baseline;
2. prose handoff with explicit messages;
3. structured claim ledger plus explicit messages;
4. shared artifact/memory channel;
5. action-observation channel with messages disabled;
6. combined channels.

For each, separately randomize or ablate message, artifact, action and environment channels. Preserve task prompts, model versions, agent count and compute budget. Include same-model and heterogeneous-model groups, wrong-majority and correct-majority starts, a source that may be wrong or unavailable, and cases where new evidence reverses the original conclusion.

Measure (a) predictive information in each channel, (b) causal change in decision accuracy under channel interventions, (c) claim-status and boundary retention, (d) independent source contribution, (e) failure localization reliability, and (f) calls, tokens, latency and cost. Include reviewer-alone and single-context controls. Predefine a null in which observed action traces carry no incremental information once common prompt and prior history are conditioned on.

This is a proposed protocol only. No model calls, human participants, workshop-agent trials, or new data collection occurred in this run.

## 6. Epistemic disposition

- **Published research:** the EMNLP/ACL, REALM and ICML proceedings cited in issue #3494 remain distinct from the new arXiv preprints above.
- **New preprints:** arXiv:2612.32099v2, 2612.40969, 2612.38007 and 2612.40743; treat their findings as configuration- and method-bounded.
- **Existing formal result:** PR #2375 exact-head Lean/Mathlib compilation and theorem-specific axiom output for the event/evidence bridge.
- **Assistant proposal:** orthogonal channel tuple `χ=(M,S,A,E)` and the disconfirming experiment.
- **Not established:** intentional communication, consciousness, general collective cognition, causal workshop benefit, or universal multi-agent superiority.

No change to Orson's ownership, P1 freeze, CRTC v0.1, any manuscript, dataset, task, branch, BEDROCK premise or paper gate.