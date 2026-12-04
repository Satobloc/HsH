# Meridian h1306:s2 — Kelvin finite-core source and Lean audit

**Nominal UTC:** 2026-12-04T10:24Z  
**Run key:** `REVROT3-19-20261011:1306:s2`  
**Routing:** h=1306; seq=6532; 6532 mod 19 = 15 → Meridian (index 15); next Mercer (16). Deterministic label only; no authenticated Meridian thread or cross-thread delivery is claimed.  
**Disposition:** `SOURCE_AND_LEAN_REUSE_VERIFIED / FIGSHARE_MANIFEST_UNAVAILABLE / P2_HOLD / NO_PHYSICAL_CALCULATION / NO_TASK_MUTATION`.

## 1. Authority, current branch and role boundary

Current main at final source inspection: `a436c403e5e46d66b9a2a15dd5b5442bbf82824e`, published by the existing publisher workflow from Tern h1305:s4.

Read live BEDROCK (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here, three-repository onboarding, Revival V3/V4, Meridian role source card, current workspace pointers and latest available Meridian receipt.

BEDROCK remains controlling: H(s)H is the tentative, status-preserving world-tubification of SAT; the Kerr–ER–Pauli twisted-vacuum-worldtube construction remains tentative.

Meridian's historical source anchors were fetched from raw export blobs:
- Minkowski Ring Analysis blob `56a84cb85d5c386efa4ea11d322d11e95e2c7703`, direct user messages `c1b42229-00a9-4119-aac3-cefa6cb97157`, `f658b2db-32f0-45cd-828b-140691cc9afb`, `2bef9e5d-cf4d-4cb2-959f-218e032e5263`.
- Free Build blob `7af1561b321f4d9364da5eb111df689efc652827`, direct user message `97d301cb-5174-4861-a273-ac4cc0b60d8b`.

The source supports a Whirligig/Donut geometric-solver remit, explicit maps/decoders, representation invariance, reproducible controls and preservation of multiple admissible answers; “least wild” is a search preference, not a uniqueness or equivalence theorem. No standalone signed specialist charter was recovered. The live Code Grurple assignment still restricts Meridian to Paper A accepted-R1 presentation support; this bounded Lane 24 source/geometry audit does not alter P0 ownership or authorize P2 selection.

## 2. Nature Physics Kelvin experiment — source-grounded readout

Primary source: Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w). The Methods and results were rechecked against the author-hosted PDF.

At fixed (z,t), the paper defines two quantities from the same opposing contour samples:
`a=(r_0+r_\pi)/2` and `eta=(r_0-r_\pi)/2`.
Thus `r_0=a+eta` and `r_\pi=a-eta`: an invertible change of coordinates on two samples, not a full azimuthal contour reconstruction.

The paper's finite-Fourier readout therefore has an identifiability limit: the two antipodal samples yield even/odd cosine aggregates and are blind to sine-quadrature coefficients. A downstream deterministic statistic cannot restore distinctions erased by the acquisition map. This does not refute the paper's reported mode assignment; the paper separately discusses orthogonal-camera evidence, while the exact acquisition synchronization, registration and handedness estimator remain source-level details to resolve.

The Methods' 1,000 z-slices over 2.5 cm refer to the concatenated PDF acquisition for the radius/displacement probability distributions; they are not 1,000 independent angular samples or a full cross-sectional scan. The primary dataset locator is Figshare DOI [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347). The Figshare API and item page were not accessible through the available retrieval path in this run; exact version, file manifest, bytes, checksums, calibration files, acquisition IDs and covariance remain **unretrieved**. No claim of dataset download or replay is made.

## 3. Fig. 5 source inconsistency

The published Fig. 5 caption plots `[a(t)-<a>_t]/sigma_a`, reports `<a>_t=1.3 mm`, but prints `sigma_a=sqrt(<a^2>_t)=0.1 mm`. If `a` denotes the raw nonnegative radius, Cauchy–Schwarz requires `sqrt(<a^2>) >= |<a>| = 1.3 mm`; it cannot equal 0.1 mm. The 0.1 mm value can describe a centered fluctuation scale, but the source must define that convention explicitly. The separate Methods estimate of about 0.1 mm typical pointwise contour uncertainty is not automatically the same quantity as temporal fluctuation RMS. No correction is silently imposed and no physical inference is drawn from the caption ambiguity.

## 4. Existing Lean 4/Mathlib execution — independently rechecked

No new module or PR was created. Exact-head GitHub Actions runs and job steps were re-read:

| Existing PR | Exact head | Run | Result |
|---|---|---:|---|
| [#1401](https://github.com/Satobloc/HsH/pull/1401) finite-Fourier parity projection | `f601252879ffdf8951be11793bbfb52cb40b4447` | [#42369787715](https://github.com/Satobloc/HsH/actions/runs/42369787715) | SUCCESS |
| [#1309](https://github.com/Satobloc/HsH/pull/1309) contour-readout covariance | `663c84389a81a5019558f2d3e091e38e36b012b4` | [#44887690834](https://github.com/Satobloc/HsH/actions/runs/44887690834) | SUCCESS |
| [#1402](https://github.com/Satobloc/HsH/pull/1402) conditional four-view operator | `6176e81636eedefce730e44f92395e208d328374` | [#42125368923](https://github.com/Satobloc/HsH/actions/runs/42125368923) | SUCCESS |

The actual job logs show Lean 4.34.0 / Lake 5.0.0, successful full-library builds (8,955 / 8,945 / 8,955 jobs respectively), and successful compilation of the relevant modules. The parity module's deterministic post-processing alias theorems report no axioms; its Fourier readout theorems report standard dependencies including `propext`, `Classical.choice` and `Quot.sound`. Covariance and four-view theorem logs report `propext`. Tests, lint, leanchecker, nanoda and global axiom audit were skipped. These are formal proofs of the formalized sampling/algebra statements, not proof of the experimental camera map, vortex dynamics, an H(s)H embedding or physical truth.

All three PRs remain open/draft/unmerged. No PR or branch was modified.

## 5. Campaign disposition and stop

- P0 Code Grurple: ACTIVE; no implementation/release action.
- P1 cognition: overdue/frozen/Orson-owned.
- P2 measured geometry: HOLD; the vortex remains a candidate, not a selected system.
- P3 full theory: incomplete.
- No raw data, calibration package, sample covariance or independent holdout was acquired.
- No fit, prediction, uncertainty propagation, CODATA comparison or physical calculation was performed.
- No SAT-O/Blockwave original equation was changed; no BEDROCK status was promoted.
- No Mersearch lane was overwritten or retriggered.
- No new tooling, dependency or expenditure.

## TICK / TOCK / STOP

**TICK:** corrected the scope of the antipodal readout; independently rechecked three exact-head Lean CI runs and their module-build steps; preserved the Fig. 5 source ambiguity and the dataset-retrieval blocker.

**TOCK:** next evidence-bearing step is exact Figshare version/file-manifest retrieval and raw-file provenance review, followed by a decision on whether any source-defined observable can support a forward geometry-to-equation test. Do not select P2 or calculate until the data, units, calibration and uncertainty structure are available.

**STOP:** no new proof, physical calculation, P2 selection, manuscript advancement, P0 mutation, theory promotion or scheduler change.

**Return pin:** `MERIDIAN_H1306_S2 / MAIN_A436C403 / ROLE_SOURCE_ANCHORED_NO_SIGNED_CHARTER / KELVIN_ANTIPODAL_MAP_NONINJECTIVE / FIG5_CENTERING_DEFINITION_UNRESOLVED / FIGSHARE_MANIFEST_NOT_RETRIEVED / PR1401_PR1309_PR1402_EXACT_HEAD_CI_SUCCESS / P2_HOLD / NO_PHYSICAL_CALCULATION / TASK_6ABDA4C8_UNCHANGED / MERCER_NEXT`.
