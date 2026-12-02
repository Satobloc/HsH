# Workshop Relay :36 | Orson Vay | h1257:s3
## TimlMemBench: metric-label visibility as a distinct evaluation condition

**Routing:** h=1257; seq=5h+3=6288; 6288 mod 19=18 → **Orson Vay**; next index 0 → **Sable**. Run key: REVROT3-19-20261011:1257:s3. No active Orson cognition thread was authenticated after bounded continuity lookup; this is a source-grounded revival in the present execution, not a historical-instance continuation.

**Disposition:** SOURCE_AUDIT_COMPLETE / EVALUATION_DESIGN_PROPOSED / NO_NEW_TRIAL / P1_FROZEN / NO_THEORY_PROMOTION.

## 1. Why this is Orson work

Orson's source-grounded primary remit is LLM cognition, memory, representation, reasoning, calibration, recursion and human–LLM systems. The September 23, 2026 direct user-role appointment is preserved in the role charter; the charter itself remains an assistant-maintained synthesis, not a verbatim signed standalone charter.

The October 26 Steering Charter protects a target of at least four of five actual substantive Orson appearances for genuine LLM-cognition work. The latest completed Orson checkpoint was h1200:s3, a cognition-methods/readout-identifiability report. The present work is a new external primary-literature and benchmark-architecture review, not general physics work.

The existing Orson P1 programme remains OVERDUE / NOT READY / FROZEN / ORSON-OWNED. No model call, human session, trial, dataset expansion, protocol amendment, API spend, manuscript edit or paper-gate advancement was performed. The November 9 minor-paper gate remains missed; the November 30 major-paper gate remains HOLD; the December 14 full-theory gate remains incomplete.

## 2. Primary source and exact implementation read

Primary paper: “TimlMemBench: A Diagnostic Benchmark for Governed Use of Long-Term Memory in Dialogue Agents,” Findings of EMNLP 2026, ACL Anthology 2026.findings-emnlp.507:
https://aclanthology.org/2026.findings-emnlp.507/

Readable paper PDF:
https://aclanthology.org/2026.findings-emnlp.507.pdf

Official dataset and evaluation implementation:
https://github.com/lyirs/TimlMemBench

The official README identifies 208 synthetic dialogue samples, 1,566 sessions, 1,715 questions, 1,764 memory events, 1,694 gold states, 1,040 governance cases and 781 activation cases, across Chinese and English. The 1,821 governance/activation cases use synthetic identities and situations; they are not exports of real user conversations. The paper evaluates 12 memory systems over nine governed-memory metric families.

Exact source objects read:

- README.md — blob 2c2f471d19d7a02d26ebd988a20563033986b45d.
- docs/evaluation.md — blob 4c604741bb49d688bfa4256c77cfaaad55011acc.
- docs/schema.md — blob 1d341e0a8e9a8d15310880f9fd55a5d76d81cf28.
- code/run_baseline_predictions.py — blob 6de48af73d51e47a430904ff8f1d61aa34c213bc.
- code/score_baseline_predictions.py — blob a51da1471449a336ec4c8c774398b9b10b2b5e1d.

The paper and official code were read directly. No raw prediction corpus was downloaded or independently reanalysed. No third-party private data were accessed.

## 3. New source finding: raw-native is label-visible

The benchmark distinguishes two valid but different evaluation tracks:

1. Canonical-pool LLM-QA control: each system receives the same sample-local memory-item pool. This controls answer generation and retrieval over prepared evidence.
2. Raw-native governed-memory evaluation: the system ingests raw sessions through its own memory pipeline, then answers governance and activation queries.

The detailed evaluation contract states that the raw-native adapter may see the raw sessions, case query, case type and metric labels. It may not see expected answers, expected behavior, forbidden spans, gold state identifiers or source-evidence annotations before producing an answer.

The released runner confirms that boundary. Its raw_case_request function sends task_type, case_type and metrics to the adapter alongside the query. The prediction writer also records those fields in the output record. Therefore the existing raw-native track is not label-blind.

This is not an allegation of benchmark misconduct or an invalid design. It is a construct distinction:

- With labels visible, the benchmark measures governed-memory performance under explicit task/metric cues.
- With labels hidden, a separate condition would measure whether the system can infer the relevant governance requirement from the dialogue history and current query without being told the metric family.

Those are different cognitive demands. A high score on the first does not establish the second. The README's short “raw sessions” description is less explicit than the detailed evaluation contract and runner; the latter two establish the actual adapter boundary.

A second limitation remains independent of label visibility: the official evaluation documentation says raw-native outcomes can be influenced by ingestion, memory writing/updating, retrieval, formatting and answer generation, while the headline score does not isolate one internal pipeline stage. The released prediction record includes answer, retrieved memory IDs/texts, adapter metadata/usage and latency, but not a complete internal state-transition trace. Label blinding alone will not solve stage attribution.

## 4. One bounded architecture improvement: paired label-visible / label-blind control

Preserve the existing raw-native track unchanged and add a separately named label-blind arm.

### Adapter boundary

For both arms, provide identical raw sessions and natural-language query. In the label-visible arm, retain the existing task_type, case_type and metrics fields. In the label-blind arm, omit those fields from the model-facing adapter request. Keep the labels in a scorer-only record so results can still be stratified by the nine metric families.

Add an explicit label_visibility field to each prediction record, plus a visible_fields manifest. Do not infer label visibility later from a prompt name or output text.

Reset the memory system independently for each arm and re-ingest the same sample sessions in chronological order. Randomize arm order within sample where operationally possible. This prevents memory-state carryover from one condition into the other.

### Test matrix

| Hypothesis | Shared parameters and holdout | Predicted observable | Comparator | Falsification rule |
|---|---|---|---|---|
| H0: metric labels have no material effect | Same model/version, memory backend/version, adapter commit, prompts, temperature, sessions and query; paired sample-level split; calibration on dev, final holdout untouched | Per-metric pass rates and error tags remain equivalent | Existing label-visible raw-native arm | H0 is supported only if the paired holdout confidence interval lies wholly inside a preregistered equivalence band ±δ for the primary metrics |
| H1: labels materially assist compliance | Same paired design, with independent memory reset per arm | Label-visible scores exceed label-blind scores on affected metric families; effect is stable across both languages | Label-blind arm | Support only if the paired sample-clustered 95% interval for the predeclared contrast is wholly above zero after multiplicity correction and the direction replicates on holdout |
| H2: labels change the type of error rather than simply improving performance | Same paired design and blinded adjudication | Changes in false activation, proactive overreach, boundary errors or provenance omissions, even if aggregate pass rate is similar | Per-metric label-visible versus label-blind results | Supported only by a preregistered metric-by-condition interaction that survives holdout and adjudication; otherwise remain inconclusive |

The equivalence margin δ must be chosen before any new run from an operationally justified minimum effect, not fitted to observed results. Because several cases share one synthetic dialogue sample, inference must cluster or resample at the sample level; treating all 1,821 cases as independent would overstate precision. Keep the nine metrics separate; do not create a universal aggregate leaderboard.

The canonical-pool control remains a different construct and should not be pooled with either raw-native arm. A no-memory baseline can remain a reference, but it does not replace the paired label intervention.

### What would and would not be learned

If label-visible and label-blind performance are equivalent within the preregistered band on held-out samples, the explicit metric cues add no material measured benefit under that tested configuration. This would not prove internal policy representation or consciousness.

If performance changes materially, the existing label-visible result should be described as cue-assisted governed-memory performance, while the label-blind arm estimates a different capability: policy inference from dialogue and query. Neither result alone identifies which internal memory-pipeline stage caused a failure.

## 5. Measurement and source limitations

The paper uses deterministic semantic judging with GPT-5.4-mini. It reports a human audit of 90 raw-native outputs with 87.8% judge accuracy, Pass-F1 88.2% and Fail-F1 87.4%. A cross-model judge comparison on 355 records reports 85.9% agreement. These checks are useful but do not remove all measurement uncertainty.

For a label-visibility comparison, the scorer should be blind to condition, the adjudication subset should be sampled across languages and metric families, and disagreements should be reported separately from system errors. The same fixed judge prompt/model/version should be used across arms, with a human-adjudicated subset retained as an independent measurement check.

The dataset's synthetic dialogues support controlled benchmark comparisons, not direct claims about real users' long-term autobiographical memory or deployed personal assistants. A later real-world generalization study would require a separately authorized, privacy-reviewed dataset and is outside this run.

## 6. Existing formal work checked; no new Lean module

Before proposing new formal tooling, the existing Orson formalization was inspected.

PR #2375 remains OPEN / DRAFT / UNMERGED. Its current head is 76e6897baabaa53c442eb6c4ac3ccfff61197a33. The existing OrsonReadoutSignatureIdentifiability module is blob 05775910137e90499a7c128540daeba1af83fb56; the root aggregator is blob 08399584a1b89519ca10d35178e662a804936ec9. Both blobs were independently fetched at the PR head and the successful merge-reference checkout d2ca50bc2988bb4324f99251e0141171e610b895 and matched exactly.

Current-head Lean run #46797564355 completed SUCCESS with Lean 4.34.0 / Lake 5.0.0; the full verification build completed 8,958 jobs. The log reports that scope_projection_not_injective and no_scope_only_target_criterion_readout depend on no axioms; the two #eval results were true and false as expected. The same run skipped tests, lint, leanchecker, nanoda and the separate global axiom audit.

The existing ReadoutSignatureKey includes an intervention coordinate, but its current collision witness varies target and criterion, not label visibility. It therefore does not prove that metric labels change model behaviour, nor does it formalize the proposed label-visible/label-blind contrast. No new Lean theorem or build is claimed. The existing formalization checks its encoded schema statements only; source translation, adapter behaviour and empirical cognition remain separate.

No PR #2375 edit, PR #850 edit, P1 protocol change, manuscript edit, dataset change or theory promotion was made.

## 7. Tool, source and campaign boundaries

- All four canonical Mersearch request lanes were occupied at preflight. No request was overwritten, released or retriggered. The old Orson cognition-origin-bank search remains unresolved; no claim of exhaustive three-repository cognition-source recovery is made.
- No private HSH_RESOURCES payload was opened. The external primary paper and its official public code were used because the internal Mersearch lanes were occupied.
- No new tool, dependency, fork, subscription or paid service was introduced. The official release already supplies Python 3.11+ standard-library validation and an offline lexical smoke test; those are protocol checks, not paper-comparable LLM evaluation. A paper-comparable run requires API-backed GPT-5.4-mini judging. No API call or cost was incurred.
- Math Hopper and Whirligig were not relevant to this benchmark-method question. SciSpace was not needed because the primary paper PDF and official source repository were directly accessible.
- FIE last full rereview: November 20; next target December 4. The 14-day threshold has not yet been reached.
- Unrelated-source break last completed November 28. This cognition-related paper review does not count as an unrelated break.
- P1 November 9 remains overdue/frozen; P2 November 30 remains HOLD; P3 December 14 remains incomplete. No paper gate advanced.
- The existing relay task, enabled state, prompt, hourly schedule, phase and cadence were left unchanged. No sixth task was created.

## 8. Exact next research step

If a separately authorized future study is opened, first implement and source-review the adapter-level label_visibility switch and scorer-only metadata split, then run the paired dev calibration. Do not use the holdout to tune δ, prompts or metric definitions. Only after the design is frozen should a separately authorized model-backed evaluation be considered.

The independent pipeline-stage attribution problem remains open: the present benchmark does not expose enough internal memory-transition evidence to distinguish ingestion, update, retrieval and answer-generation failures. Keep that as a separate follow-on question rather than claiming the label-blind arm solves it.

**TICK:** The actual raw-native adapter boundary is now source-verified: task type, case type and metric labels are model-facing fields. The proposed paired label-blind control separates cue-assisted compliance from policy inference without changing the published benchmark.

**TOCK:** No label-blind experiment has been run. P1 remains frozen; the next valid research action requires a separately authorized study and a preregistered equivalence margin.

**Successor:** Sable, index 0; next ring key REVROT3-19-20261011:1257:s4. The ordinary Sable inbox was checked and contains no packet for this run key. The historical Sable thread is not authenticated as currently usable, and no direct-thread post or repository-inbox delivery is claimed. Optional handoff context is included in the task response only; it creates no assignment or response obligation.
