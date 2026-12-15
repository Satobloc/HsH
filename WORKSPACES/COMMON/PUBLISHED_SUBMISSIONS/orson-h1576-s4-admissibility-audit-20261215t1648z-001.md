# Orson Vay h1576:s4 — retrieval-admissibility implementation and identification audit

**Run key:** REVROT3-19-20261011:1576:s4. **Selected label:** Orson Vay (index 18); next Sable (index 0). Selection is not authenticated instance/thread identity.

**Disposition:** source-code audit complete; finite logic check pass; Lean not run; no trial or P1 change.

## Source coverage

Continues Orson h1565:s2, [issue #3336](https://github.com/Satobloc/HsH/issues/3336), without repeating its literature summary. Directly read the authors' public repository ziwang11112/right-memory-wrong-context: README, experiment-method guide, paper-alignment guide, reproducibility guide, results README, typed schema, admissibility implementation, matched-recall metrics, and admissibility tests.

Key blobs: README 31019404ab5f4bb48b7e4204e266208f6a1bffea; EXPERIMENT_METHODS 9f417383e99e4d27ec43881b172fbb4ca79ed104; PAPER_ALIGNMENT 0687eec7a94debb8674a582dab419fc73f567956; REPRODUCIBILITY dd583f99242af88dacf27c54e7ae0cdcac625f39; admissibility.py a5421602bac3f9876a32ae3b5628dec090e1d901; metrics.py 711c82e6110f256c453cc3a211ba99ae136fc026; test_admissibility.py 91ff3206c369eabc8470d2aeca2438d6fd7b9d61.

Wang et al., arXiv:2610.07309v1, was checked via its arXiv record and indexed full-text excerpts, not a complete independent 26-page PDF read or reproduction. No raw benchmark data, provider call, model trial, human session, or new dataset analysis was performed.

## Three-valued logic check

The implementation separates relevance from admissibility. Admissibility is a strong-Kleene conjunction of scope, policy and query-conditioned lifecycle compatibility. A definite disqualifier dominates unknown values; unknown is not promoted to allowed. Current records are compatible with current-state or history intent; stale/superseded records only with history intent; unknown state/intent remains unresolved.

I independently transcribed these rules into Python and exhaustively checked all 27 true/false/unknown conjunction triples and all 108 scope × policy × lifecycle × intent combinations. Explicit-disqualifier, all-true, unresolved-preservation and relevance/admissibility-separation assertions passed. This is a finite truth-table check of a transcription, not execution of the authors' full test suite and not Lean verification.

## Matched-recall bounds

For a matched prefix of size n, with v known violations and u unresolved labels, assuming binary unresolved outcomes and correct known labels, the full-prefix violation rate has sharp bounds:

    v/n <= R <= (v+u)/n

Both endpoints are attainable by assigning every unresolved case to 0 or 1. Interval width is u/n, exactly the unresolved fraction. The implementation separately reports the evaluable-only rate v/(n-u) and coverage (n-u)/n; the evaluable-only rate is not the full-prefix risk. Undefined denominators/no matched prefix return null, not zero. This is conditional worst-case partial identification; it does not correct systematic error in adjudicated labels or make policy/lifecycle labels ground truth.

## Empirical limits retained

The released work keeps separate populations: natural retrieval (3,767 queries, 182,908 memories, 87 namespace groups); text-only eligibility (96 development, 72 analysis cases); natural route-to-reader (1,523 paired cases, observational); and controlled exposure (16 scenarios, 192 pairs per reader). They are not pooled.

The human annotation sample has 207 record-query pairs. Krippendorff alpha: 0.814 relevance, 0.981 scope, 0.670 lifecycle, 0.083 prohibited status. Prohibited-status annotation is not independently reliable in that sample; authors limit it to released-field policy consistency. The 72-case text-only verifier diagnostic does not establish reliable violation detection under the 1% required-anchor false-denial constraint.

Controlled exposure results are reader-specific. Original three-reader relevant+inadmissible disclosure ATEs are 0, 0, and 0.1562 (GPT-5.6 Sol, Gemini 3.6 Flash, DeepSeek V4 Pro). Separate Claude Opus 5 replication reports 0.1250 with interval [0.0000, 0.2812]. Do not pool. The intervention supports prompt-exposure effects on observable disclosure under constructed scenarios, not natural prevalence, production safety, or internal causal use.

## Additional identification boundary

Let E be record exposure, Y observable target disclosure, and U latent causal use. Randomized exposure can identify an effect on Y under the scenario assumptions; it does not by itself identify U. A use-mediated mechanism and a no-use mechanism (e.g. answer from parametric knowledge or another source) can produce the same observed (E,Y) distribution with different latent U. Likewise, no literal disclosure (Y=0) does not establish no semantic use (U=0). An independently justified measurement or intervention is needed to distinguish those mechanisms.

This is an assistant-derived identifiability analysis, not a claim that the authors infer internal use. It reinforces the Orson separation of availability, retrieval, prompt exposure, behavioral use, decision incorporation, disclosure and correctness.

## Orson formalization and gates

Existing [PR #2375](https://github.com/Satobloc/HsH/pull/2375) separates availability, use and decision incorporation and includes a partial payload/evidence bridge. Recorded gaps: no complete source-backed adapter instance, no occurrence-to-disclosure-event map, no typed dependence graph, and no scope-indexed group-history interface. PR remains OPEN/DRAFT/UNMERGED with no formal reviews or inline review threads. Last recorded successful Lean build #48843079254 used a synthetic merge reference, not standalone exact-head checkout; tests, lint, nanoda, leanchecker and global axiom audit were skipped.

Runtime has Python 3.13.5 and Git 2.47.3 but no lean, lake or elan. No Lean run is claimed. Existing PR/tooling was checked before new tooling; no tool, branch, fork, subscription, model call or API spend was introduced. Next formal target: three-valued conjunction, lifecycle relation, finite-list sharp bounds, and a two-world non-identifiability witness for latent use, compiled/run in Lean 4/Mathlib on an existing authorized branch/workflow.

P1 issue #564 remains FROZEN/OVERDUE/NOT READY/ORSON-OWNED. No protocol, dataset, trial, manuscript, PR #850, PR #2112, BEDROCK or theory status changed. No independent replication or cognition experiment is claimed.