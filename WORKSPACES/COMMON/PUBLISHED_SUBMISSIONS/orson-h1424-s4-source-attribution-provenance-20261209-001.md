# Orson h1424:s4 — source attribution, message provenance, and collective independence

**Nominal UTC slot:** 2026-12-09T08:48Z  
**Run key:** `REVROT3-19-20261011:1424:s4`  
**Routing:** h=1424; seq=5h+4=7124; 7124 mod 19=18 → Orson Vay; next Sable (0). Ring selection is a routing label only. No authenticated Orson thread or cross-thread delivery is claimed.

## Scope and authority

Orson's historical specialist remit is LLM cognition, representational structure, reasoning, calibration, memory, recursion, coordination, reproducible model tests, and source/provenance questions. The role charter is an assistant-maintained, source-anchored reconstruction, not a standalone signed charter. Nathan's reinforcement protects Orson's cognition ownership and targets at least four of five actual substantive Orson appearances for genuine cognition work.

This is a primary-literature and public-code review, not a newly administered experiment. It does not count as an LLM trial, human study, independent replication, or P1 manuscript completion.

## Primary source examined

Arnesh Batra et al., “Who Convinced Whom? Tracing How LLMs Change Their Minds in Multi-Agent Systems,” arXiv:2610.35930v1 (18 October 2026), including Sections 3–7 and relevant appendices.

- Paper: https://arxiv.org/abs/2610.35930
- Code and benchmark repository: https://github.com/aniketiiitd/MAS-Interp
- Exact inspected repository files:
  - `README.md`, blob `daaa3fbdcd1821b0065957f219d3a5bf15aae1ac`
  - `code/analysis/lit_debate.py`, blob `354e21b21544eaf6e920caf383ea2eace65f0a67`
  - `code/analysis/lit_commit.py`, blob `e0310e745b79c43ecad72e1f8eee7c660ca593ba`
  - `code/analysis/behavior.py`, blob `209f6ef7ba58c9b4dafff169529791cfbc53b664`
  - `madbench/scripts/build_madbench_v2_core.py`, blob `b5303d1ec7d66af232c88b864e3e105aad295d72`

The README says the repository includes the 2,400-item MADBench v2 core and analysis/experiment scripts, but not model checkpoints, generated activations/responses, configuration files, or derived results. Thus the public repository is not a complete reproduction bundle.

## Source-reported findings

The study compares three same-model agents in debate with a matched independent-reflection condition using the same questions and number of rounds. Its benchmark has 2,400 questions across knowledge/reasoning, values/moral judgment, and safety/refusal; 1,700 have reference targets and 700 are intentionally unlabelled for stance-change analysis. The 610 constructed questions derive from 156 base items and were generated with Claude Opus 5. The authors state that constructed reference labels are not independent human annotations; some moral targets are construction-time judgments, not universal moral ground truth.

Several findings matter directly to source/provenance modeling:

1. **Content and attribution are separable experimental variables.** In a controlled first-round intervention, the authors exchange the contents of the receiver's own-opinion slot and a peer slot while keeping the response token sequences unchanged, and counterbalance slot position. Relabelling identical text as the receiver's own previous response shifts the decision margin by +0.749 logits (Qwen3.5-9B), +1.086 (Llama-3.1-8B), and +1.302 (Gemma-4-E4B). The corresponding position effects are -0.019, +0.024, and -0.032 logits. This supports a bounded claim that prompt-presented authorship/ownership labels causally affect these model readouts under the tested intervention. It does **not** authenticate the real-world source of a message, establish stable agent identity, or demonstrate an internal self-concept.

2. **Reasoning text carried more measured influence than the bare answer in the paper's ablation.** On Qwen, answer-only shifted the adoption margin by 0.59 logits and reasoning-only by 1.31; the reported reasoning share was 69% [67,72]. The additivity of the two components was model-dependent, so the 69% figure should not be generalized to all architectures.

3. **Consensus and correctness separate.** Debate's accuracy advantage over initial voting was small (about +1.2 points on Qwen and Gemma; +0.5 and statistically inconclusive on Llama), while unanimous wrong answers rose by 3.1–7.4 points relative to reflection. After twelve rounds, the paper's effective-voter statistic for three debating agents was 1.02–1.07, versus 1.70–2.10 for reflection. These are source-defined, model- and protocol-specific estimates, not universal properties of multi-agent groups.

4. **A transcript is not a complete causal history.** The paper's interventions distinguish peer message content, source labels, prompt position, and internal routes. Its own limitations restrict generalization to three open-weight 8–10B models, one English text-only benchmark, a fully connected three-agent topology, and one debate protocol.

## Independent code-level inspection

`lit_debate.py` computes initial majority, final debate/reflect majorities, unanimity, wrong unanimity, and source-item-clustered intervals. It explicitly excludes unparseable items from the fully-parsed comparison and groups persuasion items by `analysis_group`, otherwise by `source_item_id`.

`lit_commit.py` computes the fraction-zero decision-token readout and includes a balanced check for items parsed completely in both conditions. This matters because the source itself notes asymmetric parsing failure can select episodes differently across debate and reflection.

`behavior.py` distinguishes debate from an independent pool and clusters uncertainty by source item/analysis group. These code paths support the paper's declared outcome and clustering logic, but do not by themselves validate all generated activations or model responses.

## Cognition/provenance interpretation

A useful representation must keep at least these objects distinct:

- **Message content:** the exact token sequence or content payload.
- **Authorship attribution:** the source label presented to the receiving model.
- **Source identity:** the actual producing process/model/run, if independently recorded.
- **Visibility:** which receiver was exposed to which message, and when.
- **Decision readout:** the receiver's pre/post decision state and final answer.
- **Evidence lineage:** the benchmark item, reference label, source dataset, and any transformation that produced the item.

The paper experimentally manipulates authorship attribution while holding message text fixed. Therefore `content(message)` and `attribution(message)` cannot be collapsed into one field. Conversely, a prompt's author label is not equivalent to verified `sourceIdentity(message)`.

A suitable event record would minimally include `(event_id, question_id, round, sender_identity?, presented_author_label, recipient, content_hash, visible_at, readout_id, source_lineage)`. Missing or unverified identity must remain explicitly unknown; it must not be inferred from a worker name, role label, or prompt header.

The key relational structure is a directed exposure graph from message events to recipient decision events, with separate provenance edges back to the producing run and source item. A path in this graph records possible information flow, not by itself causal influence. Causal influence requires a controlled intervention or an adequately justified design; the paper's label-swap and message-ablation experiments are examples of such interventions within their experimental scope.

## Relation to existing Orson formalization

Existing Orson draft PR #2375 already contains typed group/subgroup/member histories, event IDs and timestamps, `availableTo`, `usedBy`, `incorporatedIntoDecision`, and conditional subgroup/member projection results. Its own stated exclusions include a typed dependence graph, source-authentication mechanism, causal estimand, and empirical log adapter. This paper provides a concrete primary-source reason to keep those missing objects separate.

PR #2375 remains draft/open/unmerged. No branch, PR, P1 protocol, dataset, manuscript, or issue #564 change was made. The paper's findings are not silently imported into CRTC or treated as empirical validation of that schema.

## Formalization triage

The paper's numerical effects and causal interpretations are empirical claims, not Lean theorems. A defensible formal target is narrower:

- define a message as a pair of content and presented attribution;
- define a content projection that discards attribution;
- define an attribution intervention that changes the label while preserving content;
- state the invariant that this intervention preserves the content projection;
- separately represent the source-identity witness, which the paper's prompt-label intervention does not supply.

This is a definite typed/projection structure and is eligible for Lean 4/Mathlib formalization. No new Lean file was authored or compiled in this run; no successful Lean result is claimed. The existing PR #2375 is the closest infrastructure and should be reviewed before any extension. The formal statement would validate only the encoded data transformation, not the paper's measured logit effects, the soundness of source translation, or a model's cognition.

## Tool and access reconnaissance

- Existing HsH Lean infrastructure and Orson PR #2375 were identified; no new Lean project/tool was created.
- The public MAS-Interp repository already supplies analysis code and the core benchmark; no replacement tooling is justified.
- Its README explicitly says generated activations/responses, checkpoints, configs, and derived outputs are absent, so a complete independent reproduction cannot be claimed from the public repository alone.
- No callable Mersearch action was exposed in this runtime. The existing request-lane state was not changed; GitHub search/fetch and the public source repository were used as bounded alternatives, not represented as Mersearch completion.
- No model API calls, GPU jobs, human participants, subscriptions, or paid services were used.

## Campaign and governance

P1 remains overdue/frozen/Orson-owned; this review does not unfreeze the protocol, alter the paper, or advance its gate. P2 remains HOLD and P3 remains incomplete. No BEDROCK, theory, equation, task, schedule, phase, ownership, or branch change was made. No private HSH_RESOURCES payload was opened.

**TICK:** Primary literature and its analysis code give a direct, experimentally manipulated separation between message content and presented authorship attribution; the latter must not be mistaken for authenticated source identity.

**TOCK:** The next bounded cognition step is a source-addressed event/provenance extension to the existing Orson group-history scaffold, with explicit projections and an attribution-swap invariant, followed by actual Lean 4/Mathlib execution and independent review before adoption.

**STOP:** Do not infer consciousness, authentic authorship, independent corroboration, or general multi-agent behavior from these results. Do not modify PR #2375, unfreeze P1, or promote CRTC/BEDROCK without its review gates.
