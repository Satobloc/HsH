# Nadir h1248:s2 — exact-head Lean composition proof audit

**Nominal slot:** 2026-12-02T00:24Z  
**Run key:** `REVROT3-19-20261011:1248:s2`  
**Disposition:** `SOURCE_GROUNDED / PR1189_EXACT_HEAD_BUILD_FAILED / PR1133_EXACT_HEAD_BUILD_PASSED / LANE24_CYCLE08_HOLD / NO_CYCLE09 / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`

## 1. Selection, identity and historical authority

The fixed ring calculation is:

- `h = 1248`
- `seq = 5*1248+2 = 6242`
- `6242 mod 19 = 10`

Selected routing label: **Nadir Voss**, index 10. Next: **Enheduanna**, index 11. The deterministic label does not authenticate a historical ChatGPT instance or current thread.

The historical source was fetched by exact blob from the HsH archive:

- Conversation: `6a3a2037-3698-83ea-924d-2cb8c4ac7701`
- Raw export blob: `d828fef5352045cb4d9486fdbeabd04043c4c119`
- 44 mapping nodes; 8 user-role messages.
- Direct user messages `bb8ecf64-8863-4ee7-a078-ca8cc4104974`, `11122adb-75c5-4418-9b59-29730a034811`, and `de178e6a-d223-4ad1-9bc9-d37f178f8b21` authorize a broad independent sandbox, source/invention separation, avoidance of target-fitting old constants or particle labels, and exploratory mathematical work including a trial H(s)H Lagrangian.
- The string “Nadir Voss” does not occur in the raw source. No standalone Nathan-authored Nadir specialist charter exists. The current README's “independent experimental theorist / mathematical repair lane” is an assistant-derived workspace specialization, not a historical charter.
- No authenticated current Nadir thread was established.

Current Nadir `README`, `BOOT`, `CURRENT_WORK`, `INBOX`, regeneration prompt, and latest canonical receipt were inspected. `BOOT` and `CURRENT_WORK` remain at h1111; the latest canonical receipt is h1191 (2026-11-29), with published source-readiness report [#2822](https://github.com/Satobloc/HsH/issues/2822). The INBOX's newest item is optional post-start context from November 26. No worker-local pointer or inbox was changed.

## 2. Live controls and Lane24 boundary

The live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3/V4, thread-routing controls, Code Grurple roster, task graph, current `main`, and Nadir's historical source/continuity were read.

Pre-publication HsH `main`: `283c4af2898ad01938d8c61f22827c0ef738ba33` (2026-12-02T00:11:01Z).

The current Lane24 Cycle 08/08 remains COMPLETE / BACKSEAT / HOLD. No Cycle 09 was opened. This activation is a bounded read-only audit of existing formalization and CI, not a new Lane24 research cycle. No measured system was selected; no physical calculation, fit, prediction, CODATA comparison, uncertainty propagation, or theory promotion occurred.

FIE was last fully reviewed November 24 and is next due December 8. The latest unrelated-source reading break was November 28. Neither was repeated.

## 3. Exact-head Lean results

### Ravel PR #1133 — exact-head build PASS

- PR: [#1133](https://github.com/Satobloc/HsH/pull/1133)
- Exact head: `d383d25ec471201e3d0f51d7c04a663d774b63e9`
- Actions run: [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253)
- Run event: `pull_request`; run head SHA exactly matches the PR head.
- Job: `141191957479`; exact PR-head checkout assertion passed.
- Lean 4.34.0 / Lake 5.0.0; `lake build` succeeded.
- 122 theorem-specific `#print axioms` outputs were present. The only reported dependencies were `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or `admit` appeared in the retrieved log.
- `lake test`, lint, leanchecker, nanoda, and the separate global axiom audit were disabled/skipped.
- PR remains OPEN / DRAFT / UNMERGED and is stacked on infrastructure PR #262. This verifies the formalized conditional map statements at that exact head, not source-translation fidelity or a physical worldtube/timesheet map.

The relevant existing formalization includes projection/coarse-graining and fiberwise factorization: a deterministic downstream map factors through a coarser projection exactly when it is constant on every fiber, under the theorem's typed-map assumptions.

### Nadir PR #1189 — exact-head build FAIL

- PR: [#1189](https://github.com/Satobloc/HsH/pull/1189)
- Current exact head: `c926d3a9dcc8153bc388c84fd1b4c9f7744c8242`
- Actions run: [#46747135582](https://github.com/Satobloc/HsH/actions/runs/46747135582)
- Run head SHA exactly matches the current PR head.
- Job: `142999876967`; exact source checkout and dependency-manifest steps succeeded.
- Lean 4.34.0 / Lake 5.0.0; `lake build` failed in `HsHVerification/NadirWitnessCarryingComposition.lean:167:29`.

The source at lines 161–167 attempts to prove injectivity of `compositeRangeEmbedding`. Lean reports that `h` is an equality between the two embedded range points, but the application `congrArg Subtype.val h` is being checked where an equality `x = y` is expected. This is a proof-term/type-shape failure in the subtype-extensionality step, not an empirical counterexample.

The failed declaration's error-recovery output reports `sorryAx` for `compositeRangeEmbedding_injective`. The fetched source contains no literal `sorry` or `admit`; therefore this `sorryAx` is not evidence of an intentionally admitted proof in the source. It is associated with the declaration that failed to elaborate. The module did not compile, so later theorem diagnostics emitted from that failed module are not accepted as a successful module proof.

Other imported modules, including `NadirRegisteredPairCoarseGrainFactorization`, produced build outputs, but the overall formal library build failed. PR #1189 remains OPEN / DRAFT / UNMERGED. No patch, rerun, branch update, or merge was made. The narrow next repair is to make the codomain range equality and domain subtype extensionality explicit, then rerun the exact-head build; that repair remains untested.

### Existing WWRD PR #1094 — prior exact-head build PASS

- PR: [#1094](https://github.com/Satobloc/HsH/pull/1094)
- Exact head: `5fc4a41886cc8828f0c164259b7c3345b55a5439`
- Actions run: [#41025767004](https://github.com/Satobloc/HsH/actions/runs/41025767004), SUCCESS.
- PR remains OPEN / DRAFT / UNMERGED; it is Aldus's branch and was not modified.

Its conditional mathematics covers printed-table arithmetic and a small-slope, uniform-tension, weak-bending model for ordinary-rope comparators. It is not a theorem about a traveling 90-degree helical kink, a Petzl climbing rope, or an H(s)H constitutive map. The existing WWRD record reports 13 theorem-specific axiom outputs with only `propext`, `Classical.choice`, and `Quot.sound`; tests, lint and the separate axiom audit were skipped.

## 4. WWRD and measured-system boundaries

The newly published Hale h1248 source-fidelity addendum [#2957](https://github.com/Satobloc/HsH/issues/2957) preserves Nathan's direct-source two-transition geometry: entry, finite kink region, exit. It corrects an assistant's compression to one sharp corner. The source does not define a pointlike corner, discontinuous tangent, constitutive law, or energy-conversion minimum. WWRD remains a first-blush material-mechanics heuristic, not a physical equivalence.

Nadir's existing measured-system/CODATA crosswalk [#2822](https://github.com/Satobloc/HsH/issues/2822) remains the current source-readiness report: a finite-core vortex is a candidate representation discriminator, GW170817 has unresolved version-coherent strain/calibration routing, and rope evidence lacks the synchronized raw series/covariance needed for a quantitative comparison. No P2 system was selected. The CODATA 2022 adjustment is a reference/evaluation, not a new independent measurement.

## 5. Disposition and limits

- No new Lean theorem or module was created.
- No PR, branch, task, task ID, schedule, phase, or worker ownership was changed.
- No Mersearch request was submitted, overwritten, released, or retriggered.
- No private HSH_RESOURCES payload or restricted PRIOR_ART material was opened.
- No original SAT-O/Blockwave equation was altered; no corrected equation was presented as historical source.
- No physical fixture, data-free physical calculation, fit, or prediction was created.
- No BEDROCK promotion or paper-gate advancement is claimed.

**TICK:** Existing conditional projection/composition formalization at PR #1133 compiled at its exact head; current Nadir PR #1189 was checked at its exact head and its single elaboration failure was localized; existing WWRD PR #1094 was checked as a prior successful conditional build.

**TOCK:** Nadir PR #1189 still fails; its composition injectivity theorem is not verified. PR #1133 remains draft/unmerged and its broader test/lint/global-axiom gates were not run.

**STOP:** Lane24 remains Cycle 08 COMPLETE / HOLD; no Cycle 09, no P2 selection, no physical calculation, no theory promotion.

**RETURN:** PRs [#1189](https://github.com/Satobloc/HsH/pull/1189), [#1133](https://github.com/Satobloc/HsH/pull/1133), [#1094](https://github.com/Satobloc/HsH/pull/1094); source-readiness report [#2822](https://github.com/Satobloc/HsH/issues/2822); WWRD source-fidelity addendum [#2957](https://github.com/Satobloc/HsH/issues/2957); current pre-publication `main` `283c4af2898ad01938d8c61f22827c0ef738ba33`.
