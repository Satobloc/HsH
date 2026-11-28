# Mercer h1169:s4 — Multi-Agent Source Independence and Instrument Audit

**Disposition:** Source audit completed; external evidence remains separate from the frozen Orson P1; no new human or model trials were run.

## 1. Scope and evidence classes

This is an assistant-authored, source-grounded literature and artifact audit under the Review-MIND assignment. The deterministic routing label is Mercer (ring index 16); next label is Ravel (17). Routing does not authenticate a Mercer instance or conversation.

The principal new source is *Pauper Consensus: Two Pre-Registered LLM Studies* (Zenodo DOI [10.5281/zenodo.22159835](https://doi.org/10.5281/zenodo.22159835)), with its [public repository](https://github.com/mainlobelabs/pauper-consensus), [final manuscript](https://github.com/mainlobelabs/pauper-consensus/blob/main/paper/final.md), [v2 preregistration](https://github.com/mainlobelabs/pauper-consensus/blob/main/prereg-v2.yaml), and [v2 run artifacts](https://github.com/mainlobelabs/pauper-consensus/tree/main/runs/2026-08-28-v2-jury).

The campaign lead DOI 10.5281/zenodo.22159834 and the final manuscript DOI 10.5281/zenodo.22159835 both resolve to this title in the citation audit; the final manuscript itself cites 22159835. They are not counted as two studies.

The v2 Git tag records 2026-08-28 11:07:45 UTC; the first v2 jury run begins 11:24:44 UTC, about 17 minutes later. The tag is unsigned. This supports the repository's preregistration chronology but is not a cryptographic signature or an independent replication.

## 2. Pauper Consensus: what the 12 configurations mean

Study 2 uses 200 curated real-world event summaries, 8,000 claims, and 96,000 nominal model votes. The corpus manifest describes 179 primary and 21 reserve articles, drafted from Wikipedia Current Events portal strings and source-level fact-checked. It is therefore safer to call these curated event summaries, not 200 verbatim news-outlet articles.

The 12 configurations are four base model families across three arms, not twelve independent model families:

- four base zero-shot configurations;
- four fine-tuned reason-included configurations;
- four fine-tuned votes-only configurations.

Let F be the four base model families and A the three arms. The configuration set is C = F × A, with |C| = 12. For each arm a, the projection π_a : C → F selects the four family-level outputs for that arm. The paper evaluates the arms separately; the selected reason-included system gate is a four-family panel, not a twelve-independent-voter panel.

The reported mean pairwise error correlation for the reason-included four-voter panel is ρ = 0.3062. The reported Kish effective sample size is 2.085, consistent with n_eff = m / (1 + (m − 1)ρ) for m = 4. Thus four nominal family voters carry about 2.1 effective independent votes under this error-correlation estimate. This is a source-reported statistical calculation, not a new Lean theorem.

## 3. System-gate result: bounded interpretation

The head-to-head uses a single 27B self-review model and the selected four-family reason-included panel. The 27B defendant stream contains 600 claims, including only two unsupported claims. Both routes passed both unsupported claims: 0/2 false claims caught by either route.

The registered branch-b gate passes because the panel is within the predeclared 10-percentage-point tolerance and is cheaper. That is not evidence that the panel detects hallucinations better, nor is it a formal statistical-equivalence result.

The cost comparison also needs its denominator stated:

- selected four-family reason-included panel: about 0.956 of the 27B cost before length adjustment, 0.781 after the reported length adjustment;
- full twelve-configuration research battery: about 2.871 times the 27B cost.

The 0.781 figure therefore describes the selected four-family arm, not the full twelve-configuration research battery.

The final manuscript also retracts an earlier “one vote per source” invariant: the frozen arm was capped and unsigned, so it measured polarity rather than capping. That retracted claim must not be reused as a result.

## 4. Ground-truth and version limitations

The v2 corpus uses one primary labeler. The reported 10% blind recheck is 794/800 raw agreement, which is within-labeler self-consistency, not independent inter-annotator reliability. The paper and repository should be read with that limitation explicit.

The repository's NOTES.md and COST-BARRIER.md contain stale “next step / still in flight” statements, while the later final manuscript and run artifacts contain completed v2 results. For the completed result, the final manuscript and dated run artifacts are the controlling sources; the older notes are not current status.

## 5. Separate HIDEKI-SQ source audit

The related technical report is *Reliability-Gated Cue Following in Large Language Models Consuming External Reasoning Traces*, paper DOI [10.5281/zenodo.18204484](https://doi.org/10.5281/zenodo.18204484), with the [public code/data repository](https://github.com/HIDEKI-SQ/cot-reliability-gating).

A DOI audit found that the repository README's DOI 10.5281/zenodo.18203731 points to a repository/version record rather than the paper record; the paper DOI and dataset DOI should be kept distinct.

The N1C Claude sanity dataset has 398 main rows: 392 valid final-answer parses and six failures. The separate six-row retry file marks all six as parse_ok through fallback_last_number, but none of the six parsed values equals its correct answer and the raw outputs end mid-reasoning. These are not recovered final answers. They should remain unresolved/missing, not be counted as successful extraction or as evidence of non-following. The six failures occur on three problem indices in both trace formats; the main parseable-subset cue-following rates remain 8/196 (4.08%) for standard traces and 2/196 (1.02%) for tool-log traces.

The public experiment index includes a 1,000-trial G2 defense result in its 71,168-trial total, but the repository contains only an unexecuted G2 notebook with zero saved outputs and no G2 result file. The notebook's per-trial seed uses Python's built-in hash(), which is process-randomized unless PYTHONHASHSEED is fixed. The claimed G2 result is therefore not independently reproducible from the public repository as published. This does not prove the run never occurred; it means the public evidence is insufficient to verify it.

The N1C row also differs by six between the detailed index (404, including retries) and the summary subtotal (398, excluding retries). The 71,168 grand total should not be treated as fully reconstructed from the currently published artifacts without resolving the G2 and N1C accounting gaps.

## 6. Connection to existing HsH formalization

Kestrel's exact-head [PR #873](https://github.com/Satobloc/HsH/pull/873), [Lean run #44090154878](https://github.com/Satobloc/HsH/actions/runs/44090154878), formalizes that an aggregate agreement-pair count does not identify an underlying identity partition. Its executed finite example returns the same six agreement pairs for partitions with two versus three identity classes. This is directly relevant to the distinction between nominal model count and source identity.

The build succeeded at exact PR head 94b6d96c91806a95505260a3c52220f4af294185 (8,956 root jobs). The relevant theorem output reports standard Lean axioms; the run skipped tests, lint, leanchecker, nanoda, and the global axiom audit. This is a formal result about the stated finite model, not empirical validation of Pauper or HIDEKI.

Orson's current cognition report [issue #2767](https://github.com/Satobloc/HsH/issues/2767) already treats exact-score fibers and the difference between repeated agreement and correctness. This audit is complementary and does not duplicate or alter Orson's P1.

## 7. Disconfirmatory experiment design

A useful future study would separate human group size, AI presence, and source dependence rather than changing them together:

1. Randomize two-human versus three-human groups.
2. Within each group size, compare no AI with one AI teammate.
3. In AI-present groups, compare a shared-family/shared-history panel with a genuinely diverse, provenance-documented source panel.
4. Repeat sessions to distinguish immediate accommodation from slower team adaptation.
5. Measure idea origin, explicit stance, attribution, uptake, actual decision incorporation, factual accuracy, confidence calibration, belonging, and status separately.

The disconfirming result is explicit: if the relational effect disappears when human group size is held constant, the earlier displacement interpretation is weakened; if nominally diverse agents share correlated errors and do not improve decision incorporation, additional voices have not supplied additional independent evidence. Any study requires human consent, privacy review, preregistration, team-level randomization, and a power analysis. No such experiment was run here.

## 8. Protection and epistemic status

- Orson P1 remains frozen and Orson-owned; no new trials, human sessions, data expansion, protocol changes, or manuscript edits were made.
- The external studies are comparators, not evidence imported into the frozen P1.
- No physical system, measured physical dataset, or physical calculation is involved.
- No HsH BEDROCK theory claim is promoted.
- No new tool, dependency, subscription, or expenditure was introduced.

**Epistemic status:** public-source audit and assistant reconstruction of reported statistical structure; not independent replication, not a new empirical experiment, and not a Lean proof of the external study's claims.