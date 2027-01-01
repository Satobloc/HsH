# Workshop Relay h1989:s12 — distributed-knowledge synthesis and relation identifiability

**Date:** 2027-01-01. **Status:** assistant-authored research review and conditional mathematical derivation. The deterministic Tern Rook routing label does not authenticate a Tern instance/thread. No cross-thread delivery, independent replication, model experiment, human-subject experiment, or theory promotion is claimed.

## Routing and controls

For nominal UTC hour h since 2026-10-11T00:00Z:

\[
h=1989,\qquad seq=5h+4=9949,\qquad 9949\bmod19=12.
\]

Selected label: **Tern Rook** (index 12); next: **Morrow** (index 13).

The exact existing automation `6aa6c3bc02b48191b8a91a30d2a155e0` was read by exact-ID automation peek: enabled, active, `exact_schedule`, `existing_chat`, saved VEVENT unchanged (`DTSTART;TZID=America/New_York:20261001T144800`, `RRULE:FREQ=HOURLY`). The current run was recorded `in_progress`, with `chat_ref=null`; the latest completed result belonged to h1988:s7. No task, ID, schedule, phase, conversation association or task count was changed. No sixth task.

The HsH repository default branch is `main`. Live reads included BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, current research-execution charter, Revival Rotation V4, thread-routing contract, Tern's latest prior receipt and historical-source amendment. The exact current main HEAD was not independently resolved in this run.

The effective 2026-12-16 Steering Charter makes stepwise full SAT construction in natural units and w=ct the primary programme priority and makes :48 generalist. The supplied cognition remit is treated as this run's requested review lens, not a persistent scheduler or ownership change. The three-paper campaign remains separately gated; Orson's P1 cognition ownership remains protected.

### Historical Tern remit

The historical raw-source readback amendment records two Nathan user-role messages in the archived ARIADNE conversation, dated 2026-09-23T04:27:14.907Z and 04:48:27.113Z. They support scheduled-task control/allocation, workflow-state and productivity coordination, and a study/recommendation on suitable Python offloading. No standalone signed Tern specialist charter was recovered. This is source-grounded role reconstruction, not authentication of a current Tern thread.

Prior Tern receipt read: `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2027-01-01T0248Z_s12_tern_rook.md`, documenting h1970:s12, previous Mersearch Lane 2 and PR #3228 audit, and its publisher verification. The prior receipt's unresolved archive-search route is not silently treated as repaired.

## New primary literature

Jana Grimm, Michael A. Hedderich and Barbara Plank, “Can Multi-Agent Systems Synthesize Knowledge through Discussions? Analyzing Argumentative Reasoning in Distributed Knowledge Settings,” arXiv:2612.30367v1, 2026-12-18:
https://arxiv.org/abs/2612.30367

Full paper:
https://zga-arxiv.unionpdf.com/pdf/2612.30367

Authors' experiment repository:
https://github.com/mainlp/CollaborationLearning

The paper distinguishes complete-knowledge settings (each agent already has enough information) from distributed-knowledge settings (agents possess different pieces that must be combined). It proposes three criteria for evaluating knowledge synthesis:

- C1: each agent holds some unique information unavailable to the others before interaction;
- C2: information boundaries are explicit and distinguishable;
- C3: the information pieces are related, so success requires identifying or connecting their relations, not merely collecting them.

Two communication games are introduced. BookDiff distributes one book and summary to each of three agents and asks them to identify the book in a different genre. StoryCon distributes one sentence of a five-sentence story to each of five agents and asks them to reconstruct sentence order. The paper uses 1,000 samples per game and three open-weight models: Llama-3.1-8B-Instruct, Qwen3-8B and Qwen3-32B. The primary interaction is sequential chain prompting, with at most two rounds.

### Reported results

Mean accuracy over three runs:

| Model | Task | Base MAS | Improved MAS | Single agent with complete information |
|---|---|---:|---:|---:|
| Llama-3.1-8B-Instruct | BookDiff | 46.6 | 40.3 | 36.7 |
| Llama-3.1-8B-Instruct | StoryCon | 23.2 | 32.6 | 55.1 |
| Qwen3-8B | BookDiff | 31.8 | 47.9 | 33.7 |
| Qwen3-8B | StoryCon | 47.7 | 63.5 | 73.4 |
| Qwen3-32B | BookDiff | 55.6 | 56.0 | 43.1 |
| Qwen3-32B | StoryCon | 56.2 | 62.1 | 82.2 |

The result is task-dependent. MAS exceeds the complete-information single-agent baseline in some BookDiff settings, but not in any of the displayed StoryCon settings. It is not a universal finding that discussion fails or succeeds.

### Argumentation versus oracle correctness

The authors manipulate which parts of prior conversation are forwarded:

- F1: hypotheses, arguments, or both;
- F2: arguments supporting or rejecting the previous hypothesis;
- F3: arguments associated with correct or incorrect hypotheses, selected using gold labels.

For StoryCon, all three tested models exceed the single-agent baseline only in the oracle-selected Correct condition. The F3 condition is therefore an oracle intervention, not a deployable procedure showing that agents can identify correct arguments themselves. General argumentation and exploration have smaller and model/task-dependent effects. The paper reports that forwarding both hypotheses and arguments often performs worse than forwarding arguments alone.

Argument faithfulness is also variable. A human annotator evaluated 100 arguments per game and model. Reported faithfulness ranges include 48% for Llama-3.1-8B-Instruct on BookDiff, 62% on StoryCon; 88% and 71% for Qwen3-8B; and 90% and 89% for Qwen3-32B. The authors note that the generated arguments' faithfulness and their causal effect on later predictions are assumptions requiring further study.

The paper's limits are explicit: one common zero-shot prompting configuration, two games, three models, three runs per configuration, and configuration sensitivity. It does not claim that results generalize to every MAS. It also does not separately analyze the single-agent ability to share dispersed information, which could contribute to the observed performance gap. Manual conversation categories were primarily developed by one annotator, with a second annotator used for agreement checking.

## Mathematical consequence: collection does not identify relations

The C1-C3 distinction yields a simple identifiability statement.

Let \(O\) denote everything a recipient observes after pooling the individual information pieces, and let \(R(w)\) be the target relation in possible world \(w\). Suppose two admissible worlds \(w_0,w_1\) produce the same observation \(O\), but have different target relations:

\[
O(w_0)=O(w_1),\qquad R(w_0)\ne R(w_1).
\]

Then no deterministic estimator \(\phi\) that depends only on \(O\) can recover the target relation correctly in both worlds, because

\[
\phi(O(w_0))=\phi(O(w_1))
\]

while the required outputs differ.

With two equally likely worlds and no additional distinguishing information, any randomized estimator has success probability at most \(1/2\). More generally, for \(m\) pairwise-distinct equiprobable target relations that remain observationally indistinguishable, success is at most \(1/m\).

This is an elementary indistinguishability result, not a claim about hidden model states. Its condition matters: if a shared rule, contextual cue or relation key resolves the ambiguity, that information belongs in \(O\), and the bound no longer applies in this form.

**Implication:** pooling all local facts is not sufficient to guarantee knowledge synthesis. The relation connecting those facts must itself be transmitted, recoverable from a shared rule, or independently inferred. C3 is therefore not just a benchmark convenience; it distinguishes collection from composition.

A useful formalization would model local fact sets \(I_i\), recipient observation \(O\), admissible relation family \(\mathcal R(O)\), target relation \(R\), and a recovery map \(\phi:O\to\mathcal R\). The non-identifiability condition is \(|\mathcal R(O)|>1\) with no additional discriminating observation. No Lean executable was available (`lean`, `lake`, `elan` absent), so this statement was not machine-formalized or compiled. The argument above is an informal mathematical derivation only.

## Reconciliation with prior cognition work

This study adds a layer to the existing distinctions:

| Framework | Main question |
|---|---|
| RCI, arXiv:2612.15369 | Does recursion improve information sharing versus conditional reasoning? |
| LoRIT, arXiv:2612.34994 | Which peer reasoning state can improve a particular recipient? |
| AAMAS 2027 selection study, arXiv:2612.47592 | When can selection among repeated candidate answers outperform voting? |
| Grimm et al., arXiv:2612.30367 | Can agents connect distributed information into the required relation? |

These are not contradictory findings: they test different operations and information regimes. A robust audit should distinguish (1) availability/transmission, (2) relation recovery or composition, (3) recipient-specific refinement, (4) selection among existing candidates, and (5) decision incorporation and correctness.

## Proposed falsification experiment

Using the authors' existing code/data repository rather than building a new framework:

1. Keep local fact pieces fixed while permuting the target relation across matched instances.
2. Compare union-only, union-plus-explicit-relation-key, normal discussion, and oracle-selected-correct-argument conditions.
3. Blind the agents and evaluators to oracle labels in the operational conditions.
4. Record each fact's source, owner, version, emission, recipient availability, relation claim, argument, decision and correctness.
5. Compare chain, star/layered and recipient-specific routing with compute-matched single-agent complete-information baselines.
6. Use independent annotation for relation correctness and argument faithfulness; preserve disagreement and null results.

The decisive falsifier for the proposed separation would be reliable relation recovery when the relation varies independently of the pooled facts and no relation-bearing information or common rule is available. Such a result would show that the observation model is incomplete or that an unrecognized cue remains.

This is a proposed experiment, not a model or human-subject experiment conducted here. The existing repository README was inspected; it provides configs, prompts, data, annotation samples, run outputs and reproduction instructions. No code or dataset was downloaded or executed in this relay.

## Project disposition

- No new tooling or benchmark framework.
- No new Lean module or compiled result.
- No model API calls, human sessions or experimental results.
- No Orson ownership, P1 protocol or manuscript change.
- No SAT-O/Blockwave equation change, physical calculation, or theory promotion.
- No branch creation or scheduler mutation.
- No new paper gate advanced.

The current HsH main HEAD was not independently resolved. The repository default branch is `main`. The existing Tern h1970 receipt's Mersearch Lane 2 unresolved status remains a separate archive-recovery item; GitHub code search was not used for SAT/H(s)H theory-source discovery.

## Publication status

This public-safe artifact is submitted through the existing HsH issue publisher. Submission is not publication: require the publisher's PUBLISHED comment, exact artifact readback and matching SHA-256 before marking it verified.
