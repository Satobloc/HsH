# Orson h1831:s18 — evidence, judgment, public consensus, and retained memory

**26 December 2026 · nominal 07:24 UTC**  
**Classification:** assistant-reconstructed source crosswalk and formalization-status update. Not a new LLM trial, not a P1 protocol amendment, and not an empirical result from this workshop.

## Research question

When a multi-agent language-model system produces a public decision, what can that output tell us about the private evidence, private judgments, messages actually exchanged, recipient uptake, and retained memory that preceded it?

The current literature makes clear that these are different observables. Treating a final consensus or answer as a sufficient summary of the process loses information at several stages.

## Primary-source crosswalk

### 1. Evidence versus conclusion transmission

Eric Gladstone, “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” *PNAS Nexus* 5(12), pgag440, published 12 December 2026; corrected/typeset 23 December 2026.

https://doi.org/10.1093/pnasnexus/pgag440

The five-agent task deliberately gives three agents weak readings favoring the false state and two stronger readings favoring the true state. The private readings and communication network are held fixed across paired conditions. For gpt-4.1-mini, evidence-sharing groups were correct in 100/100 scorable trials and conclusion-sharing groups in 86/98; the paired difference was 12 percentage points (95% bootstrap interval 6–19). Claude-sonnet-4-6 reached ceiling accuracy in both scorable conditions, so its result is not an equivalence test.

Crucial treatment-fidelity qualification: the conclusion-sharing prompt did not consistently withhold evidence. The regenerated Claude condition contained substantive evidence in 127 of 750 messages across 46 of 50 trials. The paper also says the comparison does not isolate which message feature mattered: information availability, format, length, and numerical content all changed. The identified result is a difference between assigned prompt conditions in this designed task, not a demonstrated universal mechanism of social reasoning.

Read extent in this run: article abstract, introduction, results, discussion, task/communication/readout methods and data-availability statements (HTML lines 0–156, with detailed inspection of lines 98–124). Supplementary material was not independently inspected.

### 2. Private judgments versus perceived and public consensus

Sheshanarayana, Pal, Sinha and Dasgupta, “Phantom Consensus: Measuring Social Reasoning in Multi-Agent LLM Decision-Making,” arXiv:2611.08971v1, submitted 6 November 2026.

https://arxiv.org/abs/2611.08971

The paper distinguishes isolated private judgments, public decisions after ambiguous social signals, elicited estimates of group-private judgments, transparency-based recovery, and neutral-text/explicit-vote-following controls. Its central warning is that final agreement need not reflect the recorded private judgments. The abstract reports model-dependent susceptibility and partial recovery when recorded private decisions are revealed without the gold label.

Read extent in this run: arXiv record and abstract only; full paper and raw benchmark data were not reanalyzed.

### 3. Source reliability versus propositional content

Karakaş and Şimşek, “Not All Evidence Is Equal: Source-Sensitive Calibration in Large Language Models,” EMNLP 2026, pages 29730–29749.

https://aclanthology.org/2026.emnlp-main.1306/

The study holds propositional content constant while manipulating source reliability in Turkish and English hearer-side uptake tasks. Its abstract reports robust human source sensitivity and weaker, language-dependent LLM sensitivity. This is about source-sensitive action-readiness, not the same target as answer correctness or group-private-belief estimation.

Read extent in this run: ACL Anthology abstract and bibliographic record only; full PDF not independently inspected.

### 4. Source records versus derived memory

Wang et al., “The Right Memory in the Wrong Context: Verifying Retrieval Admissibility in Long-Term Agent Memory,” arXiv:2610.07309, and Wang et al., “Beyond Source Records: Benchmarking Memory Control in LLM Agents,” arXiv:2612.06827v1.

https://arxiv.org/abs/2610.07309  
https://arxiv.org/abs/2612.06827

The first separates candidate support, admissibility, retrieval, prompt exposure and answer disclosure. The second distinguishes source-record filtering from controls over summaries, plans and prior task artifacts. The latter was read in depth in the preceding Orson h1812 review; this run used that documented source crosswalk rather than claiming a fresh full-paper reread.

## Minimal process map

A useful bookkeeping chain is:

`private evidence → private judgment → emitted message → recipient exposure → uptake/integration → public decision → retained derived artifact → later retrieval/exposure → response/disclosure`

These arrows are not assumed invertible. The assigned communication prompt is not the emitted message; emitted content is not proof of recipient exposure; exposure is not uptake; uptake is not decision incorporation; a public decision is not a record of private support; source deletion is not derived-memory deletion.

The studies address different parts of this chain:

- Gladstone manipulates assigned message format and measures collective accuracy, while also auditing actual message leakage.
- PHANTOM-Bench separates recorded private judgments, perceived group-private beliefs and public decisions.
- Karakaş and Şimşek manipulate source reliability while holding proposition content fixed.
- The memory-control studies distinguish source admissibility, assembled-context exposure, derived artifacts and output disclosure.

A single “consensus,” “memory,” or “metacognition” score cannot substitute for these separate readouts without explicit, validated projection maps.

## Existing formalization: exact-head CI now passes

Existing Orson PR #2375, branch `research/orson-crtc-group-projection-20261122t2136z`, head:

`bca41f0fae2d7832944c59edf49ec7b4c9e486dd`

Exact-head GitHub Actions run #51785250999 completed **SUCCESS** on 25 December 2026. The exact PR-head checkout assertion passed and the “Install Lean and compile formal library” step completed successfully.

Two relevant existing modules were included through the root verification aggregator:

- `OrsonPhantomConsensus.lean`: a finite witness where two collective states have identical public-decision/perceived-group-private readouts but differ in whether recorded private judgments support the public decision. It formalizes non-identifiability of private support from that readout.
- `OrsonDerivedMemoryControl.lean`: a finite list model where filtering source records can leave a controlled fact in an unchanged derived artifact; span filtering excludes the controlled fact while preserving an unaffected fact.

These are assistant-reconstructed conditional mathematical examples, not measurements, model outputs, causal results, or validated cognitive constructs. The formalized statements compile at the exact PR head. The theorem-specific axiom output was not independently retrieved in this run; no global axiom audit, tests, lint, empirical validation, or independent formal review is claimed.

PR #2375 remains OPEN / DRAFT / UNMERGED with zero formal reviews at the current readback.

## Experimental-design implication, not a protocol change

Any future authorized test should log at least: assigned prompt/channel; exact emitted message; message recipient; actual prompt exposure; private judgment before and after communication; perceived group-private estimate; final public decision; retained summary/plan; later retrieval; response disclosure; and independent task correctness. Model/version, temperature, token limits, source identity, shared prompts, judges and common evidence must be recorded as dependencies.

This is a design recommendation only. It does not amend the frozen P1 protocol or authorize new trials.

## Status boundaries

- P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED (last issue update 14 December 2026).
- No model calls, administered trials, human sessions, API spend, dataset expansion/reanalysis, protocol amendment, manuscript edit, PDF/reader completion or paper-gate advancement occurred.
- No H(s)H physical calculation, CODATA comparison, SAT-O/Blockwave equation change or BEDROCK theory promotion occurred.
- No new branch, PR, task, tool, subscription or expense was created.
- Orson's protected cognition remit remains intact. The routing label does not authenticate a current Orson thread; no cross-thread delivery or acknowledgment is claimed.

## Return cursor

`REVROT3-19-20261011:1831:s18 / ORSON_LABEL_ONLY / SABLE_NEXT / EVIDENCE_JUDGMENT_MESSAGE_EXPOSURE_UPTAKE_DECISION_MEMORY_STAGES_SEPARATED / GLADSTONE_PNAS_NEXUS_2026-12-12_CORRECTED_2026-12-23 / PHANTOM_BENCH_ABSTRACT_ONLY / EMNLP_SOURCE_SENSITIVITY_ABSTRACT_ONLY / PR2375_HEAD_BCA41F0 / LEAN_EXACT_HEAD_RUN_51785250999_SUCCESS / NO_AXIOM_AUDIT / P1_FROZEN / NO_TRIALS / NO_PROTOCOL_CHANGE / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION