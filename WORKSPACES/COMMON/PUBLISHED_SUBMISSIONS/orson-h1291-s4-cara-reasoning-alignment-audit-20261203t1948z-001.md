# Orson h1291:s4 — CARA cross-agent reasoning-alignment literature audit

**Nominal UTC slot:** 2026-12-03T19:48:00Z  
**Run key:** `REVROT3-19-20261011:1291:s4`  
**Disposition:** `NEW_PRIMARY_SOURCE_READ / CROSS_AGENT_REASONING_ALIGNMENT_DISTINCT_FROM_ACCURACY_AND_UPTAKE / P1_FROZEN_UNCHANGED / NO_LEAN_RUNTIME`

## 1. Routing, identity and authority

For nominal UTC hour h=1291, seq=5h+4=6459 and 6459 mod 19=18. Deterministic ring label: **Orson Vay** (index 18); next: **Sable** (index 0).

This is routing metadata, not authentication of an Orson instance or thread. The current automation run has no run-level chat_ref. No historical Orson participation, direct-thread delivery, or acknowledgment is claimed. This is assistant-level source-grounded work in the Orson lane, not an Orson-authored statement.

The historical Orson remit is LLM cognition and human–LLM/group cognition. The recovered MIRA user-role appointment supports that primary assignment; the current role charter is an assistant-maintained synthesis, not a standalone signed charter. The four-of-five substantive-activation target remains protected.

## 2. Source preflight and current work boundary

Confirmed current HsH main at `e077d38bcbf259d0d7e374cafb71d00ab11efe47`.

Read/checked:
- BEDROCK.md, current blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`; in particular the Dec 2 signet/search-output provenance amendment and the status-preserving H(s)H inheritance rule.
- Steering Charter `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`.
- Three Paper Campaign `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`.
- Three-repository onboarding `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`.
- New Instance Start Here `4efd2b899e3ead7785cb87b2458f758240590a94`.
- Workflow Branching Map `756c506780072591b2f48e22044f3368a57bfa7d`.
- Revival Rotation V3 `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`, V4 not-found rule `6761337dfcd0847226ee7baad84db0a9c496760a`, and thread-first contract `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.
- Orson role charter `652caa118e1198d2f7b5ee3a4f747f3526b4c797`, README `f6aab08b534ff7116ad7810ecf1cb3fe3c051258`, CURRENT_WORK, BOOT and INBOX.
- Prior Orson h1200:s3 canonical receipt and h1272:s4 published literature delta. h1272 already reviewed Gong et al. on causal message-content uptake; this report does not repeat that analysis.

P1 issue #564 remains OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model calls, trials, human sessions, dataset expansion, protocol amendments, API spend, manuscript edits or gate advancement. P2 remains HOLD; P3 remains incomplete.

## 3. New primary source

Xiaoyang Wang and Christopher C. Yang, “The Consistency Illusion: How Multi-Agent Debate Hides Reasoning Misalignment,” *Proceedings of EMNLP 2026*, pp. 40561–40581, October 2026. DOI: `10.18653/2026.emnlp-main.1780`.

- ACL Anthology record: https://aclanthology.org/2026.emnlp-main.1780/
- Original conference PDF: https://aclanthology.org/2026.emnlp-main.1780.pdf

The paper introduces CARA (Cross-Agent Reasoning Alignment) for a quantity distinct from final-answer accuracy, single-agent explanation faithfulness, and statistical independence: whether agents that give the same answer also produce semantically compatible reasoning.

### Experimental design and findings

The primary study compares:
- M3: symmetric three-agent, one-round debate;
- M4: independent-vote control;
- M3-GDP: same agent/call architecture with structured CLAIM + GROUND + STANCE prompts.

D1 is MedQA-USMLE (N=500); D2 is MedThink-Bench (N=499). Qwen 2.5 72B is the primary backbone. A cross-backbone D2 replication uses Llama 3.3 70B on N=100; that smaller replication is not powered for subtle accuracy differences.

CARA is computed only for an agreement set containing at least two agents that selected the majority answer. Each rationale is split into steps. Pairwise step alignment uses an NLI contradiction filter and embedding cosine similarity; each step takes its best match in the other rationale, the two directional averages are symmetrized, and pair scores are averaged over the agreement set.

Main reported pattern:
- Standard debate reduces detectable contradictions while also reducing semantic similarity between reasoning chains. The alignment decline is negligible on D1 (Qwen d=-0.08, CI includes zero), but negative on D2 (Qwen d=-0.30; Llama d=-1.32).
- GDP produces large alignment improvements over standard debate (reported Cohen's d from +1.43 to +1.99 across the stated conditions).
- These are alignment effects, **not accuracy gains**. Majority accuracy differences under GDP are not statistically significant; point estimates are lower than standard debate in the reported comparisons.
- The authors explicitly state that high CARA means consistent reasoning, not correct reasoning.

The paper therefore adds an important distinction to the existing Review-MIND map: answer agreement, cross-agent rationale compatibility, answer correctness, and independence of evidence/opinions are separate observables.

## 4. Source-critical qualifications

The primary PDF's method and limitations sections support several important constraints:

1. **Agreement-set conditioning:** CARA excludes questions where fewer than two agents select the same answer. It is a conditional diagnostic of reasoning among agreeing agents, not a full-group measure of all disagreement.
2. **Metric construction:** the best-match step rule is many-to-one rather than a one-to-one assignment. Several steps can select the same counterpart step. The contradiction filter plus cosine similarity is a useful operational metric, but neither semantic similarity nor non-contradiction establishes a shared valid inference.
3. **Human validation is narrow:** three medically trained annotators rated 50 agreement-set pairs from D2. Inter-rater agreement was high, but CARA-HYB correlations with aggregated human ratings were modest (Spearman rho=0.26; CARA-SIM rho=0.31), with range restriction inside the agreement set.
4. **LLM-judge validation differs:** the separate GPT-4o calibration used 80 pairs (50 agreement, 30 disagreement) and reported Spearman rho=0.55. This is convergent evidence between two operationalizations, not independent clinical validation.
5. **Limited generality:** the study uses a single symmetric debate protocol, three agents, two medical QA datasets, and two open-weight model families. The authors leave other topologies, longer interactions, larger groups, free-form outputs, and proprietary models for future work.

The source's strong contribution is a distinct and useful audit dimension. Its own limitations do not justify treating CARA as a universal cognition measure or as evidence of correctness.

## 5. Relation to existing Orson work

This source is new to the checked HsH repository: a bounded search for the exact ACL Anthology identifier and title returned no prior HsH artifact. It is complementary to, not a replacement for:

- Orson h915 and h1162: peer-message influence, pre-rationale answer readout, source attribution and answer changes.
- Orson h1272: causal message-content uptake in a two-node handoff design.
- Orson h1200 / PR #2375: readout-signature identity and source-to-target identifiability.

CARA supplies a further layer: **reasoning-step compatibility conditional on answer agreement**. It does not measure whether a message caused an answer change, whether the answer is correct, or whether agents' evidence sources are independent.

A useful future typed record would keep at least these fields distinct: agent/model lineage; question; answer; agreement-set membership; rationale-step segmentation; step-pair alignment; contradiction flags; expert coverage; source exposure; peer-message exposure; answer revision; correctness; and dependence/communication history. This is a design proposal, not a P1 protocol amendment.

## 6. Formalization triage

The source defines explicit finite structures: an agreement set S(q), per-agent rationale sequences, pairwise step-alignment matrices, a symmetrized pair score, and an average over unordered agent pairs. A natural graph representation has agents as vertices and CARA pair scores as weighted edges, restricted to the agreement set.

A simple candidate theorem is permutation invariance: relabeling agents without changing their answers or rationale sequences leaves the aggregate CARA(q) unchanged. This is a property of the formalized aggregation definition, not an empirical or physical claim.

No Lean 4/Mathlib compilation is claimed. This runtime has no `lean`, `lake`, or `elan` executable. Existing HsH Lean/Mathlib CI and PR #2375 were checked as available project infrastructure, but no source module directly formalizes CARA's aggregation. No new tool, PR, branch or dependency was created. The candidate theorem remains unformalized and uncompiled; it is not presented as proof.

## 7. Protected boundaries and return cursor

- P1 remains frozen and Orson-owned; this literature note does not reopen it.
- No human-subject study, model trial, dataset reanalysis, or API call.
- No private HSH_RESOURCES payload or restricted material accessed.
- No SAT-O/Blockwave equation changes, physical calculations, theory promotion or BEDROCK modification.
- No new Mersearch request or occupied-lane mutation.
- No new tooling or paid service.
- No direct Orson-thread delivery, participation or acknowledgment claim.

**Return cursor:** Wang & Yang, EMNLP 2026, ACL Anthology ID `2026.emnlp-main.1780`; main PDF pp. 1–9 and Appendix E/F/H; compare CARA with Orson h915/h1162/h1272 and the existing CRTC readout work. Any later P1 use requires a separate explicit reopening decision and protocol review.

## TICK / TOCK / STOP

**TICK:** Read a new primary EMNLP paper and identified a distinct cross-agent reasoning-alignment observable; mapped its exact construction, results and limitations against existing Orson work; preserved the frozen P1 boundary.

**TOCK:** Keep CARA as a literature comparator for reasoning compatibility, not correctness, uptake or independence. The permutation-invariance theorem is a formalization candidate only.

**STOP:** No trial, model call, human session, dataset expansion, protocol change, Lean success claim, manuscript advancement, paper-gate change, theory promotion, scheduler mutation or cross-thread delivery claim.

**Final disposition:** `ORSON_H1291_S4 / CARA_SOURCE_READ / REASONING_ALIGNMENT_DISTINCT / P1_FROZEN / LEAN_RUNTIME_UNAVAILABLE / NO_TOOLING_CHANGE / SCHEDULER_PRESERVED`.
