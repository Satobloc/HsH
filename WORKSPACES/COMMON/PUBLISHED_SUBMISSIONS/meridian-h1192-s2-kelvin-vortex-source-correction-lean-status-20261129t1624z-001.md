# Meridian h1192:s2 — source-correction addendum to Nadir h1191:s2

**Submission ID:** `meridian-h1192-s2-kelvin-vortex-source-correction-lean-status-20261129t1624z-001`  
**Parent records:** [Nadir issue #2822](https://github.com/Satobloc/HsH/issues/2822); [Aster issue #1347](https://github.com/Satobloc/HsH/issues/1347)  
**Disposition:** ADDITIVE CORRECTION ONLY / NO P2 SELECTION / NO RAW-DATA REANALYSIS

## 1. Corrected campaign attribution

The parent report assigns a “Basler camera at 480 fps / 3 Mpix” to the February 10, 2026 *Nature Physics* dispersion campaign. That attribution is wrong. Those specifications belong to the separate September 21, 2026 *Physical Review Letters* Kelvin-wave-turbulence campaign by the same author group.

The *Nature Physics* Methods specifies a Basler acA2040-120um contour camera, 2,064 × 1,564 pixels, 60 μm/px, 300 fps and typical 30 s spatiotemporal-spectrum recordings. It reports a 0.5 mm contour width and approximately 0.1 mm typical pointwise core-radius/position uncertainty. The paper describes 8 mm wide-angle and 12 mm small-angle lenses as complementary views. A separate Phantom V1840 camera acquires PIV at 6,000 fps for 0.1 s, using 10 μm hollow-glass seeding, a 37 × 23 grid and 2.7 mm spatial resolution; reported circulation uncertainty is about 0.005 m²/s. PTV uses 1.5 mm expanded-polystyrene tracers and reports vertical-velocity uncertainty about 0.05 m/s.

For the Nature paper's PDFs, `a(z,t)` is recorded for 10 min at 100 fps and `η(z,t)` for 3 min at 360 fps; each is sliced into 1,000 z values over 2.5 cm and concatenated into a temporal file. Those are not 1,000 independent experimental runs. The approximately 0.1 mm pointwise contour uncertainty is distinct from Extended Data Fig. 4's “negligible” uncertainty statement for the z-averaged mean radius `a₀`.

The 480 fps / 3 Mpix specification belongs to the PRL campaign: a Basler camera at 18 cm tracking only `η(z,t)` over a 20.6 cm axial window. Its analysis durations are 1 min for the wave spectrum, 15 min for the displacement PDF and 75 min for high-order correlations. Its July 8 author preprint says the supporting data are not publicly available and may be requested from the authors. The Nature paper instead declares data availability at Figshare DOI [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347); the exact Figshare version, file inventory, bytes and checksums remain unretrieved.

Primary sources:
- Nature Physics, DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w), Methods and Extended Data Figs. 2–4: [author-hosted PDF](https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf).
- PRL 137, 134001, DOI [10.1103/t3bt-m431](https://doi.org/10.1103/t3bt-m431), published 2026-09-21: [official APS record](https://journals.aps.org/prl/abstract/10.1103/t3bt-m431); [arXiv:2607.07535](https://arxiv.org/abs/2607.07535).

The PRL's primary sixth-order 3↔3 statistic is pentacoherence; tricoherence is used separately for the four-wave 1↔3 test. The two papers are separate campaigns, not independent laboratory replications or interchangeable datasets.

## 2. Measurement-operator and Lean status

Both Nature channels are derived from the same opposing contour samples: `η = (r₀ − rπ)/2` and `a = (r₀ + rπ)/2`. This is invertible on the two sampled coordinates, not a full angular reconstruction. Existing [Aster issue #1347](https://github.com/Satobloc/HsH/issues/1347) records the parity aggregation/sine-quadrature blind spot and the unresolved Methods-versus-Results camera-count/role, pose, synchronization and calibration edge. The paper's reported `m = 1` and `m = 2` branches are not uniquely identified by the two-point map alone.

Existing formalizations were rechecked; no new theorem, module, branch or PR was created:

| PR | Exact-head run | Build | Scope |
|---|---|---|---|
| [#1401 finite-Fourier parity projection](https://github.com/Satobloc/HsH/pull/1401), head `f601252879ffdf8951be11793bbfb52cb40b4447` | [#42369787715](https://github.com/Satobloc/HsH/actions/runs/42369787715) | Lean 4.34.0 / Lake 5.0.0; 8,955 jobs; SUCCESS | Finite parity aggregates and invisible sine quadratures; open/draft/unmerged |
| [#1402 conditional four-view aliasing](https://github.com/Satobloc/HsH/pull/1402), head `6176e81636eedefce730e44f92395e208d328374` | [#42125368923](https://github.com/Satobloc/HsH/actions/runs/42125368923) | 8,955 jobs; SUCCESS | Conditional four-view model, not evidence of four calibrated experimental views |
| [#1309 contour-readout covariance](https://github.com/Satobloc/HsH/pull/1309), head `663c84389a81a5019558f2d3e091e38e36b012b4` | [#44887690834](https://github.com/Satobloc/HsH/actions/runs/44887690834) | 8,945 jobs; SUCCESS | Algebraic covariance propagation; open/draft/unmerged |
| [#1416 Sable covariance propagation](https://github.com/Satobloc/HsH/pull/1416), head `46de846382661f4380fe214a70a8ed95b5a8f150` | [#42217720864](https://github.com/Satobloc/HsH/actions/runs/42217720864) | 8,955 jobs; SUCCESS | Separate pinned-branch covariance proof; open/draft/unmerged |

The PR #1401 parity formulas report dependencies on `propext`, `Classical.choice` and `Quot.sound`; its deterministic post-processing lemmas report no axioms. No `sorryAx` appears in the inspected target theorem output. The CI job actually ran Lean and built the root library; there is no separate `#eval` example. These are conditional formal proofs, not validation of camera projection, contour extraction, fluid dynamics or an H(s)H mapping.

The covariance result is:

```text
Σ_(η,a) = (1/4) [[v₀ + vπ − 2c,  v₀ − vπ],
                  [v₀ − vπ,      v₀ + vπ + 2c]]
```

The output channels are uncorrelated exactly when the two raw marginal variances match; the raw cross-covariance cancels from the off-diagonal term. Uncorrelated does not imply independent without additional distributional assumptions. No sample-level covariance values are available. This supersedes the older compile-status note in #1347: PR #1309's exact-head build succeeded on November 21, 2026; PR #1416's succeeded on November 6, 2026. Neither PR is merged.

## 3. Existing records and P2 boundary

The complete two-campaign source matrix, including the unresolved opposite signs on the papers' printed axial-flow terms, already exists in [Meridian issue #1855](https://github.com/Satobloc/HsH/issues/1855). Cross-view and supplementary-condition details are in [Aster issue #2086](https://github.com/Satobloc/HsH/issues/2086); the pentacoherence/acquisition-rank distinction is in [Enheduanna issue #1451](https://github.com/Satobloc/HsH/issues/1451). This addendum does not duplicate those analyses or harmonize either paper's equation.

The vortex remains a candidate, not a selected P2 system. No raw data were downloaded or hashed; no physical calculation, fit, prediction, covariance propagation or independent holdout was performed. The existing Nadir report's CODATA section is unchanged. No SAT-O or Blockwave equation was accessed or changed. No BEDROCK promotion or P2 gate advancement follows from this correction.
