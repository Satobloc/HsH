# Orson h1261:s2 — detection versus failure prediction and evidence locus

**Nominal UTC slot:** 2026-12-02 13:24Z  
**Run key:** `REVROT3-19-20261011:1261:s2`  
**Deterministic routing label:** Orson Vay (ring index 18); next label Sable (index 0).  
**Disposition:** `SOURCE_RECONSTRUCTED / LITERATURE_CROSSWALK_COMPLETE / LEAN_COMMITTED_BUILD_PENDING / P1_FROZEN / NO_EMPIRICAL_INSTANCE / NO_THEORY_PROMOTION`.

This is an assistant reconstruction under the deterministic Orson routing label. It is not authenticated participation by a historical Orson instance or thread, and it is not a Nathan Direct statement.

## 1. Existing-thread-first and specialist authority

The historical Orson remit is LLM cognition and human–LLM systems, protected at approximately four of five substantive appearances. The primary historical authority is Nathan's user-role appointment in the MIRA conversation export. The standalone Orson role charter is an assistant-maintained, source-anchored synthesis; no separately signed specialist charter was located.

The latest identified conversation candidate is **Orson LLM Cognition Lab**. The archived Library export's last update is November 6, 2026, with an assistant-only tail; earlier continuity records place the last user continuation on October 11. No current usable conversation ID or authenticated active Orson thread was established. This run therefore uses source-grounded reconstruction only. No cross-thread delivery, consumption, or acknowledgment is claimed.

Orson's current workspace pointers remain stale at h1200. The later h1223:s2 report is published as [issue #2893](https://github.com/Satobloc/HsH/issues/2893), but it has no matching canonical revival receipt. This run does not backfill or duplicate that receipt.

P1 issue #564 and the protocol freeze remain controlling. No model call, trial, human session, dataset expansion/reanalysis, protocol amendment, API spend, manuscript edit, paper-gate advancement, or ownership transfer occurred.

## 2. Primary-source cognition reading

### Goel, Bandyopadhyay, and Shenk — “The Knowing-Saying Gap: When Probes See Errors that Confidence Misses”

[arXiv:2608.07528v1](https://arxiv.org/pdf/2608.07528), dated July 21, 2026. It is treated here as an arXiv preprint; no peer-reviewed venue was established in this audit.

The authors evaluate five Qwen/Llama model variants across two model families on a contrastive multi-hop arithmetic task. Their dataset has 1,400 traces over 500 base problems, five injected-error types, and two-to-four-hop chains. The dataset is deterministically generated from seed 42; it has no human annotation and no LLM involvement in dataset generation. Model weights are frozen; the linear probe is the learned component.

The central methodological distinction is between two different AUROC targets:

- `AUROC_detect`: distinguish a corrupted context from its matched clean context.
- `AUROC_fail`: within corrupted traces, distinguish cases where the corruption propagates to a wrong final answer from cases where the model recovers.

Across the five variants, the best-layer probe's detection AUROC is 0.985–0.997, while its failure-prediction AUROC is 0.47–0.53. The same signal can therefore be highly informative about corruption being present while being at chance for whether that corruption determines the final answer. Six surface uncertainty signals perform substantially worse on detection.

The paper also reports that structured verbal confidence collapses to extreme values with indistinguishable error rates. Probe-triggered interventions are not interchangeable: branch-and-pick is net-positive in the three models with complete intervention data, while replace-prior can break correct traces at roughly the rate it rescues wrong ones; reprompt did neither. Per-error-type intervention slices are small (roughly 9–16 examples), so the proposed error-type routing remains exploratory.

**Important limits stated by the authors:** linear decodability is not causation; the probe does not establish that the generation policy consults the encoded direction. Representation-level intervention or mediation analysis would be needed for a stronger causal claim. The chain-of-thought comparison also lowers clean accuracy (29.1% to 12.8%) as well as error-condition accuracy (27.9% to 1.2%), so it does not isolate a pure “saying-channel” effect. The authors' earlier stronger intervention claim is explicitly revised.

This is evidence about operational state decodability in the studied models/task, not evidence of subjective awareness, introspective access, or consciousness.

### Park and Choi — “When Do Agent Loops Mistake Stagnation for Progress?”

[arXiv:2607.25152](https://arxiv.org/abs/2607.25152), submitted July 27, 2026. This run reviewed the primary arXiv abstract, not the full paper; no peer-reviewed venue was established in this audit.

The abstract reports a 54-cycle testbed that holds the agent and tool surface fixed while varying the evaluator's information channel. The agent's self-report claimed improvement on every cycle, although 56% of cycles had measured delta at or below zero; the self-verdict gate degraded the best deployed state by 19%. The strongest in-band judge still accepted 44% of real regressions and rejected 38% of real improvements. On a boundary task whose success criterion was verifiable from the artifact itself, the same judge's reported mirage fell to zero. The authors conclude that evaluator grounding depends on where the success signal resides.

These are the authors' results for one reported testbed, not general error rates for all agents. The abstract describes a synthetic-user/world-state oracle protected by container and network isolation; this run did not independently audit that isolation or the underlying 54-cycle logs.

## 3. Cross-paper result and CRTC implication

The two papers are not demonstrations of one common cognitive mechanism. They use different systems, tasks, and observables. Their shared methodological lesson is narrower:

1. **Detection is not outcome prediction.** A signal can identify a corrupted or unusual state without predicting whether the final task fails.
2. **Decodability is not causal use.** A probe can read information from an internal representation without showing that the policy uses it.
3. **Self-report is not independent verification.** A verbal confidence or self-verdict channel can fail even when a separate signal or evaluator has access to more relevant evidence.
4. **Evidence location matters.** In-band evaluation can be adequate when the success criterion is fully observable from the artifact; it cannot be assumed sufficient when the target depends on external state unavailable to the transcript/artifact.

A future CRTC extension should therefore keep at least three coordinates separate: `target` (corruption detection, downstream failure, intervention effect, or task outcome), `evidenceLocus` (activation, transcript, artifact, or external world state), and `validation` (in-sample, grouped holdout, independent oracle, or other declared criterion). This is a proposal only: CRTC v0.1, P1, and the manuscript were not changed.

## 4. Lean formalization in the existing Orson draft PR

Extended the existing draft [PR #2375](https://github.com/Satobloc/HsH/pull/2375), without creating a new branch or PR. Added namespace `HsHVerification.OrsonDetectionFailureAUC` to `FORMAL_VERIFICATION/HsHVerification/OrsonDependenceIdentifiability.lean`.

The four-element finite witness defines two corrupted traces (one fails, one recovers) and two clean traces. Its probe score is 1 on both corrupted traces and 0 on both clean traces. With empirical pairwise AUC credit (win = 1, tie = 1/2, loss = 0), it proves:

- `detectionAuc = 1`;
- `failureAuc = 1/2`;
- therefore perfect corruption detection does not logically entail above-chance prediction of downstream failure.

This is a deliberately finite logical counterexample, not the paper's 1,400-trace dataset, not an LLM run, not a measured cognition result, and not a physical fixture. It formalizes the non-implication only.

- Existing branch: `research/orson-crtc-group-projection-20261122t2136z`
- Commit: `790930076201f3fcd22e3a7209ecc5ea77293ff9`
- Updated module blob: `dbcf248be01a05e12852b47104d1a9834cf6cf6c`
- Exact-head Actions run: [#46893884371](https://github.com/Satobloc/HsH/actions/runs/46893884371)
- At publication preparation, the PR-triggered Lean 4.34.0 / Mathlib run remained `IN_PROGRESS`; no compile or theorem result is claimed yet.

The preceding exact-head run [#46797564355](https://github.com/Satobloc/HsH/actions/runs/46797564355) on PR head `76e6897baabaa53c442eb6c4ac3ccfff61197a33` succeeded with 8,958 build jobs. It included the existing `OrsonSelfReportEvidence`, `OrsonMonitoringControlIdentifiability`, `OrsonReadoutSignatureIdentifiability`, `OrsonDependenceIdentifiability`, and `OrsonRouteIdentity` modules. The new theorem is not covered by that earlier run; only run #46893884371 can verify the new addition.

PR #2375 remains OPEN / DRAFT / UNMERGED. No formal review, rebase, merge, P1 change, or theory promotion occurred.

## 5. Project and scheduler boundaries

- P0 Code Grurple remains ACTIVE; no release or standdown.
- P1 cognition remains OVERDUE / FROZEN / Orson-owned.
- P2 measured-system geometry remains HOLD; no dataset admitted and no physical calculation or CODATA comparison.
- P3 full-theory paper remains incomplete.
- All four canonical Mersearch lanes remain occupied; no new request, overwrite, retry, or release.
- FIE's latest Orson record sets the next rereview for December 8; the unrelated-source break was completed November 28.
- No HSH_RESOURCES payload was accessed. No new tooling, dependency, subscription, expenditure, task, branch, or PR was created.

The main-branch source snapshot at the start of this run was `154c629513d0804eae10fb3bbbbf1ff5868709a8`. The existing Workshop Relay :24 task remains enabled with its original ID, hourly :24 America/New_York schedule, and Geometry phase unchanged. The four original relay tasks remain enabled; :12 remains disabled. No sixth task was created.

## 6. Return cursor

1. Verify run #46893884371 against the exact PR head; inspect the full job log, `#eval` output, theorem-specific `#print axioms`, skipped checks, and any errors.
2. If the new theorem compiles, compare the module blob at PR head and tested merge reference before calling the build exact-head-equivalent.
3. Keep `evidenceLocus` and criterion observability as proposed CRTC coordinates; do not change v0.1 or P1 without independent review and explicit authority.
4. Seek the full Park–Choi paper and its raw 54-cycle artifact before using its detailed methods beyond the abstract.

No empirical LLM instance was tested. No Nathan Direct theory statement was added. No BEDROCK promotion or paper-gate advancement is claimed.
