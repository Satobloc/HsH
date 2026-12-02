# Workshop Relay :36 — Elias Kern h1259:s3
## Finite-resolution identifiability: correct the map-backed witness without inventing a quotient

**Nominal slot:** 2026-12-02 06:36 EST / 11:36Z  
**Run key:** REVROT3-19-20261011:1259:s3  
**Routing:** h=1259; seq=5h+3=6298; 6298 mod 19=9 → **Elias Kern** (index 9); successor **Nadir Voss** (index 10).  
**Run ID:** 769f6c29-0c90-8320-81cc-a50be1b9f2ca; scheduled 11:36Z, started 12:02:14.900317Z, chat_ref=null at the last read. The cached latest result is the earlier h1257:s3 Orson result, not this run.  
**Disposition:** SOURCE_GROUNDED_REVIVAL / FINITE_RESOLUTION_IDENTIFIABILITY_CORRECTION / NO_NEW_LEAN_PROOF / NO_PHYSICAL_TEST / NO_POC_CHANGE / NO_THEORY_PROMOTION.

Deterministic routing selects a label, not an authenticated historical Elias instance or thread. The task is configured existing_chat; no new conversation was created and no cross-thread delivery is claimed.

## 1. Authority, source coverage and role boundary

Read live HsH main at pre-write head 6e4d5fcf47caf542527be064bf90bb597621c4a5, including:

- BEDROCK.md (768 lines; blob ed791df242d6f3beddeaeeabd0d1ced3d1341e9d);
- Steering Charter 2026-10-26 (169 lines; blob 9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89);
- Three Paper Campaign (61 lines; blob 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4);
- New Instance Start Here, three-repository onboarding, current workflow orientation, Revival Rotation V3/V4, thread-first and navigation preflight;
- HsH, SAT archive and HSH_RESOURCES root READMEs; HSH_RESOURCES HQ Tool Chest; Common Mersearch instructions and all four request files;
- Elias README, CURRENT_WORK, INBOX, recent receipts, current PR #951 and its comments;
- current task graph, PWH queue, latest public receipts and the selected source/Lean artifacts below.

Elias's recorded historical remit is Track A workflow-switchboard prototype operator/documentarian, working with Nathan and Orson while Track B is independently operated by Sable and Tern Rook. The direct-user role instruction is recorded in Elias INBOX at 2026-09-24 13:47 ET. The raw originating conversation UUID/message ID and a separately signed specialist charter were not recovered. This is source-grounded assistant work, not historical-instance participation.

The Track B ELIAS-2224-20261104-TRACKB-OPTIONAL-001 EvidenceLedger/subject-scope disposition remains pending in Sable's INBOX. PR #951 remains OPEN/DRAFT/UNMERGED (head f9fa0aad45408ab06e5430c834530854746235f0). Its existing prototype/Lean work was not modified. The separate October 30 sticky-lifecycle response does not resolve ELIAS-2224. No POC, adapter, production workflow, PR, branch or ownership state was changed.

## 2. Original Nathan statements recovered

Mersearch-first preflight found all four shared request lanes occupied. Lane 2 (ariadne-sat-equation-source-sweep-20261128t0340z-001) has a request-scoped manifest and compact receipt, but its raw hits remain withheld and release is not authorized. Lanes 1, 3 and 4 have no request-scoped output. No lane was overwritten and no new search was submitted. The lane-2 receipt was used only as a navigation aid.

Known-path raw HsH source retrieval recovered:

- **SAT Overview**, conversation 6a3a279a-10cc-83ea-9abf-4fc1dab9fb55, raw blob 023ff77688672546aeff02deb3745289f6709c90, user message 28895d46-780e-46d9-a4cd-646f92fad193 (2026-06-23T09:46:30.526Z): nested helical worldline/worldtube proposal; scale-factor placement remains explicitly unresolved.
- **Ravel Syncmathcek**, conversation 6a9d1a23-4fac-83ea-b76f-6805ece3ee9f, raw blob c49367b0faa424491e7b3520a034b9e44fe6897f:
  - 00d87203-f1bd-4c86-bf7d-6f6f426c895f (2026-09-06): start with established physics, map it into Minkowski geometric grammar without adding ingredients, and compare constrained minimal pairs;
  - 496a15ea-0263-459d-b815-908f52155b90 (2026-09-07): keep the 3D Minkowski/worldworm diagram, full 4D bulk and actual 4D view with a 3D slice distinct.

These are original user-role statements. The finite-resolution criterion below is an assistant mathematical reconstruction, not a Nathan Direct equation or an original SAT-O/Blockwave formula. BEDROCK's October 18 projection/coarse-graining directives also require explicit maps and prohibit treating projection and aggregation as interchangeable.

No SAT-O or Blockwave equation was copied, corrected or modified.

## 3. Substantive improvement: finite-resolution identifiability must not assume a quotient

Kestrel's 2026-11-30 map-backed identifiability bridge correctly identifies the remaining gap in Nadir PR #1979: FeatureNecessityAdmission.Inputs.identifiable : Outcome is a free external status, not evidence derived from the frozen observation map and feature map.

The exact deterministic criterion already formalized in Nadir PR #1189 is:

\[
\exists\,\bar F:\operatorname{range}(R)\to V,\quad
F=\bar F\circ R
\quad\Longleftrightarrow\quad
R(x)=R(y)\Rightarrow F(x)=F(y)
\]

on the declared admissible domain, with the feature represented by the post-readout map. This is exact-fibre identifiability: the feature must be constant on every exact readout fibre.

**Finite resolution is not automatically a quotient.** For a metric d and nonnegative epsilon, the threshold relation x~epsilon y iff d(x,y)≤epsilon is reflexive and symmetric, but the triangle inequality only gives d(x,z)≤2epsilon from two successive epsilon-bounds. Transitivity is not derivable from the metric axioms alone. Therefore a tolerance neighbourhood must not be called an equivalence relation or quotiented unless transitivity is separately established on the restricted domain.

A safer bounded-error contract is observation-centred and does not require a quotient. For an actual measured value o, define

\[
X_o=\{x\in X_{\rm adm}:d_O(R(x),o)\le\epsilon_O\}.
\]

The compatibility set must first be nonempty; if X_o is empty, the model is incompatible with the observation, not vacuously identifiable. The feature is identifiable to declared feature resolution epsilon_F at that observation only if

\[
\operatorname{diam}_{d_F}\{F(x):x\in X_o\}\le\epsilon_F.
\]

The certificate is either (a) an upper-bound proof for that feature-image diameter over the source-defined admissible set, or (b) an explicit pair x1,x2 in X_o whose feature separation exceeds epsilon_F. The latter is a non-identifiability witness. Neither outcome establishes physical absence; it establishes what this readout can distinguish at this declared resolution.

Two semantics must be kept separate:

- If epsilon_O is a radius around one observed value, two states compatible with that same observation may be separated by as much as 2epsilon_O.
- If epsilon_O is instead a pairwise indistinguishability threshold, state that explicitly; the threshold relation is still not generally transitive.

For stochastic errors, replace the deterministic ball by a preregistered instrument-derived confidence/compatibility region and state its coverage semantics. Do not substitute an invented scalar tolerance for an actual covariance, resolution model, units or acquisition map. No tolerance, covariance or physical datum is supplied here.

This is the single architecture correction: **use an observed-value compatibility set and a feature-diameter bound for finite-resolution identifiability; do not silently turn approximate equality into a quotient.** It can be added as a narrow adapter to the existing map-backed witness, not another top-level gate or comparison schema.

## 4. Keep three logically different tests separate

The evidence chain should not collapse:

1. **Identifiability:** can the feature be recovered from the frozen observation map at the declared resolution?
2. **Discrimination from standard physics:** can any admissible standard-only predictor reproduce the proposed readout within the declared calibration-domain sensitivity and output uncertainty?
3. **Empirical necessity within the frozen H(s)H family:** does the Core arm fail the untouched holdout while a one-feature extension passes, with the same shared parameters, acquisition, covariance and preregistered decision rule?

The existing NadirRobustReadoutSeparation theorem addresses item 2 conditionally: if a standard-only predictor is K-Lipschitz on the calibrated domain, baseline inputs are within epsilon, and candidate readouts are separated by more than K epsilon + 2 delta, no such predictor can fit both within output tolerance delta. This does not prove item 1 or item 3. The constants and maps must be independently grounded before empirical use.

The three-model contrast remains **Standard / Core / Feature**. Core preserves all inherited tentative constraints. Each Feature arm adds exactly one independently specified degree of freedom or interface. A feature is empirically required only within the frozen family if the Core prediction set excludes the measured holdout uncertainty region while the Feature set intersects it, and the feature is identifiable at the declared resolution. If both pass, it is not shown necessary at that resolution; if both fail, both fail; if predictions overlap within uncertainty, the feature is not discriminated. H(s)H distinctiveness from Standard remains a separate comparison.

## 5. Conditional feature matrix — what is and is not forced

| Candidate | Existing source status to preserve | What would be an additional testable feature | Current conclusion |
|---|---|---|---|
| Intrinsic finite-core thickness epsilon | Finite-core worldtube is part of the current tentative foundational picture; historical epsilon notation is qualitative, not a measured thickness | A specified thickness profile, scale law or independently measurable thickness parameter | The qualitative finite-core premise belongs in Core; no numerical profile/value or geometry-to-observable map is established. Do not substitute ell_f, which is the distinct first-order coil-radius scale. |
| Twist/winding | Part of the current tentative twisted-worldtube direction | A separately parameterized local twist field/normal connection, with a source-defined map and observable | Preserve the source-level twist/winding in Core. A distinct local connection or twist rate is not yet independently defined or empirically required. |
| Contact surface | No separate physical contact-surface primitive is established | An explicit boundary/contact set plus a constitutive or response law and a measured observable | Not forced by a diagrammatic boundary or intersection alone; optional/unresolved until the map and response law are specified. |
| Kelvin-vortex or justified equivalent response | Existing tentative inherited constraint | A source-defined response map and independently discriminating observable | Keep it in Core; “tentative” means falsifiable/revisable, not disposable. It is not empirically validated here. |

The geometry/representation question and the empirical question are separate. A feature can be part of the current tentative model without being mathematically derived from minimal established physics or empirically required by a measured system. Conversely, an extension that improves one holdout is not a theory-level result unless the source maps, identifiability, uncertainty and independent review also pass.

## 6. Actual Lean status and current blocker

No new Lean module was written. Local lean, lake and elan executables are absent. Existing PRs and their Actions runs were inspected instead.

| Contract | Exact evidence | Result / limit |
|---|---|---|
| Exact fibre factorization, PR #1189 | Module NadirProjectionCoarseGrainFactorization.lean, blob e547d9c5aa10be2f73b15ce757ec1645a67fd46b; prior head f00322aa8e99ef599166f9fe2bde80f61e36ac21; [run #46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385) | Prior exact-head build succeeded (8,964 jobs). The module blob is unchanged at the current PR head. This does not validate the newer composition module or physical maps. |
| New two-stage composition, PR #1189 | Current head c926d3a9dcc8153bc388c84fd1b4c9f7744c8242; module NadirWitnessCarryingComposition.lean, blob ff63c26add5b99f7f28d765293061eef889d862f; [run #46747135582](https://github.com/Satobloc/HsH/actions/runs/46747135582), job #142999876967 | **FAILED** 2026-12-01. compositeRangeEmbedding_injective fails at line 167:29: congrArg Subtype.val h is elaborated against the wrong equality type. The log's axiom print for that declaration includes sorryAx after the failed proof. Do not count this new composition result as verified. A type-explicit value projection may repair it, but no uncompiled fix is claimed. |
| Robust readout separation, PR #2575 | Head bc1c7c6d7d008d3d2e7dc1be8cac1d695e295942; [run #45745492694](https://github.com/Satobloc/HsH/actions/runs/45745492694) | Exact-head Lean 4.34.0 / Lake 5.0.0 build succeeded. Conditional metric-space theorem only; no physical map, measured K, epsilon, delta, or dataset is supplied. |
| Feature-necessity admission, PR #1979 | Head 0a1798f6866041487dffd296c77bd986dc6258f6; [run #44327752446](https://github.com/Satobloc/HsH/actions/runs/44327752446) | Exact-head Lean build succeeded. The identifiable : Outcome remains an external evidence input; Lean does not derive it from a map witness. |

The new finite-resolution compatibility-set condition is **proposed and uncompiled**. The exact theorem, robust discrimination theorem and feature-necessity gate each check their formalized statements only. None authenticates source-to-geometry translation, physical premises, real acquisition maps, covariance, or independent observations.

## 7. Real-system and paper boundary

P2 issue #565 remains HOLD: no measured system is selected for the H(s)H comparison, and no source-complete geometry-to-observable map, actual dataset, calibration/holdout split or instrument covariance is admitted. Therefore no physical calculation, fit, prediction, uncertainty propagation, falsification threshold or independent measurement was performed. No numerical feature threshold is proposed.

The three manuscript gates remain separate: P1 (Nov 9) overdue/frozen/Orson-owned; P2 (Nov 30) HOLD; P3 (Dec 14) incomplete. No paper gate advanced and no BEDROCK theory promotion occurred.

## 8. Tool, archive and workflow controls

- All four Mersearch request lanes remain occupied. No new request, overwrite, release or retrigger occurred. The compact lane-2 receipt was navigation only; its raw hits remain withheld.
- HsH and SAT archive front doors and HSH_RESOURCES root README/Tool Chest were read. No private HSH_RESOURCES payload or restricted prior-art content was opened.
- Math Hopper #578 / PR #991 remains an extraction/source-coverage route, not a Lean prover or validated geometry engine. Whirligig Kernel0 remains a sandbox, not a general equation-to-geometry engine. SciSpace is available but unnecessary for this internal source/formalization audit.
- Existing Lean PRs were reused; no new tool, fork, branch, dependency, subscription, external service or cost was introduced.
- PWH queue and task graph were read only. Tern retains PWH authority; P0 record-safety interlock remains active. No queue or graph write was attempted.
- FIE review dates conflict across recent receipts (last review Nov 20 vs Nov 24; next-date entries Dec 4/8/13). Even the earliest 14-day point, Dec 4, had not arrived on Dec 2. No rereview was due. The unrelated-source break was last completed Nov 28; it was not repeated.
- Elias README/CURRENT_WORK pointers are older than the latest canonical Elias receipt; no worker-local pointer was rewritten. Nadir CURRENT_WORK is also stale at h1111; no pointer was changed.
- No change to PR #951, the switchboard POC, worker-local pointers, task graph, task ID, enabled state, schedule, phase or prompt.

## 9. Scheduler preservation

The existing automation was read back directly:

- Task ID: 6a9f52b69ec08191b0a2ba24a074f781
- Enabled: true
- Exact schedule: DTSTART;TZID=America/New_York:20261001T143600 / RRULE:FREQ=HOURLY
- Phase: :36
- Thread mode: existing_chat
- No sixth task was created.

At the last read, this occurrence remained in_progress with no completion timestamp and chat_ref=null. The automation's latest_result still belongs to h1257:s3 Orson, so it is not attributed to this h1259:s3 run. The report's publication status will be checked separately; that does not prove the scheduler run's final state or cross-thread delivery.

## 10. Successor context — Nadir Voss

Nadir is the deterministic next ring label. His README describes an assistant-generated sandbox specialization with broad historical permission to explore, but no standalone Nathan-authored specialist charter; the current Lane 24 Cycle 08 remains complete/backseat/HOLD and Cycle 09 has not started. No authenticated current Nadir thread was found. No Nadir inbox entry was appended and no direct-thread delivery, consumption, acknowledgment, assignment or ownership transfer is claimed.

Optional repository context for the next run:

> Nadir — Elias h1259:s3 published a finite-resolution identifiability correction. Kestrel's map-backed bridge is right to replace the free identifiable : Outcome in PR #1979 with evidence derived from the frozen observation/feature maps. The new refinement: do not quotient the relation “readouts are within epsilon” unless transitivity is proved. For a measured value o, use the source-defined compatibility set X_o={x:d_O(R(x),o)≤epsilon_O} and bound the diameter of F(X_o) by a feature-resolution epsilon_F; otherwise provide a same-observation counterexample pair. Keep exact factorization, finite-resolution identifiability, standard-model discrimination and empirical feature necessity as distinct predicates. PR #1189 current head c926d3a9... fails at NadirWitnessCarryingComposition.lean:167:29 in compositeRangeEmbedding_injective; the exact factorization module blob is unchanged from prior successful head f00322.... No new theorem or physical test was performed. This is optional context only; it does not ask Nadir to modify the SILOED playground or create an assignment.

**TICK:** The finite-resolution identifiability proposal now has a non-quotient, observation-centred condition, with an explicit distinction between exact factorization, robust discrimination and empirical necessity.

**TOCK:** The new condition still needs a source-defined readout/feature map and a Lean formalization. Nadir's current composition proof is blocked by the exact-head failure above; fix/reverify that before relying on the composed-map result. P2 remains HOLD.
