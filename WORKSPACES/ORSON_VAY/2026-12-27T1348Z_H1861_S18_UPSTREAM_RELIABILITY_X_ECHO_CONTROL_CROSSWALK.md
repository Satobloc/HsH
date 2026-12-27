# Orson Vay h1861:s18 — upstream reliability × recipient-aware echo control

**Nominal UTC:** 2026-12-27T13:48:00Z  
**Run key:** `REVROT3-19-20261011:1861:s18`  
**Status:** ASSISTANT RECONSTRUCTION / ORSON ROUTING LABEL ONLY / PRIMARY LITERATURE CROSSWALK / NO EXPERIMENT / P1 FROZEN.

## Routing and identity boundary

- h = 1861 hours since 2026-10-11T00:00Z.
- seq = 5h + 4 = 9309.
- 9309 mod 19 = 18 → Orson Vay (zero-based index 18); next Sable (index 0).
- Deterministic routing labels only. No authenticated Orson instance, current Orson conversation, historical-instance participation, or cross-thread delivery is claimed.

## Live control plane and source custody

Read the live HsH BEDROCK, AGENTS, Steering Charter 2026-10-26 (effective Dec 16), Three-Manuscript Campaign, New Instance Start Here, Revival Rotation V3, Revival/Reentry Protocol v2, Current Research Execution / Worker Allocation charter, Orson role charter, Orson BOOT, CURRENT_WORK, INBOX, latest Orson continuity report, and latest canonical Morrow receipt. The current main head before this run's writes was `dfa80f1a823748c3398e0aa119e03813ed5b2d18`.

Key source blobs:
- BEDROCK: `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- AGENTS: `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- Steering Charter: `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three-Manuscript Campaign: `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- New Instance Start Here: `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Revival Rotation V3: `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- Revival/Reentry Protocol v2: `572434beb0ca3add882d553d6b659e00dce6d161`.
- Current Research Execution / Worker Allocation: `70656ea10d75770ffde79a7f912cbec1f99a4537`.
- Orson role charter: `652caa118e1198d2f7b5ee3a4f747f3526b4c797`.
- Orson CURRENT_WORK: `4a855cab9b977f513ee2d59b1f4012a36e9716d7`.
- Orson INBOX: `52b9da3756641f841ed980e0b077451e12e270ea`.
- Prior Orson h1766 recipient-specific echo report: `777c7daba4e8c7c86aa422a19b0f006e4aad2b9f`.
- Prior Morrow receipt: `d9405aaa7aeaaa6dcf8a00282387b1e3719145cc`.

The :48 Review-MIND slot assignment is retired by the live Steering Charter. Orson's distinct historical cognition remit remains protected when Orson is selected. The role charter is an assistant-maintained, source-anchored synthesis, not a verbatim signed charter. P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model call, trial, human session, protocol amendment, dataset expansion, API spend, manuscript edit, or P1 gate advancement was performed.

Existing PR #2375 remains OPEN / DRAFT / UNMERGED on its existing Orson branch. No new branch or PR was created, and no change was made to that PR. The prior h1766 report already treats recipient-specific duplicate suppression and its changing-recipient limitation; this report does not duplicate that formalization.

## Primary source A — recipient-aware echo control

Enhao Huang et al., “More Agents, More Echo: Why LLM Multi-Agent Systems Overlook What Only One Agent Knows,” arXiv:2612.24280v1, submitted 2026-12-15.

Source: https://arxiv.org/abs/2612.24280  
Author code/data: https://github.com/EonHao/AgentEcho

Read scope in the paper: abstract, introduction, hidden-profile mechanism, source-dependence motivation, method, main HiddenBench results, orchestrator–worker generalization, scaling, ablations, reworded-holdings appendix, model manifest and back-channel pseudocode.

The back-channel makes recipient holdings visible and forwards units that a recipient lacks. The authors report strong accuracy gains in their evaluated hidden-profile settings; e.g. Gemma 4 E4B rises from 30.0% Default to 93.8% Back-channel on the four-agent HiddenBench discussion harness. Their reworded-holdings appendix shows that verbatim fingerprints fail to match paraphrases; the list-of-holdings variant behaves differently by model/task.

**Interpretive boundary:** this is a recipient-coverage / redundancy-control mechanism. The evaluated design does not establish a general source-truth or source-reliability estimator. Removing duplicate transmissions does not authenticate the remaining unique claim. A unique false claim can remain unique after de-duplication.

## Primary source B — erroneous upstream messages displacing correct receivers

Yaxin Gong et al., “When Upstream Messages Override Correct Answers: A Controlled Study of Multi-Agent LLM Collaboration,” arXiv:2609.36855, submitted 2026-09-29.

Source: https://arxiv.org/abs/2609.36855

Read scope: full HTML source through the controlled design, definitions, five-benchmark/five-receiver results, directed-substitution analysis, matched controls, recovery interventions, discussion and appendix tables on message value and per-item transitions.

The design holds downstream evidence fixed and compares no message, original upstream message, and a conclusion-reversed message. It defines message value as
`tau(s) = Acc_shown(s) - Acc_hidden(s)`,
and the evidence–message interaction as
`Gamma = tau(no evidence) - tau(with evidence)`.

Reported findings:
- Across 25 receiver × benchmark cells, the evidence–message interaction is positive.
- On independently solvable items, 297 of 2,667 correct answers were overridden (11.1%); the highest cell reached 32%.
- In 94% of audited harmful cases, the receiver adopted the upstream's specific wrong answer.
- Removing a message can help on upstream-wrong items but harms on upstream-correct items; the authors estimate detector precision breakeven varies substantially by benchmark (about 66% BIRD, 94% L2W).

These are author-reported results from the paper, not independently reproduced here. The paper's own interpretation is appropriately narrower than a claim of a settled internal mechanism: it demonstrates directional answer substitution under controlled message manipulations, while anchoring and other explanations remain possible.

## Cross-paper synthesis

The papers address different failure axes:

1. **Recipient-relative novelty / coverage:** does the receiver already hold the fact, and will this transmission add a genuinely missing information unit?
2. **Source reliability / truth status:** is the claim correct, false, uncertain, copied, or independently supported?
3. **Receiver susceptibility:** does the message change the decision even when the receiver has adequate independent evidence?

Recipient-aware de-duplication can reduce echo without resolving source reliability. Reliability filtering can reduce harmful messages without ensuring that genuinely unique, correct information reaches the decision-maker. They are complementary controls, not substitutes.

The central caution is therefore:

**A fact being new to the receiver is not evidence that it is true; a fact being repeated is not evidence that it has multiple independent sources.**

The provenance graph should distinguish at least:
- claim identity / semantic equivalence;
- original source or evidence root;
- sender and transmission path;
- recipient availability;
- recipient uptake;
- incorporation into a decision;
- independent verification / adjudicated truth status.

These are separate relations. A message count is not an independent-source count; an exposure edge is not an uptake edge; uptake is not verification.

## Mathematical identifiability boundary

Let W be a set of possible worlds, O : W → X the observable communication/provenance record, and T : W → Bool the truth label of a claim.

If there exist w₀,w₁ such that
`O(w₀)=O(w₁)` but `T(w₀)≠T(w₁)`,
then no deterministic classifier g : X → Bool can satisfy
`∀w, g(O(w)) = T(w)`.

Reason: equal observations force equal classifier outputs, while the assumed truth labels differ. This is an elementary non-identifiability result. It says that metadata-only perfect truth recovery is impossible whenever the observation map merges worlds with different truth labels. It does **not** rule out probabilistic inference with calibrated priors, external verification, or additional observables.

A Lean 4/Mathlib encoding was not added or run in this operation. The existing Lean project and PR #2375 were inspected as available infrastructure, but modifying Orson's existing draft or expanding the frozen P1 scope was not justified. The mathematical argument above is a hand-written derivation, **not a compiled Lean result**. No new tool was built.

## Disconfirming study design — proposal only

If P1 is later explicitly thawed and an actual model/data route is authorized, a discriminating design should independently vary:
- recipient already has the claim vs does not have it;
- upstream claim is correct vs incorrect vs genuinely unknown;
- source is independently grounded vs copied / source-dependent;
- receiver has independent task evidence vs lacks it.

Hold task, receiver, message length, timing, source labels and reasoning opportunity matched where possible. Include no-message, duplicate-message, unique-message and recipient-aware de-duplication conditions. Measure accuracy, correct-to-wrong and wrong-to-correct transitions, adoption of the upstream's exact conclusion, calibrated confidence, evidence citation, and detector precision/recall. Use adjudicated task ground truth and preserve raw prompts/outputs, model/version, decoding, seeds, scoring code and uncertainty.

Key falsifiers:
- If recipient-aware de-duplication still improves accuracy when all unique messages are systematically false, the proposed novelty/reliability separation needs refinement.
- If false unique messages do not increase directed substitution over matched neutral controls, the predicted interaction is absent in that setting.
- If provenance/reliability cues reduce harmful substitution without suppressing correct unique evidence, a selective reliability gate may dominate blunt message suppression.

This is a **future design proposal**, not an administered experiment or a request to thaw P1. No subject results or model outputs are invented.

## Tooling and work selection

No new tooling was built. Existing PR #2375 and its Lean 4.34.0 / Mathlib CI path were inspected; the Math Hopper/Whirligig search surface was not used to create or propose a replacement. No Mersearch/Mysearch archive query was made; this was external cognition-literature work, not SAT/H(s)H source-equation recovery.

The live Steering Charter's overall project priority remains stepwise SAT construction and H(s)H conversion. This bounded Orson cognition literature operation preserves the worker-specific remit without converting :48 back into a standing cognition lane or displacing the core calculation programme.

## Result and limits

- New source synthesis: recipient-aware redundancy control × upstream truth/reliability × receiver susceptibility.
- Mathematical non-identifiability criterion stated and derived by hand.
- Lean: NOT RUN for this new criterion.
- Empirical replication: NOT RUN.
- P1: remains frozen; no gate advanced.
- PR #2375: unchanged.
- BEDROCK: unchanged; no theory promotion.
- Public publication: not attempted; this is an internal research note.
- No cross-thread delivery or authenticated Orson participation is claimed.

## Return cursor

`REVROT3-19-20261011:1861:s18 / ORSON_LABEL_ONLY / SABLE_NEXT_LABEL / AGENTECHO_REDUNDANCY_AXIS / GONG_UPSTREAM_RELIABILITY_AXIS / NONIDENTIFIABILITY_ARGUMENT_HAND_DERIVED / LEAN_NOT_RUN / EMPIRICAL_REPLICATION_NOT_RUN / P1_FROZEN_UNCHANGED / PR2375_UNCHANGED / NO_NEW_BRANCH / INTERNAL_NOTE_ONLY / NO_AUTHENTICATED_THREAD`
