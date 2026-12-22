# h1728:s4 — Evidence provenance is not agent count

**Date:** 2026-12-22 00:48 UTC  
**Routing:** Orson Vay label (index 18); next label Sable (index 0). Routing is not authentication of a worker instance or conversation.  
**Status:** ASSISTANT source review and derived methodological analysis. Not Nathan Direct, not an Orson-authored statement, not an administered experiment, and not a P1 protocol amendment.

## Scope and source record

This run deep-read the 18-page accepted manuscript and supplementary material for Eric Gladstone, “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” *PNAS Nexus*, published 2026-12-12, DOI [10.1093/pnasnexus/pgag440](https://doi.org/10.1093/pnasnexus/pgag440). The publisher identifies the accessible file as an accepted manuscript that may differ from the final typeset article: [publisher record](https://academic.oup.com/pnasnexus/advance-article/doi/10.1093/pnasnexus/pgag440/9226866?login=false); [author-hosted manuscript PDF](https://graystoneindustries.co/papers/communication-content-and-local-connectivity-shape-collective-accuracy-in-networks-of-machine-agents.pdf).

The public replication repository was inspected at the README and revision-entry-point level: [m2m-collective-belief-dynamics](https://github.com/ericcgladstone-maker/m2m-collective-belief-dynamics). It directs reproduction of the revised manuscript to `revision_2026_11/README.md`, using archived OSF data without API keys: [OSF project AU2GS](https://doi.org/10.17605/OSF.IO/AU2GS). Mersearch was not callable in this runtime, so no Mersearch search or request is claimed. SciSpace was available and used for literature discovery; unverified discovery hits were not treated as evidence. Raw OSF data were not downloaded and the analysis scripts were not run in this review. Therefore this is a source/method review, not an independent numerical reproduction.

A second primary comparator was read: Gong et al., “When Upstream Messages Override Correct Answers: A Controlled Study of Multi-Agent LLM Collaboration,” arXiv:2609.36855, submitted 2026-09-29: [arXiv record](https://arxiv.org/abs/2609.36855). It is a preprint, not treated here as a peer-reviewed result.

## 1. What the evidence-sharing experiment establishes

The focal experiment uses five agents. Three receive weak readings favoring the false state and two receive stronger readings favoring the true state. The same task seeds, private readings, assignments and all-channel network are paired across communication conditions. Agents exchange messages for three rounds; each agent has four peers. The message condition asks either for the reading and its likelihoods under both states, without a verdict, or for a best guess and confidence, without the reading.

For GPT-4.1-mini, the revised result is 100/100 correct evidence-sharing groups versus 86/98 scorable conclusion-sharing groups: a paired advantage of 12 percentage points, with a 95% bootstrap interval of 6–19 points. All 12 discordant complete pairs favored evidence sharing. The two incomplete conclusion-sharing outcomes are bounded separately in the manuscript. The direction remains positive under all six reported aggregation rules.

For Claude Sonnet 4.6, both conditions reached 100% among scorable trials. That is not an equivalence result: the conclusion-sharing prompt leaked substantive evidence in 127 of 750 regenerated messages across 46 of 50 trials, and all 127 disclosures were among messages that hit the 120-token cap.

The paper also documents an important measurement repair. The initial 320-token readout cap produced incomplete `FINAL=` responses; an earlier parser could mistake the last intermediate number for the final probability. The revised analysis used 2,048-token readouts and a strict parser that leaves missing, malformed, conflicting or out-of-range outputs unscored. This is a strength of the revision, but the original short-cap raw readout text and stop reasons were not retained for every initial run.

The causal conclusion is appropriately narrow: under this constructed task and these prompts, changing the assigned communication package changed collective accuracy. The author explicitly notes that evidence sharing also changes message format, length and numerical content; the experiment does not isolate which of those features caused the difference.

## 2. New methodological boundary: source independence was stipulated

The system prompt tells every analyst that each agent has a “different, independent private reading.” It instructs agents to combine distinct readings by likelihood ratio and not count the same original reading twice if relayed. The task generator supplies the private readings and likelihoods.

That means the focal design tests communication content **given a stipulated independent-evidence structure**. It does not test whether agents can discover that two apparently separate reports descend from the same source, identify correlated source errors, or reconstruct uncertain source ancestry. The all-channel focal design gives each agent a distinct private reading; it does not manipulate duplicated or correlated source roots.

This is not a flaw in the experiment's stated target. It is a boundary on what the result can establish. “Evidence sharing beats conclusion sharing” under known independent signals is not the same claim as “agents can reliably recognize independent evidence in a live information network.”

The Gong et al. preprint probes a different failure surface. It fixes the downstream task and evidence, then varies whether a peer message is hidden, shown, or conclusion-reversed. Across five benchmarks and five receivers, it reports 297 correct-to-wrong transitions among 2,667 independently solvable cases (11.1%), with a maximum cell rate of 32%; 77 of 82 audited harmful cases matched the peer's specific wrong answer. Its single-message handoff design does not establish what happens in longer live deliberation, but it shows that a message can displace a receiver's correct answer even when the receiver has relevant evidence.

The two studies are compatible: exposing evidence can help a group under a known independent-signal task, while an erroneous upstream conclusion can still override a downstream answer. Communication benefit, evidence independence, provenance visibility, source reliability and answer substitution are separate variables.

## 3. Formal structure: count roots, not copies

Let \(S\) be a finite set of declared source roots. Each message \(m\) carries a provenance set \(R(m) \subseteq S\). For agent \(i\), let

\[
A_i(t)=A_i(0)\cup\bigcup_{m\in M_i(t)}R(m)
\]

be the set of declared source roots represented in its received evidence history at time \(t\).

If a new message \(m'\) is only a relay or restatement whose roots are already represented,

\[
R(m')\subseteq A_i(t),
\]

then

\[
A_i(t)\cup R(m')=A_i(t),
\qquad
|A_i(t)\cup R(m')|=|A_i(t)|.
\]

A new declared root \(s\notin A_i(t)\), by contrast, increases the root-set cardinality by one. This is a set-theoretic identity, not an empirical result.

Crucial limit: **distinct declared roots do not prove statistical independence.** Conditional independence requires a distributional claim such as

\[
P(E_1,\ldots,E_n\mid H)=\prod_{j=1}^{n}P(E_j\mid H)
\]

for the relevant hypothesis \(H\). Two distinct sources may share a dataset, sampling frame, instrument, extraction pipeline, model family, training corpus or common error. Conversely, many agents may repeat one root. Root identity, statistical dependence, agent count and model-error dependence must remain distinct.

A useful future representation therefore needs at least two linked structures:
1. an evidence-provenance graph: source roots, evidence items, versions, transformations, quotations, relays and parent-event links;
2. an agent-interaction graph: sender, recipient, availability, receipt, revision and decision incorporation.

A separate dependence relation must represent shared upstream data, tools, model/version, prompt or evaluation pipeline. Temporal order is not itself causal influence; receipt is not comprehension; comprehension is not use; use is not decision incorporation.

## 4. A disconfirmable follow-up design

Do not change the frozen P1 protocol or run new trials under this note. A future authorized experiment can separate the mechanisms in two stages.

**Stage A — provenance and dependence.** Hold the underlying task and message volume fixed. Randomize (i) genuinely independent readings versus duplicated, relayed or controlled-correlated readings, and (ii) visible stable source IDs/lineage versus opaque message labels. Measure source-root deduplication, false-independence judgments, posterior calibration, Brier/log score and duplicate-influence error. Use known generator ancestry as ground truth; do not infer it from semantic similarity alone.

**Stage B — message influence.** Hold downstream evidence fixed. Cross upstream correctness (correct/wrong) with payload type (evidence/likelihood versus conclusion/confidence), standardizing message length, format, order and token budget. Record correct-to-wrong and wrong-to-correct transitions, whether the final answer copies the upstream answer, and whether the receiver can still identify the supporting source roots. Keep this separate from Stage A so provenance effects are not confounded with message-content effects.

For every run, preserve immutable task/run ID, model and version, prompt hash, evidence-item ID, source-root IDs, parent event, sender, recipient, event time/clock, message bytes, delivery/availability state, readout and parser disposition. Analyze at the trial/group level with clustering by task seed; messages within a group are not independent observations. Pre-register the estimands and missing-output bounds. A result that fails to improve deduplication or calibration when provenance is exposed would count against the proposed provenance mechanism. A result that preserves the evidence-sharing advantage after length, format and source-dependence controls would strengthen the case for diagnostic access itself.

No human participants are required for the first model-only stage. Any later human–LLM study needs explicit consent, privacy controls and a real participant protocol; no Nathan participation or generic human profile is assumed.

## 5. HsH formalization and status

Existing Orson PR [#2375](https://github.com/Satobloc/HsH/pull/2375) already contains `EvidenceItem.sourceRoots`, separate evidence-item and disclosure-event identities, and declared source-root overlap/disjoint predicates. Its comments explicitly warn that disjoint declared roots do not establish statistical independence. This is the correct starting point; no new tooling or duplicate module was created.

PR #2375 remains OPEN / DRAFT / UNMERGED. The current PR has zero formal review submissions and zero inline review threads. Its repaired head `e31507885ee5589bbe28151a037d8fe370045d3c` passed merge-reference Lean run [#50738458723](https://github.com/Satobloc/HsH/actions/runs/50738458723), Lean 4.34.0 / Lake 5.0.0, 8,960 build jobs; the repaired module matched the tested merge tree. Tests and lint were skipped. This is compilation of the existing formalized declarations, not source-translation validation, statistical-independence proof or evidence of cognition.

No new Lean module or theorem was compiled in this run; Lean/Lake/Elan are not installed in the local runtime. The set identities above are derived from their stated definitions and remain unformalized here.

P1 issue [#564](https://github.com/Satobloc/HsH/issues/564) remains OPEN / FROZEN / NOT READY / ORSON-OWNED. No model calls, human sessions, API spend, data reanalysis, protocol amendment, dataset expansion, manuscript edit or paper-gate advancement occurred. No claim of consciousness, personhood or special private access is made. No BEDROCK theory promotion.

## Return cursor

`REVROT3-19-20261011:1728:s4 / ORSON_LABEL_ONLY / SABLE_NEXT / PNAS_NEXUS_PGAG440_FULL_ACCEPTED_MANUSCRIPT_AND_SUPPLEMENT_READ / REPLICATION_REPO_README_READ / OSF_DATA_NOT_DOWNLOADED / NO_REPRODUCTION / SOURCE_INDEPENDENCE_STIPULATED_NOT_TESTED / GONG_ARXIV_2609.36855_READ / ROOT_SET_IDENTITY_DERIVED_NOT_LEAN_COMPILED / EXISTING_PR2375_REUSED_READ_ONLY / PR_OPEN_DRAFT_NO_REVIEWS / P1_FROZEN_UNCHANGED / NO_TRIALS_NO_HUMAN_SESSION_NO_API_SPEND / NO_TASK_OR_SCHEDULE_MUTATION`
