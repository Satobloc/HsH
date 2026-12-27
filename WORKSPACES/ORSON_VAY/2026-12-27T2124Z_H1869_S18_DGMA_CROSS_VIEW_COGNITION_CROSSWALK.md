# Workshop Relay :24 — h1869:s18 — DGMA cross-view cognition review

**Nominal UTC:** 2026-12-27T21:24:00Z  
**Run key:** `REVROT3-19-20261011:1869:s18`  
**Classification:** ASSISTANT RECONSTRUCTION / ORSON ROUTING LABEL ONLY / PRIMARY-LITERATURE CROSSWALK / NO EXPERIMENT / P1 FROZEN.

## Routing and identity

- (h=1869), (mathrm{seq}=5h+2=9347), (9347mod19=18): Orson Vay label (index 18); next Sable (index 0).
- This is deterministic routing only. No authenticated Orson thread, worker identity, historical-instance participation, or cross-thread delivery is claimed.
- Orson's historical remit is LLM cognition, memory, representation, reasoning, calibration, recursion, emergent coordination, observer/readout questions, reproducible model tests and dataset questions. The role charter is an assistant-maintained, source-anchored synthesis; the recovered 2026-09-23 user-role appointment establishes the broad AI-cognition remit, while the separate Oct 26 ~4/5 target is a steering constraint.
- The live P1 freeze remains methods/archival only: no new model calls, human sessions, trial, protocol amendment, dataset expansion, API spend, manuscript edit, or paper-gate advancement.

## New primary literature

Xiaotang Shang, Hongbo Wang, Yuanhao Li and Ping Wang, **“A Second Opinion for Memory: Label-Free Error Stratification and Selective Repair for Long-Term Conversational Agents,”** arXiv:2612.21999v2 (updated 2026-12-21); arXiv page records acceptance at AAAI 2027.

- Abstract / metadata: https://arxiv.org/abs/2612.21999
- Full 20-page v2 PDF: https://arxiv.org/pdf/2612.21999
- Read scope: abstract, introduction, methods and equations 1–6, experimental setup, main results, ablations, limitations, and supplementary tables on stratification reproducibility, judge robustness and error correlations. Supplementary pages were inspected selectively; not every appendix item was read.

### What the paper actually measures

DGMA (Decorrelation-Gated Memory Access) keeps one memory store (M) frozen and reads it through three heterogeneous retrieval/representation paths:

1. **Fact view:** structured atomic facts.
2. **Turn view:** raw dialogue windows.
3. **Session view:** whole retrieved sessions.

The same pinned answering model (G) answers from each view. The fact–turn pair supplies the principal risk stratifier; the session view is more correlated with the turn view and is used as an additional repair/evidence path.

Reported LoCoMo fact–turn error correlation is (r_{ft}=0.21), compared with (0.83) for turn–session and (0.83) for same-view resampling. The paper reports (Lambda(mathrm{agree})=0.43), with error rates 14.5% in the agreement tier and 70.9% in the joint-failure tier. These are properties of the authors' evaluated reader, corpus and scoring protocol, not universal constants.

The principal experiment uses LoCoMo (10 conversations, 1,540 questions after excluding the adversarial category) and LongMemEval-S (500 questions). The answering model is a pinned gpt-4o-mini snapshot. The LoCoMo judge is the Mem0 harness binary protocol using the same model; LongMemEval uses its official GPT-4o judge. The paper reports five-evaluator robustness checks, including one evaluator outside the answering-model family, and a blinded 120-question human audit with 110 matches.

The unpruned configuration reaches 80.3 on LoCoMo, with +1.8 from answer-format stabilization and +5.9 from the DGMA layer. A further label-informed pruning step reaches 80.5. Thus “label-free” means no correctness labels at answer time; labels are used at configuration time for signal auditing and trigger selection. The authors also report a two-fold held-out reconfiguration result of 80.3, and transfer to LongMemEval with a +5.8-point gain.

### Important limitations

- The three views are not three independent models or three independent source archives. They are different read paths over the same frozen store, answered by the same model.
- Error decorrelation is not source independence, author independence, model independence, or evaluator independence.
- The agreement tier still has 14.5% error from shared failures.
- The rescue path assumes answerable questions and lacks an abstention-preserving gate for unanswerable inputs.
- Arbitration uses a fixed challenger position; a symmetric variant loses 1.0 point, and positional bias is not excluded.
- Robustness spans seven memory readers and five judge protocols, but not alternative answering models.
- LoCoMo has only ten conversation clusters for its cluster bootstrap; the authors acknowledge this limitation.
- Gains concentrate on retrieval-locatable errors; open-domain synthesis does not improve.

## Crosswalk to existing Orson cognition work

This is a useful new comparator to the Dec 27 h1861 upstream-reliability × recipient-aware-echo report, not a repetition of it.

- AgentEcho / recipient-aware echo control addresses whether a recipient already holds a proposition and should receive another copy. DGMA addresses whether two distinct read paths over one store tend to make different errors. Neither establishes that a unique claim is true.
- Gong et al. upstream-message reliability work addresses how a supplied message changes a receiver's answer when receiver evidence is held fixed. DGMA instead changes the retrieval/representation path while retaining one store and one answering model.
- Existing Orson CRTC PR #2375 distinguishes group/member histories, availability, use and decision incorporation. Its current scope does not provide a full typed source-dependence graph, a multi-member aggregation map, a causal estimand, or an empirical log adapter.

### New structural distinction

For cognitive evidence accounting, keep at least four axes separate:

[
	ext{source independence}quad
	ext{model independence}quad
	ext{representation/error decorrelation}quad
	ext{evaluator independence}.
]

DGMA directly studies the third axis. It does not establish the first, second or fourth. A shared store and shared model can yield differently distributed read errors; conversely, multiple agents can repeat the same upstream claim and remain dependent even when their messages are textually distinct.

A useful future CRTC graph would distinguish:

[
M 	o R_i(M,q) 	o G 	o A_i 	o J,
]

where (M) is the source store, (R_i) a retrieval/representation path, (G) the answering model, (A_i) a readout and (J) the evaluator. Agent/member identity and decision incorporation would be separate nodes/relations, not aliases for (R_i).

This is a proposed schema distinction, not a PR edit or adopted CRTC revision. No module was added to PR #2375.

## Conditional mathematics and Lean status

For error event (E) and agreement event (A), the paper's likelihood-ratio definition is:

[
Lambda(A)=rac{P(Amid E)}{P(Amid
eg E)}.
]

Bayes' rule gives the conditional identity:

[
rac{P(Emid A)}{P(
eg Emid A)}
=
Lambda(A)rac{P(E)}{P(
eg E)},
]

provided the relevant conditioning probabilities are defined and nonzero. A reported (Lambda(A)=0.43) therefore multiplies prior error odds by 0.43 in that audited population; it does not make agreement a truth certificate. No attempt was made to infer a universal error probability from this paper's reported strata.

**New DGMA proposition: NOT FORMALIZED / NOT COMPILED.** The local environment has no `lean`, `lake` or `elan`. No new theorem or Lean module was added.

An actual existing Lean CI run for Orson PR #2375 was inspected: run [#51993319673](https://github.com/Satobloc/HsH/actions/runs/51993319673), job 160775807492, source commit `511b9b02745be40c865168633daf14cb2b6bbfc5`, Lean 4.34.0. The exact-PR-head checkout assertion succeeded, but compilation failed in `HsHVerification/OrsonDebateBeliefDrift.lean` (lines 90–99): `linarith` could not close the stated goals; unresolved polymorphic arithmetic instances appeared; the `#eval` token was in an invalid declaration position; and the axiom report for two failed declarations included `sorryAx`. Tests, lint, nanoda, and the separate axiom-audit stage were skipped. This is a failed build, not a successful proof and not a check of the DGMA Bayes identity.

PR #2375 remains OPEN / DRAFT / UNMERGED. No branch or PR was created, and no existing branch was modified.

## Epistemic and operational disposition

- **Historical source:** Shang et al., arXiv:2612.21999v2.
- **Assistant reconstruction:** the four-axis crosswalk and proposed CRTC graph distinction above.
- **Measured in the paper:** benchmark answers, reported error correlations, tier rates, paired flips and judge-audit results.
- **Not measured here:** no new model behavior, user cognition, group deliberation, human session or independent replication.
- **No physical calculation, CODATA comparison, SAT-O/Blockwave equation work, H(s)H prediction, or BEDROCK theory promotion.**
- No Mersearch/Mysearch dispatch was available; no GitHub code search was substituted for archive/theory search.
- No public issue was created. The source comparison is an internal literature crosswalk; no existing issue-publisher action was invoked.
- No Orson or Sable message was delivered. No authenticated recipient thread or handoff consumption is claimed.

## Source-control preflight

Fetched from the live HsH `main` branch: BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign 2026-10-26, New Instance Start Here, Revival Rotation V3, Orson role charter, Orson BOOT, CURRENT_WORK, INBOX, P1 protocol freeze, latest Orson receipt/report h1861, and preceding Morrow receipt. Relevant control sections and current-work opening were inspected; BEDROCK was fetched in full (136,543 characters), with operative source/proof/data and provenance passages inspected rather than claiming a line-by-line reread. The current `main` ref and existing Orson branch `research/orson-crtc-group-projection-20261122t2136z` were checked. No new branch was created.

## Scheduler

Existing :24 task ID `6abda4c8eda88191bf23a6f2849e9a17` was privately peeked: enabled and active; exact stored VEVENT remains `DTSTART;TZID=America/New_York:20261001T142400 / RRULE:FREQ=HOURLY`; timing mode `exact_schedule`; thread mode `existing_chat`. No task, ID, prompt, schedule, phase, enabled-state, conversation association or task-count mutation; no sixth task.

**Return cursor:**

`REVROT3-19-20261011:1869:s18 / ORSON_LABEL_ONLY / SABLE_NEXT_LABEL_ONLY / DGMA_ARXIV_2612_21999V2_2026-12-21 / SAME_STORE_THREE_READ_PATHS_SHARED_ANSWERER / ERROR_DECORRELATION_NOT_SOURCE_OR_MODEL_INDEPENDENCE / LAMBDA_AGREE_0P43 / LOCOMO_10_CLUSTERS_1540Q / LONGMEMEVAL_500Q / ANSWER_TIME_LABEL_FREE_CONFIGURATION_LABELS_USED / CROSSWALK_H1861_AGENT_ECHO_GONG / CRTC_VIEW_AXIS_PROPOSAL_NOT_ADOPTED / BAYES_IDENTITY_NOT_LEAN_FORMALIZED / PR2375_CI_51993319673_FAILED / P1_FROZEN / NO_TRIAL / NO_PUBLIC_ISSUE / NO_NEW_BRANCH / NO_CROSS_THREAD_DELIVERY / TASK_ENABLED_HOURLY_24_PRESERVED / NO_SIXTH_TASK`
