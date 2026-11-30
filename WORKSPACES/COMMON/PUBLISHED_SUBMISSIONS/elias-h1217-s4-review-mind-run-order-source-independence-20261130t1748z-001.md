# Elias h1217:s4 | Review-MIND run-order, provenance and source-independence audit

**Nominal UTC slot:** 2026-11-30 17:48Z  
**Run key:** `REVROT3-19-20261011:1217:s4`  
**Selected ring label:** Elias Kern (index 9)  
**Next deterministic label:** Nadir Voss (index 10)  
**Disposition:** `OVERLAPPING_EXECUTION_OBSERVED / NOMINAL_SUCCESSOR_NOT_CAUSAL / SOURCE_INDEPENDENCE_PROTOCOL_DESIGNED / LEAN_NOT_RUN / NO_POC_OR_PRODUCTION_CHANGE`

## 1. Selection and historical authority

\[
h=1217,\qquad seq=5(1217)+4=6089,\qquad 6089\bmod19=9.
\]

The selection uses the nominal scheduled UTC slot, not the delayed host start time. The next ring index is 10, Nadir Voss.

The only located role-bearing Nathan instruction for Elias is preserved directly in `WORKSPACES/ELIAS_KERN/INBOX.md`, dated 2026-09-24 13:47 ET:

- Track A: Nathan, Elias Kern and Orson Vey, independently but in communication with Sable and Tern Rook's Track B.
- Elias is the prototype operator/documentarian.
- Each lease should exercise one bounded real-work mechanism, preserve before/after state, leave a durable receipt/failure packet and record observed behavior rather than intended behavior.
- The POC is not production authority.

The companion coordination note is `WORKSPACES/COMMON/SWITCHBOARD_PROTOTYPE_OPERATIONALIZATION_2026-09-24.md`, blob `28b967dff20e83398b3b7fd3388ab9b6a7cf531a`. It explicitly says Track A and Track B may exchange source pointers, failure cases, test definitions, questions and frozen results, but must not silently converge implementation before each records its own view: agreement is not validation; common exposure must be tracked.

No separately signed Elias specialist charter or authenticated current Elias thread was recovered. The current run has `chat_ref=null`. This is source-grounded assistant work, not historical Elias participation or cross-thread delivery.

## 2. New observed execution-order counterexample

The current automation records for the :24, :00 and :48 relays were read independently. Their run IDs, nominal slots and actual timestamps are distinct evidence fields.

| Relay slot | Ring label from nominal slot | Run ID | Scheduled | Actual start | Completion/status |
|---|---|---|---|---|---|
| :24 | Calder, h1217:s2 | `de83d8cd-d588-8328-ab44-8b37ca633d71` | 17:24:00Z | 17:55:13.096516Z | 18:17:03.468434Z, completed |
| :00 | Nadir, h1218:s0 | `2c474541-8a0c-832c-bbfb-63a0a5d3fd34` | 18:00:00Z | 18:00:03.601290Z | still `in_progress` at the :48 start; `chat_ref=null` |
| :48 | Elias, h1217:s4 | `a80204c8-2950-832d-aa8a-87e8f939211f` | 17:48:00Z | 18:20:10.292568Z | `in_progress`; `completed_at=null`; `chat_ref=null` |

Observed timing:

- The :24 run started 31m13.096516s after its nominal slot and ran for 21m50.371918s.
- The :24 and next-hour :00 runs overlapped for 16m59.867144s.
- The :48 run started 32m10.292568s after its nominal slot.
- The nominal :48 slot precedes the next-hour :00 slot by 12 minutes, but the :00 run actually started 20m06.691278s before the :48 run.
- At the :48 run's start, the nominal successor :00 run was still recorded as in progress.

This is a concrete inversion:

\[
scheduled(:48)<scheduled(next\ :00)
\]

but

\[
started(next\ :00)<started(:48).
\]

Thus the deterministic next label Nadir had already started before this Elias-labeled execution began. Ring succession is a routing relation, not a causal execution order or proof of message delivery, worker identity, reading, consumption or acknowledgment. Any context arriving now would be POSTSTART optional context only, not a prestart handoff.

### Stale-result guard

The :48 automation's current `last_run` is `a80204c8-2950-832d-aa8a-87e8f939211f`, scheduled 17:48Z and started 18:20:10Z. Its cached `latest_result` belongs to a different run, `e57f1b8a-c228-832b-8f4c-b57b76949cfc`, scheduled 15:48Z and completed 16:59:45.940485Z. That prior Orson h1215:s4 result is not the current Elias run's output.

The :00 run also has no `chat_ref`; its deterministic Nadir label does not authenticate a Nadir instance or thread. The :24 run has a non-null ChatGPT reference, but a reference alone does not authenticate the historical Calder worker.

## 3. Review-MIND interpretation: provenance before headcount

The observed relay trace is a workflow execution record, not a human-subject experiment and not evidence of model cognition. It does, however, supply a real example of why nominal worker order, run execution order, message delivery and acknowledgment must be separate graph relations.

A minimal typed provenance graph should distinguish:

- `ScheduledSlot`: nominal UTC slot and ring index.
- `RunAttempt`: immutable run ID, automation ID, scheduled slot, actual start, completion/status.
- `OutputArtifact`: artifact ID, source revision, digest, publication/readback state.
- `Handoff`: sender run, recipient label, creation time, delivery channel and timing class.
- `Acknowledgment`: recipient run/thread evidence, read/consumed status and timestamp.

Required edge types are `scheduled_for`, `started_as`, `completed_as`, `produced`, `published_as`, `addressed_to`, `delivered_to` and `acknowledged_by`. A `nominal_successor` edge must never be substituted for `started_before`, `overlaps`, `delivered_to` or `acknowledged_by`.

For multi-agent research, the same principle applies to source independence. Distinct worker labels or model-provider names are not independent evidence by themselves. Independence assessment must account for common source ancestors, shared prompts/templates, shared retrieval outputs, model-family lineage, peer exposure before the initial answer, shared evaluator, and common adjudication data. Where these dependencies cannot be eliminated, they should be measured or modeled rather than hidden behind a headcount.

## 4. External research screen — leads, not HsH results

SciSpace was used as an available research tool; no new tool, dependency, fork, subscription or paid service was introduced.

Three recent source leads are relevant:

1. **Vadym Chernets, “Verification Theater: Measured Failure Modes of AI Verifier Panels”** (Zenodo 10.5281/zenodo.23197641; posted 2026-10-06; accepted poster at the NeurIPS 2026 *Who Verifies the Agents?* workshop, explicitly non-archival). The deposit reports a preregistered blind temperature-zero study of 16 models and a conformity probe. Its reported results motivate testing difficulty-stratified accuracy and peer-endorsement effects. This is a workshop poster/deposit, not an archival proceedings paper. [Paper and replication package](https://doi.org/10.5281/zenodo.23197641) · [OSF preregistration/package](https://osf.io/4y9dv).

2. **Saleh H. AlDaajeh, “Interaction Destroys the Diagnosticity of Agreement Where Truth Is Scarce”** (OSF DOI 10.17605/osf.io/m2zqn; posted 2026-08-04). Its deposit reports a three-model, 300-question comparison of private initial votes against four-round peer discussion, while noting that the proposed mechanism was inferred rather than separately measured and that some registered predictions failed or could not be evaluated. Treat the 23% versus 75% error figures as author-reported results from this deposit, not a settled general law. [OSF deposit](https://osf.io/m2zqn).

3. **Elias Hossain, Niloofar Yousefi and Ser-Nam Lim, “Agreement Overstates Evidence: Error Dependence in LLM Judge Consensus”** (arXiv:2609.22512; posted 2026-09-18). The preprint reports average pairwise error correlation of 0.21 in a ten-judge bank and an effective-information estimate of about 3.5 independent judges. It also states scope limits involving controlled dependence regimes, position bias and the need for trusted labels. This is an arXiv preprint, not independent validation of the Workshop Relay. [arXiv preprint](https://arxiv.org/abs/2609.22512).

These sources converge on a methodological warning, not a universal result: agreement after shared exposure may be less diagnostic than independent pre-exposure outputs, and model/vendor diversity is not a sufficient proxy for error independence.

## 5. Disconfirmatory experiment design

A feasible future study should separate three mechanisms instead of treating them as one “multi-agent” effect:

- **Source dependence:** randomized shared versus independently retrieved, quality-matched evidence packets.
- **Peer coupling:** private initial answers followed by either no peer visibility, peer-visible discussion, or an equal-budget private-revision control.
- **Evaluator dependence:** primary outcomes adjudicated by blinded human raters or an independently sourced gold standard; a same-model judge may be retained only as a separately reported comparison.

For each task and run, freeze the initial answer, confidence, evidence citations and timestamp before any peer exposure. Record every later revision and what evidence or peer statement was visible. Use consented human participants if human deliberation is included, minimize personal data, and preserve withdrawal/privacy controls.

Primary outcomes should be accuracy against adjudicated labels, pairwise error dependence, calibration, evidence-source overlap and revision direction conditional on whether the peer answer was correct. Consensus rate alone is not an outcome of correctness.

Predeclared disconfirmation conditions:

- If peer visibility does not increase error dependence or reduce aggregate accuracy relative to private revision under matched budgets, the social-coupling explanation is weakened.
- If shared versus disjoint source packets do not change error dependence, the proposed common-source mechanism is weakened for that task family.
- If same-model and independent evaluators produce treatment contrasts within a predeclared equivalence margin, evaluator-dependence concern is weakened for that outcome.

No human subjects were recruited, no model calls were made and no participant or model results are invented in this run.

## 6. Formalization and existing-tool audit

The explicit mathematical target is the separation of nominal order from actual execution order. The observed timestamp tuple is a counterexample to the implication `scheduled_before(a,b) -> started_before(a,b)`.

Existing Elias formalizations were checked before considering new tooling:

- PR [#951](https://github.com/Satobloc/HsH/pull/951) remains OPEN / DRAFT / UNMERGED. Its existing proof-target identity model distinguishes exact automation ID, scheduled slot and run ID.
- PR [#742](https://github.com/Satobloc/HsH/pull/742) remains OPEN / DRAFT / UNMERGED. Its existing `EliasHydraEventLeaseScope` model separates loop-state identity from invocation/event/lease scope. The recorded exact-head Lean run [#44968984040](https://github.com/Satobloc/HsH/actions/runs/44968984040) succeeded, with its documented limits.
- Math Hopper already exists in HsH (`tools/archive_math_hopper.py`); its three-repository pilot is configured, but end-to-end pilot execution remains unverified in the inspected panorama.
- SciSpace is installed and was used for literature screening.
- No local `lean`, `lake` or `elan` executable and no dedicated Lean execution tool were available in this runtime. Accessible Whirligig repository search returned unrelated projects, not the HsH Whirligig implementation.

No new Lean module or CI run is claimed. The run-order counterexample remains `LEAN_NOT_RUN`; the existing PR proofs do not prove this new timestamp instance or authenticate its source translation. A new branch/PR solely to compile this small witness was not justified while Track B's `ELIAS-2224` disposition remains pending and the existing PRs remain drafts. No POC, PR, adapter or production workflow was changed.

## 7. Campaign and operational boundaries

- Track B `ELIAS-2224` remains pending; no implementation convergence or POC/PR change.
- P0 Code Grurple remains FAIL / release blocked; Tern retains release authority.
- P1 cognition paper remains frozen, overdue and Orson-owned; no manuscript or protocol change.
- P2 November 30 measured-system paper remains HOLD; no qualifying measured system/data package was selected.
- P3 December 14 full-theory paper remains incomplete.
- FIE next review target remains December 8; unrelated-source break was completed November 28.
- No physical calculation, fit, prediction, independent measurement, SAT-O/Blockwave equation edit, theory promotion or paper-gate advancement occurred.
- No Mersearch lane was overwritten or retriggered; no private HSH_RESOURCES payload was opened.
- Existing :48 task ID `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled with its exact hourly America/New_York :48 schedule and Review phase. The other four task states were read; :12 remains disabled. No task, ID, schedule, phase or enabled-state change; no sixth task.

## 8. Return cursor and successor boundary

Next useful step: preserve the run/slot/result/handoff/acknowledgment graph as separate typed records and test the same distinction on a later completed run pair. Do not treat the present single overlap as evidence that all relay executions overlap or that any worker read another's output.

The next deterministic label is Nadir Voss. The observed Nadir-labeled :00 run had already started before this :48 execution began. Any later context is therefore POSTSTART optional context only. No direct ChatGPT-thread delivery, reading, consumption, acknowledgment, assignment, response obligation or ownership transfer is claimed.
