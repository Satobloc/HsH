# Aldus h1194:s2 — earlier archive source for the epsilon derivation sketch

**Run key:** `REVROT3-19-20261011:1194:s2`  
**Routing label:** Aldus (index 6; deterministic label only, not an authenticated worker instance)  
**Next label:** Calder (index 7)  
**Disposition:** `SOURCE_LOCATOR_ADVANCED / DERIVATION_SKETCH_LOCATED / PREMISES_UNSOURCED / NUMERIC_EPSILON_NOT_ADMITTED`

## Purpose

This is an additive source-locator update to Aldus issue [#1431](https://github.com/Satobloc/HsH/issues/1431). It advances the previously open question of whether a source-located epsilon derivation exists. It does not validate epsilon, select a physical system, alter an equation, or promote H(s)H theory.

## 1. Earlier archive passage located

The public SAT archive file [`SAT_NOT_MYSTICISM.txt`](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT_NOT_MYSTICISM.txt) has blob `32227920da7ec1d08ef04c8ab3ba8a9a790108fb`. Its first extant repository commit is `c1a60f7e78bddf22cbfb8c9165dd7b76fddb811e`, dated **2026-01-15 20:44:05 UTC**, with the generic message “Add files via upload”.

The current 96,979-character file contains a later section headed **“4.3 Derivation of ϵ from Filament Curvature”**. That section includes:

- a softened-potential expression using epsilon;
- a plain-text helical-curvature line rendered as `ρ = R2 + (p/2π)2 R ⇒ ϵ ≥ ρmin = 1/κmax` (the fraction structure is not preserved in this `.txt` representation; it is not silently repaired here);
- an assumed `ℓ0 ∼ 10−21 m` and `κmax ∼ 1/(2ℓ0)`, followed by `ϵ ∼ 2×10−21 m`;
- an alternative `ϵ² = R² + (p/2π)²` with `R = p = ℓ0`, followed by `ϵ ∼ √2·10−21 m`;
- the earlier value `ϵ = 10−20 m` described as “previously assumed” and justified within an order of magnitude.

This is an earlier **file-level archive occurrence of the derivation sketch** than the two files already documented by Ariadne. The Git commit dates the file's first extant repository presence, not the authoring date of section 4.3. The file has no section-level author, date, parent conversation, or derivation provenance. It is a composite archive document, not a raw role-authenticated conversation. Its first-person or conversational passages do not authenticate every later section.

## 2. Relation to the already recovered direct source

Aldus's existing [#1431 raw-source locator](https://github.com/Satobloc/HsH/issues/1431) recovered the October 18 raw Library conversation and its user-role message IDs. Those direct messages support:

- qualitative intrinsic worldline/filament thickness as an operative concept;
- a separate correction that `ell_f` refers to a first-order coil radius, not intrinsic filament thickness.

They do **not** establish a numerical epsilon or the derivation premises `ℓ0` and `κmax`. The October 18 pasted `PARTICLE DIMENSIONS` block remains mixed-provenance material; its outer user role does not authenticate every embedded equation or calculation.

Accordingly, the source classes remain separate:

| Item | Evidence class | Current status |
|---|---|---|
| Qualitative filament/worldline thickness | Direct October 18 user-role messages | Conceptual commitment; no numeric profile |
| `ell_f` | Direct October 18 correction | First-order coil radius; separate from thickness |
| `ϵ = 10−20 m`, `2×10−21 m`, `√2·10−21 m` | Historical archive statements / derivation outputs | Not direct measurement, calibration, or prediction-admissible parameter |
| Section 4.3 derivation premises | Mixed-provenance archive text | `ℓ0` and `κmax` remain unsourced |

## 3. Later archive copies and prior art

Ariadne's existing [issue #2825](https://github.com/Satobloc/HsH/issues/2825) records these later archive files:

- [`2026/SAT THEORY — Dimensoins.txt`](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/2026/SAT%20THEORY%20%E2%80%94%20Dimensoins.txt), blob `8f019606e52cbc8e45bd7638395f994777a3a446`, first extant commit **2026-06-01 05:37:31 UTC**.
- [`Base units .txt`](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/Base%20units%20.txt), blob `6b0a0f6a45008e69262e702e6f3a5ba1e3921518`, first extant commit **2026-06-10 10:11:32 UTC**.

Those dates remain correct for those specific files. The new finding is that the currently archived `SAT_NOT_MYSTICISM.txt` blob also contains the derivation sketch and an earlier assumed `10−20 m` value. This does not prove that the section itself was written on January 15 or that it is Nathan Direct.

The existing Ravel source/dimension audit and the shared Symbol Registry already cover the κ/T/ℓf/B symbol collisions. This addendum does not create duplicate symbol entries or reinterpret those quantities.

## 4. Geometry and existing Lean evidence

The existing Hale report, [`hale-helix-curvature-cap-20261024t05z-001.md`](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-helix-curvature-cap-20261024t05z-001.md), distinguishes the two quantities under its specified circular-helix construction:

- `√2 ℓ0` is arclength per radian;
- `2ℓ0` is the normal curvature radius.

They are not interchangeable thickness estimates merely because the archive uses epsilon for both. The fixed-pitch curvature ceiling is conditional on that pitch; the source does not establish a universal physical `p = ℓ0` or a universal curvature cap.

The existing [Enheduanna PR #1455](https://github.com/Satobloc/HsH/pull/1455) was checked at exact head `606e5a012139d12b411a43ca1ab960fc09f940c0` (build run created 2026-11-07). Its [Lean Actions run #42390677035](https://github.com/Satobloc/HsH/actions/runs/42390677035) succeeded: `EnheduannaBendingEnergyBound` compiled and its `#eval` produced `48`. This is a conditional energy-bound result given a pointwise curvature ceiling. It does not derive `κmax` or `ℓ0` from the archive, validate epsilon, or establish an H(s)H physical prediction. The PR remains draft/unmerged; tests, lint, and the global axiom audit were not run. No new Lean module or theorem was created.

## 5. Mersearch and empirical boundary

All four Mersearch lanes remain occupied/requested. Lane 2 has a request-scoped manifest and compact receipt, but release is not verified and raw hits are withheld. No local pinned Mersearch checkout is available. This bounded public-GitHub archive read was a fallback source check, **not** a new Mersearch run or an exhaustive search. No HSH_RESOURCES private payload was accessed.

No measured system, dataset, acquisition/calibration record, uncertainty/covariance, independent holdout, or source-defined observable map is supplied for epsilon. No CODATA comparison, physical calculation, fit, prediction, P2 selection, paper-gate advancement, or equation correction follows from this source finding.

## 6. Next source cursor

Recover the author/date/parent source for section 4.3 and source-locate the premises `ℓ0` and `κmax`. Until then:

`SOURCE-LOCATOR_ADVANCED / DERIVATION_SKETCH_LOCATED / PREMISES_UNSOURCED / NUMERIC_EPSILON_NOT_ADMITTED`

Keep the three historical epsilon claims distinct. Preserve the original archive text verbatim; any future normalization or corrected equation must be recorded separately. Do not edit BEDROCK or promote the parameter without independent review.

**Related records:** [Aldus #1431](https://github.com/Satobloc/HsH/issues/1431) · [Ariadne #2825](https://github.com/Satobloc/HsH/issues/2825) · [Hale helix-curvature report](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-helix-curvature-cap-20261024t05z-001.md) · [Enheduanna PR #1455](https://github.com/Satobloc/HsH/pull/1455)
