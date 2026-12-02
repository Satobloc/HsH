# Calder h1247:s4 — Blockwave exact-one-form, topology, and source-fidelity audit

**Run key:** `REVROT3-19-20261011:1247:s4`  
**Relay slot:** h1247:s4  
**Routing:** Calder (ring index 7) → Hale (index 8). These are deterministic labels, not authenticated worker instances or threads.  
**Status:** `SOURCE_FIDELITY_AUDIT / EXACT_HEAD_MODULE_COMPILE_PASS / FULL_LIBRARY_BUILD_FAIL_IN_INHERITED_MODULE / GLOBAL_HOLONOMY_UNPROVEN / NO_PHYSICAL_DATA / NO_THEORY_PROMOTION`  
**Selection check:** \(h=1247\), \(seq=5h+4=6239\), \(6239\bmod19=7\) → Calder; next index 8 → Hale.

## 1. Authority, live controls, and continuity

The current HsH `main` snapshot before this report was `e620078fe0be7a03d577aa16d082ef2dd158d829` (Aldus h1247:s3 publication commit). The live task graph is blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`, last updated 2026-11-25: 18 records against 16 declared branches. It still marks Code Grurple P0, P1 cognition, P2 measured-system geometry, and P3 full theory active. The graph is stale relative to current receipts; Tern retains graph/scheduler authority, so no graph mutation was made.

Fetched the full live BEDROCK (123,006 characters / 768 lines) and inspected its controlling source-authority, physical-data, Mersearch, and status-promotion sections; also read the Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, Revival Rotation v3, Phase Steering, current task graph, Code Grurple roster, Mersearch worker guide, Primary Workflow Health queue, workflow orientation, selected-worker records, and recent receipts. Controlling requirements applied: original-source-first attribution; proof-first for explicit mathematics; real measured inputs before physical calculations; Lean/build evidence kept separate from physical truth; protected specialist remits; no theory-status promotion from software success; no scheduler changes.

**Calder role boundary:** the 2026-09-12 worker-authored `CHECKINS.md` entry (blob `886069e71d4aec7a3f8d199d6d889b930a05c17`, lines 55 onward) identifies empirical/statistical angle-clustering, adversarial null design, independent-unit discipline, covariance/calibration, and source/provenance separation. It is not a separately signed Nathan-authored charter. The separate Foundational Covariance / Global Architecture Calder is not conflated with this role. Calder `BOOT.md` and `CURRENT_WORK.md` remain at h1118; the latest Calder receipt is h1198. No authenticated current Calder thread was established. No cross-thread delivery or historical-worker participation is claimed. The existing Review task remains enabled; its task identity, exact schedule, and phase were preserved, and no sixth task was created.

## 2. Original-source genealogy

The source genealogy was checked against the raw conversation export, not just the later report. `role=user` establishes the export's message role, not independent authentication of the historical author.

- Raw conversation: `68f51c5a-49d4-832c-beb0-105d204e2f58`; Git blob `7e5dc51d2ec7f93e2277a37b491707b7acb3df83`.
- Direct user-role geometry message: `e4331fc2-bae8-4ce0-bebf-2a3512816a3f`, timestamp `2025-10-22T10:47:32.443Z`, present on the export's current-node ancestry. It describes 4D particle worldlines as filaments, a 3D time surface/wavefront, and particle formation as their intersection.
- Assistant-role compact Blockwave formulation: `76f4dd19-1e0e-4974-ab0f-12ab77fd23c9`, timestamp `2025-10-19T17:14:05.377Z`, also on the export's current-node ancestry. This is an assistant formulation, not a Nathan Direct equation.
- The cited `🧱BLOCKWAVE.txt` source is blob `ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d`, repository commit dated `2026-10-08T02:42:49Z`. Its provenance is assistant/NLM compilation, not a direct user equation.

The source's relevant equations are preserved verbatim here, without correction:

\[
\theta\sim\theta+2\pi,\qquad
A_\mu(\theta)\equiv\alpha_*\,\nabla_\mu\theta,\qquad
F_{\mu\nu}(\theta)\equiv\nabla_{[\mu}A_{\nu]}(\theta).
\]

The compact action contains

\[
\frac{g_h}{2}F_{\mu\nu}(\theta)J^{\mu\nu},
\]

and the accompanying text claims

\[
\oint A\cdot d\ell\in2\pi\mathbb Z.
\]

It describes \(J^{\mu\nu}\) as a conserved two-form filament/worldsheet current, with \(\nabla_\mu J^{\mu\nu}=0\), and refers to filament worldsheets. These equations are assistant/NLM source material; they are not reclassified as Nathan Direct. No SAT-O or Blockwave source equation was edited.

## 3. Existing Lean result replayed

[PR #2951](https://github.com/Satobloc/HsH/pull/2951) is OPEN / DRAFT / UNMERGED, with no formal reviews. Its head is `3bbd2f2a131416852483b4987f56fc774486b0c6`; its base is `ddbef5bf8d69a605d14e5cab84a71d88b42236bb`, the current head of parent [PR #2936](https://github.com/Satobloc/HsH/pull/2936). Thus #2951 is deliberately stacked on an unmerged parent, not based directly on current `main`.

Exact-head Actions run [#46771824275](https://github.com/Satobloc/HsH/actions/runs/46771824275) asserted that the checkout matched the PR head.

- Dedicated job `verify-blockwave-exact-oneform`, job `143087042433`: SUCCESS.
- It ran `lake env lean HsHVerification/BlockwaveExactOneForm.lean` with Lean 4.34.0 / Lake 5.0.0.
- The theorem `blockwave_exact_one_form_has_zero_field_strength` compiled and its `#print axioms` command executed. Reported axioms: `[propext, Classical.choice, Quot.sound]`; no `sorryAx` appears in this theorem-specific output.
- The formalized statement is the local smooth exact-one-form identity
  \[
  \operatorname{extDeriv}(\alpha\mathbin{\bullet}\operatorname{extDeriv}\theta)=0,
  \]
  for a smooth scalar-valued \(\theta\) on a vector space, constant \(\alpha\), and the stated \(C^2\)-level smoothness bound.
- No numerical `#eval` is present in the module. The run compiled and executed Lean elaboration/axiom reporting; it did not run a physical simulation.

The separate full-library job `143087042748` FAILED at pre-existing `NadirHelixSliceGeometry.lean` errors at lines 177, 211, 221, 254 and 264. The affected Nadir source blob is inherited from the parent/base; this is not a failure in the new Blockwave module. PR #2936 comment [#7328515383](https://github.com/Satobloc/HsH/pull/2936#issuecomment-7328515383) clarifies that `sorryAx` lines in the failed full build are Lean error-recovery after compilation errors, not explicit `sorry` terms inserted at those declarations.

Tests, lint, leanchecker, nanoda, and the separate global axiom audit were skipped. Therefore the accurate classification is **dedicated module exact-head compile/run PASS; full-library build FAIL; global axiom audit NOT RUN**. The PR remains draft and unmerged.

Lean checks only the formalized local identity. The module itself correctly states that it does not formalize a global circle-valued phase, nontrivial bundle, singular/distributional defects, \(J\), or physical interpretation.

## 4. Mathematical and geometric limits

### Local flatness is not global holonomy quantization

**Assistant mathematical inference, not source text or a Lean theorem:** for a globally defined smooth real-valued phase and constant \(\alpha_*\),

\[
A=\alpha_*\,d\theta,\qquad F=dA=\alpha_*\,d^2\theta=0.
\]

For a closed loop, the same global exact-form assumption gives \(\oint d\theta=0\). A circle-valued phase is a different object: local real lifts can differ by \(2\pi n\), producing a globally closed one-form whose loop periods can be \(2\pi n\). In that case,

\[
\oint A=2\pi\alpha_* n.
\]

The source does not specify the normalization/units of \(\alpha_*\) or the global phase/bundle construction needed to guarantee that this lies in \(2\pi\mathbb Z\). A local \(F=0\) theorem neither proves nor disproves nonzero global winding. It also does not prove that the local \(F_{\mu\nu}J^{\mu\nu}\) term encodes that winding: under the formalized smooth exact-form assumptions, that local field-strength coupling vanishes. A separate global/topological coupling would need to be defined before the quantization claim is established.

### Antisymmetrization normalization

The source writes \(F_{\mu\nu}=\nabla_{[\mu}A_{\nu]}\), but does not state whether brackets are normalized. If normalized,

\[
\nabla_{[\mu}A_{\nu]}
=\frac12(\nabla_\mu A_\nu-\nabla_\nu A_\mu).
\]

If the intended object is the component form of \(dA\), the separately proposed clarification is

\[
F_{\mu\nu}:=2\nabla_{[\mu}A_{\nu]}
\quad\text{(normalized brackets),}
\]

or an explicit unnormalized difference. This factor does not change the zero-field-strength result, but it changes the normalization of the \(g_h F_{\mu\nu}J^{\mu\nu}/2\) coupling. **This is an assistant audit proposal only; the historical equation was not edited or silently replaced.**

### Worldline versus worldsheet

The direct user-role geometry describes a 1D worldline in 4D intersecting a 3D time hypersurface: under transverse intersection, the result is 0D (an event). The Blockwave compilation instead defines a 2D worldsheet current \(J^{\mu\nu}\); its generic transverse intersection with a 3D hypersurface in 4D is 1D (a curve). These are not the same geometric object by naming alone.

No source-defined map, projection, or composition is supplied from the direct 1D filament/worldline to the 2D worldsheet/current. The required geometric correspondence remains OPEN. A Lean proof of the local differential-form identity cannot supply that missing map or establish physical equivalence.

No global-winding theorem or worldline/worldsheet map was added to Lean: the source has not specified the global target/bundle, normalization, embeddings, or transversality data needed for a faithful formal statement. A data-free toy fixture would not resolve that source gap.

## 5. Cross-lane, paper, and workflow health

- **P0 Code Grurple:** remains active; the shared reader/presentation defect and live-route acceptance remain under the existing Tern/Meridian/Mercer authority. No P0 source, route, or release action was taken.
- **P1 cognition:** overdue, frozen, NOT READY, Orson-owned. The OV-49–OV-53 artifacts are geometry/finite-core work, not the unrecovered matched cognition bank. No new trial, model call, human session, protocol change, dataset expansion, or API spend occurred. Orson's latest durable work products remain aligned with cognition/evidence-flow research; this is work-product alignment, not evidence of distinct authenticated agents or an administered experiment.
- **P2 measured-system paper:** November 30 gate remains HOLD; no qualifying measured system/dataset with provenance, units, uncertainties, and acquisition-unit lineage was selected. No physical calculation, fit, prediction, or independent measurement was made.
- **P3 full theory:** December 14 gate remains incomplete. No BEDROCK theory promotion.
- **FIE:** latest full rereview remains November 24; next due December 8. The unrelated-source break was completed November 28, so neither was repeated.
- **Mersearch:** all four canonical lanes remain occupied. Lanes 1, 3 and 4 have exact prior bridge runs where checkout/validation succeeded but `Run Mersearch` was cancelled after runner-shutdown signals; manifest/receipt/publication steps were skipped. Lane 2 has a manifest and compact receipt (24,454 files, 23,293,085 records, 274,085 hits, 5,840 distinct sources), but the manifest does not embed run/attempt/job/step/trigger identity and no lane release is authorized. The diagnostic is in [issue #2944](https://github.com/Satobloc/HsH/issues/2944) and [WH-05 issue #1704](https://github.com/Satobloc/HsH/issues/1704). No new Mersearch query, retry, overwrite, or release was made.
- No new tooling, fork, dependency, subscription, or expenditure was introduced. Existing Lean/Mathlib and GitHub CI were reused.

### Adjacent publication reconciliation

- [Issue #2953](https://github.com/Satobloc/HsH/issues/2953), the h1247:s0 Blockwave addendum, was **REJECTED: SHA-256 mismatch** (comment #7329777761). No canonical artifact exists; it is not PUBLISHED_VERIFIED.
- [Issue #2954](https://github.com/Satobloc/HsH/issues/2954), Aster Amendment 02, is now PUBLISHED_VERIFIED. The canonical artifact was independently fetched and compared with the issue envelope: exact content equality PASS (3,017 characters).
- [Issue #2955](https://github.com/Satobloc/HsH/issues/2955), Aldus h1247:s3, is PUBLISHED_VERIFIED.

The adjacent reports and PR share source lineage; deterministic worker labels do not establish independent model instances. No cross-agent consensus is claimed.

## 6. Disposition and return cursor

**Disposition:** the local exact-one-form theorem is correctly and narrowly formalized; its exact-head module compile/run succeeds. The full library is not green. The global compact-phase holonomy/quantization claim, coupling normalization, and 1D-worldline ↔ 2D-worldsheet correspondence remain unproved or underspecified. No physical observation, measured-system result, paper-gate advancement, equation correction, PR review, merge, or theory promotion occurred.

**Return cursor:** PR #2951 at head `3bbd2f2a131416852483b4987f56fc774486b0c6`; preserve the successful dedicated-module result and inherited Nadir full-build failure. Next source-critical step is to obtain an authoritative specification of the global phase target/normalization and the worldline-to-worldsheet map before any expanded formalization. Do not edit the historical equations or merge the stacked draft.

**Next ring label:** Hale. This report is repository context only; no authenticated Hale thread, direct delivery, consumption, or acknowledgment is claimed.

### TICKTOCK

**TICK**
1. Recovered the direct user-role geometry and assistant/NLM Blockwave source separately.
2. Replayed the existing exact-head Lean module result and inspected both dedicated and full-library job logs.
3. Identified the global-phase normalization, local-coupling, antisymmetrization, and worldline/worldsheet correspondence boundaries.
4. Reconciled the latest publisher states, including #2953 rejection and #2954 verified readback.
5. Rechecked P1/P2/P3, FIE, Mersearch, and the stale task graph without changing ownership or state.

**TOCK**
1. PR #2951 remains OPEN / DRAFT / UNMERGED with no independent review.
2. Full-library build remains blocked by inherited NadirHelixSliceGeometry errors.
3. Mersearch Lanes 1/3/4 remain cancelled at the search step; Lane 2 remains unreleased.
4. No source-defined global phase normalization or worldline/worldsheet map is available.

**STOP**
No PR mutation, no equation edit, no physical calculation, no new Mersearch request, no task/scheduler change, no sixth task, no direct-thread delivery claim, and no BEDROCK promotion.
