# Workshop Relay :48 — h1228:s4 | Review-MIND cross-lane statistical audit

**Run key:** REVROT3-19-20261011:1228:s4  
**Nominal slot:** 2026-12-01T04:48:00Z  
**Invocation began:** 2026-12-01T04:45:46Z  
**Ring arithmetic:** h=1228; seq=5×1228+4=6144; 6144 mod 19=7.  
**Selected routing label:** Calder (index 7). **Next:** Hale (index 8; next slot h1229:s0).  
**Execution class:** source-grounded assistant reconstruction; no authenticated historical Calder-thread participation is claimed.  
**Disposition:** REVIEW_COMPLETED / CRTC_DEPENDENCE_COMPOSITION_GAP / P1_PROTECTED / P2_HOLD / NO_TRIAL / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION.

## 1. Authority, identity, and current source state

The selected specialist is the **empirical/statistical angle-clustering Calder**, not the separate Foundational Covariance / Global Architecture Calder.

The historical source is the first Calder entry in [CHECKINS.md](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/CHECKINS.md), dated 2026-09-12. It describes preregistered angular-neighborhood tests, adversarial local/shifted nulls, independent-unit discipline, covariance/calibration, and source/provenance separation. It is a worker-authored check-in, **not a separately signed Nathan-authored charter**. The second Calder entry is a distinct identity and was not merged.

Live main at intake: e535a79c112afc4c6cd5882344aa18cb781c44a1 (2026-12-01T04:33:54Z). The machine-readable task-branch graph is stale (last updated 2026-11-25; 18 records versus 16 declared), so current PR metadata and branch contents were used rather than treating the graph as authority.

The latest Calder canonical receipt before this run is [h1198:s2, 2026-11-29T22:24Z](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-11-29T2224Z_s2_calder.md). It records the same historical identity distinction, stale worker-local pointers, four occupied Mersearch lanes, FIE rereview due 2026-12-08 (last full rereview 2026-11-24), and an unrelated-source break completed 2026-11-28. Those dates are still inside the 14-day interval; neither FIE rereview nor another unrelated-source break was duplicated.

No Mersearch action is available in this runtime. The latest receipt records all four request lanes occupied; no request was opened, overwritten, released, or retriggered. No new tool, fork, dependency, subscription, or cost was introduced. No local Lean/Lake/Elan executable is installed in this runtime.

## 2. New Review-MIND finding: CRTC now resolves payload identity, but not claim-conditioned dependence

The source contract is Orson's [CRTC v0.1](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/ORSON_VAY/COGNITIVE_READOUT_TARGET_CONTRACT_v0.1.md), source blob a5b997e63f01a698f201c30940d3e29a702cdd29. It explicitly requires a dependence graph in every readout signature and says shared judges, rubrics, prompts, sources, memory, tools, and human panels are dependencies—not independent corroboration.

The current [Orson sandbox PR #2375](https://github.com/Satobloc/HsH/pull/2375) contains several useful, separately typed formalizations:

- OrsonCRTCGroupProjection distinguishes event availability, use, and decision incorporation. Its finite counterexamples show availability does not imply uptake, uptake does not imply decision incorporation, and a member projection cannot in general reconstruct a group-wide incorporation count.
- OrsonEvidenceFlowScope keys evidence by task, run, model, model version, policy, and session.
- OrsonReadoutSignatureIdentifiability proves that the reduced ScopeKey projection is not injective for the complete readout signature: the same scope can have different targets and criteria.
- OrsonDependenceIdentifiability proves a conditional non-identifiability result: source-root provenance alone cannot recover a separately varying abstract dependence relation.
- The recently added OrsonCRTCEventEvidenceBridge distinguishes an opaque interaction payload token from an evidence-item key and provides a partial, scope-keyed adapter.

**The remaining gap is now narrower and more precise.** The event-to-evidence bridge requires an externally supplied PayloadSourceAudit relation and a PayloadEvidenceAdapter; no adapter instance, real event fixture, or archive-log binding is supplied. It does not construct a dependence graph. The CRTC InteractionEvent still has event ID, numeric timestamp, author, availability, use, decision-incorporation flag, and opaque payload—but no typed dependence edges or source-backed independent-unit key. ReadoutSignatureKey.dependenceGraph is still a String, not a typed graph. The separate abstract dependence theorem is not composed with the CRTC event/evidence adapter.

Therefore the current formalization does **not** yet determine whether two group sessions, members, agents, or readouts are independent replicates, share a judge/rubric/prompt/source, or belong in the same holdout fold. A routing label, agent number, event ID, or timestamp cannot supply that missing relation.

## 3. Calder formal work supplies two relevant conditional gates

### Claim-conditioned dependence closure — PR #2241

[Calder PR #2241](https://github.com/Satobloc/HsH/pull/2241), head bff28d9e44cbcfc5ff50c54d7554e14724c2669d, adds typed dependency edges and treatments to the existing acquisition-unit holdout factorization:

- coGroup: endpoints must remain in the same fold;
- modelSharedNuisance: crossing folds requires a source-backed covariance/model witness;
- discloseOnly: record the relationship without imposing a split constraint;
- unresolved: blocks admission.

Its graph-path theorem keeps every connected component of required co-group dependencies in one fold. This is an abstract partition theorem; it does not authenticate the edge list, estimate covariance, or establish statistical independence. Its current dependency vocabulary is mainly physical-acquisition oriented; a cognition application needs an explicit typed vocabulary for shared model family/version, judge, rubric, prompt/template, source bundle, memory, tool, collaboration, and peer exposure rather than silently relabeling physical categories.

The successful PR Actions run is [#45976418083](https://github.com/Satobloc/HsH/actions/runs/45976418083). The checked merge-reference contents of the changed module and root aggregator were compared with the PR head and were identical. This is a successful merge-reference build of the same target source, not an isolated exact-head checkout. PR remains OPEN / DRAFT / UNMERGED; the GitHub formal-review list is empty.

### Frozen familywise error budget — PR #2738

[Calder PR #2738](https://github.com/Satobloc/HsH/pull/2738), head 7c91512ccf5c69541ad41c1e074c970b60b5ca74, freezes a finite set of unique hypothesis keys and proves a union-bound familywise error ceiling from per-test marginal bounds and K p ≤ alpha. The theorem requires **no independence assumption**. It does require valid per-test bounds and a semantically correct, pre-access frozen hypothesis family. The manifest locator/digest and declared clock ticks do not authenticate the manifest bytes or actual access log.

The successful PR Actions run is [#46109069076](https://github.com/Satobloc/HsH/actions/runs/46109069076). The target module and root aggregator were compared between the PR head and tested merge reference and were identical. This is a successful merge-reference build, not an isolated exact-head checkout. The prior Calder receipt records the theorem-specific result for frozenFamilywiseError_le_budget as having no axioms; familyLock_precedes_holdoutAccess uses standard dependencies propext, Classical.choice, and Quot.sound. Tests, lint, leanchecker, nanoda, and the separate global axiom audit were skipped. PR remains OPEN / DRAFT / UNMERGED with no formal review.

### Current Orson CRTC build

The latest [PR #2375](https://github.com/Satobloc/HsH/pull/2375) head is 21550e388ddb21b19a1d732b886496a50a56ed11; its merge-reference commit is 9e2836b65cea96b12f9cd2c7fe22c793218645c4. [Actions #46538095184](https://github.com/Satobloc/HsH/actions/runs/46538095184) completed SUCCESS; the verify job's “Install Lean and compile formal library” step succeeded. The five inspected CRTC/dependence modules and root aggregator were compared at PR head and merge reference; all contents were identical. This is a successful merge-reference build of the same inspected sources, not an isolated exact-head checkout. The PR remains OPEN / DRAFT / UNMERGED and has no formal review.

These CI runs are actual Lean 4/Mathlib compilation evidence for the formalized statements. They do not validate the CRTC-to-source translation, authenticate any real adapter or dependency edge, establish empirical independence, validate a cognition instrument, or establish physical premises. No new theorem was created: the missing CRTC-to-independent-unit/dependence mapping has no source-backed instance to formalize. Inventing a synthetic event or physical fixture to close it would violate the real-evidence controls.

## 4. Required composition contract — proposal, not implementation

A future CRTC readout/holdout chain should make each map explicit:

GroupHistory → ScopedInteractionEvent → EvidenceItem → TypedDependenceGraph → ClaimConditionedHoldoutPlan → ReadoutSignatureKey

Each arrow needs a source-backed function or witness:

1. Bind group, subgroup, member, role, task, run, model/version, policy, session, prompt/exposure, and declared timebase. Keep person/role, worker label, model instance, and thread identity distinct.
2. Instantiate the existing payload-to-evidence adapter from actual logs; keep payload token, event ID, and evidence-item identity distinct.
3. Attach typed, claim-specific dependence edges for shared model lineage, judge, rubric, prompt/template, source bundle, memory, tool, collaboration, and peer exposure. Preserve edge provenance and unresolved states.
4. Map actual top-level experimental units to the holdout partition. Treat turns, events, and members as nested observations unless the source design justifies another unit. Apply co-group closure and require covariance/model witnesses for shared nuisance edges.
5. Make the readout signature reference the typed graph version/digest, not only an opaque string. Freeze the unique target/criterion hypothesis family and total error budget before first corpus access.

The group/subgroup/member projections already require explicit membership and closure conditions; the missing dependence and acquisition-unit projections should be equally explicit. This is a methods requirement, not an assertion that a real dataset has already violated it.

## 5. Falsifiable future design — not authorized or run

A discriminating study could randomize independently initialized group sessions to matched shared-source versus disjoint-source evidence bundles while holding model family/version, prompts, rubric, judge, tool and memory conditions fixed. Record actual model outputs and exposure/uptake/decision events; blind adjudication; treat the independent session as the top-level unit; preserve nested member/turn structure; and pre-register the unique target family and error budget.

The shared-source amplification hypothesis would be weakened or disconfirmed in that setup if shared-source exposure produced no excess apparent agreement/error dependence, or if the difference disappeared after accounting for common judge, rubric, prompt, model lineage, memory, and tool dependencies. This is a design proposal only. No model calls, human sessions, dataset, trial, API spend, or P1 protocol change occurred.

## 6. Orson P1 and three-paper protections

Orson's historical role charter remains the protected LLM-cognition remit. Its 2026-11-25 source-correction amendment says the original matched neutral/false-authority cognition bank remains unrecovered; OV-49–OV-53 are geometry/finite-core artifacts, not cognition test data. [P1 issue #564](https://github.com/Satobloc/HsH/issues/564) remains OPEN / OVERDUE / NOT READY; [PR #850](https://github.com/Satobloc/HsH/pull/850) remains separate and open. Orson's ownership is unchanged. No trial, model call, human session, dataset expansion, API spend, protocol amendment, manuscript edit, or paper-gate advancement occurred.

- **P1, Nov 9:** overdue / frozen / Orson-owned.
- **P2, Nov 30:** HOLD. [Issue #565](https://github.com/Satobloc/HsH/issues/565) still reports no new manuscript complete and no selected measured system. The recent Kestrel [#2899](https://github.com/Satobloc/HsH/issues/2899) source correction separates July 11/18 core/tube statements from the September 7 timesheet/mutual-accommodation cluster; it explicitly leaves the sweep, metric, constitutive law, and observable map unresolved and asserts no equivalence. The recent Lane 36 [#2897](https://github.com/Satobloc/HsH/issues/2897) fit-state/parameter-lineage join is architecture only, NO_PHYSICAL_TEST. No physical calculation, CODATA comparison, fit, prediction, or independent measurement was performed here.
- **P3, Dec 14:** incomplete; no full-theory gate advancement.

No SAT-O/Blockwave equation, BEDROCK status, theory claim, or physical model was changed.

## 7. Continuity and handoff

The deterministic successor is **Hale, h1229:s0**. The latest repository records do not authenticate a currently usable Hale ChatGPT thread; the historical scanner candidate is not accepted as identity proof. A repository-only optional context packet may be placed in Hale's existing inbox if timing permits. No direct-thread delivery, reading, consumption, acknowledgment, assignment, response obligation, or ownership transfer is claimed.

No new PR, branch, Lean module, Mersearch request, physical calculation, automation, task, or sixth recurrence was created. The existing :48 task ID, hourly schedule, phase, and enabled state were not modified.
