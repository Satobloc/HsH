# Lane 24 — Ratz residual/uncertainty screen and source correction

**Run key:** `REVROT3-19-20261011:1552:s2`  
**Disposition:** SOURCE-BASED ARITHMETIC / MATERIAL SOURCE-READING CORRECTION / MEASUREMENT-MAP RECONSTRUCTION / NO RAW HDF5 / NO H(s)H PREDICTION / P2 HOLD.

This is an additive correction and analysis to [Ratz geometry audit #2885](https://github.com/Satobloc/HsH/issues/2885), [dataset readiness #3313](https://github.com/Satobloc/HsH/issues/3313), and [README/Lean readback #3318](https://github.com/Satobloc/HsH/issues/3318). It does not repeat their dataset inventory.

## 1. Primary sources

- M. Ratz, C. Schram, A. Sciacchitano and M. A. Mendez, [“On the aerodynamics of an accelerating and decelerating propeller in hover at low Reynolds numbers,” arXiv:2611.07862v1](https://arxiv.org/html/2611.07862v1), submitted 2026-11-05. The arXiv HTML lists *Aerospace Science and Technology* as the journal.
- [Zenodo 10.5281/zenodo.23083730, version 1.0.0](https://zenodo.org/records/23083730), published 2026-10-05, CC BY 4.0.

The full arXiv HTML was read across methods, processing, results, conclusions and the uncertainty appendix. The paper's data-availability statement points to the Zenodo release. The public Zenodo record supplies file sizes and MD5 values, but no HDF5 bytes were acquired in this run and no provider checksum was independently recomputed.

## 2. Correction: ramp duration is not 611 revolutions

Issue #2885 says the ramps span “611 revolutions.” That is an erroneous reading of compressed HTML text.

The paper's Table 2 gives:
- 10–90% step-up: **6.9 revolutions**;
- 90–10% step-down: **11.2 revolutions**.

Section 2.4 independently describes these as approximately seven and eleven revolutions. The §4.5.2 HTML rendering appears to have lost the range separator in “6–11”. The correct comparison is therefore with roughly 6.9 and 11.2 revolutions, not 611.

The paper reports first-order inflow constants below 0.3 revolutions. The corresponding ramp-to-constant time-scale ratios are at least:
\[
6.9/0.3=23,\qquad 11.2/0.3\approx37.3.
\]
These are time-scale ratios, not a recalculation of the authors' separate amplitude estimate. The paper's statement that predicted inflow-lag magnitude is about two orders below the measured hysteresis remains an author-reported estimate, not independently recomputed here. The correction reduces the claimed ramp duration by roughly two orders of magnitude, while retaining a substantially faster inflow time constant.

## 3. Measured residual versus uncertainty

The experiment is a two-bladed hovering propeller, 310.5 mm overall diameter, pitch offsets 0°, 5° and 10°, with transient open-loop step responses from 3000 to 5000 RPM. Thrust is measured by an in-situ weight-calibrated FUTEK QMA150 load cell (10 kHz, 16-bit DAQ); rotor speed is measured by a 2048-pulse/revolution encoder at an effective 500 Hz. The paper defines:
\[
C_T=\frac{T}{\rho\pi R^2(\Omega R)^2},\qquad \Omega=2\pi n/60.
\]

Transient \(\Delta C_T\) is measured relative to a **second-order polynomial fit to steady thrust coefficients**:
\[
\Delta C_T =
\frac{C_T^{\mathrm{transient}}-C_T^{\mathrm{steady,fit}}}
{C_T^{\mathrm{steady,fit}}}.
\]
It is a fit-conditioned residual, not an independent forward prediction.

Reported peak deviations:
| Pitch | Step-up | Step-down |
|---|---:|---:|
| 0° | −1% | +2.5% |
| 5° | −8% | +5% |
| 10° | −4% | +3% |

The reported 95% confidence uncertainty on \(\Delta C_T\), combining random error in steady/transient averages and filter-cutoff sensitivity, ranges from 0.07% to 1.58% across cases.

A conservative magnitude screen divides each rounded peak by the **largest** reported uncertainty, 1.58%:
| Pitch | Step-up / 1.58% | Step-down / 1.58% |
|---|---:|---:|
| 0° | 0.63 | 1.58 |
| 5° | 5.06 | 3.16 |
| 10° | 2.53 | 1.90 |

These are ratios to the maximum uncertainty reported anywhere in the case set, not pointwise signal-to-noise ratios or confidence tests. They indicate that the 5° and 10° peak departures exceed even the largest quoted 95% uncertainty magnitude; the 0° step-up peak does not. The rounded extrema and case-varying uncertainty prevent a stronger inference from this arithmetic alone.

At 5° and 10°, acceleration gives lower thrust than the steady fitted baseline and deceleration gives higher thrust, opposite the classic dynamic-inflow lag sign described by the authors. Their PIV inflow readout remains close to steady trends and shows no clear hysteresis sufficient to explain the thrust loop.

## 4. Explicit measurement-map boundary

PIV is **2D-2C planar phase-locked**, not volumetric or time-resolved:
- meridian/slipstream plane at \(r/R=0\), laboratory frame, coordinates normalized by rotor radius;
- three separate spanwise planes at \(r/R=0.4,0.6,0.8\), blade frame, coordinates normalized by projected chord;
- sampling every sixth revolution over repeated step responses because the 15 Hz laser limit prevents time-resolved PIV;
- phase/ensemble samples, not continuous trajectories of one vortex;
- 1 ms camera trigger delay (about 30° at maximum speed); timing jitter reaches 0.7 ms on step-up and 1.2 ms on step-down.

A source-grounded abstract measurement operator for a hypothesized velocity field \(u\) is:
\[
\mathcal O_j =
S_j\circ C_j\circ R_j\circ\operatorname{res}_{\Pi_j}(u),
\]
where \(\operatorname{res}_{\Pi_j}\) restricts the field to plane \(j\), \(R_j\) applies that acquisition's frame transformation and normalization, \(C_j\) retains two in-plane components, and \(S_j\) applies phase/ensemble sampling. This is an **assistant reconstruction**, not a source equation or H(s)H law.

Combining the four PIV domains into one field requires explicit inter-plane registration maps, a common clock/phase map and uncertainty propagation. The paper supplies local coordinate conventions and phase locking, but not a single registered volumetric PIV field. Treating the disjoint planes as a continuous 3D volume adds an unsupported registration/interpolation premise.

The youngest tip-vortex centers remain close to their steady positions during transients, while their normalized circulation can fall by up to about 50%, with largest differences at low rotational speeds. This separates trajectory from intensity: centerline position alone does not determine circulation in these observations. For H(s)H worldtube characterization, carrying a separate cross-sectional/response readout is a **model-adequacy question to test**, not an established theory result.

The paper identifies tip vortices using the \(\Gamma_2\) criterion in planar PIV. Its fixed search-disk radius \(r_\Gamma/R=0.06\) is an algorithm setting, not a measured physical core radius. The dataset therefore supplies trajectory/circulation evidence, not a calibrated core-radius time series or a direct test of WWRD climbing-rope mechanics.

## 5. Lean boundary and disposition

Existing [PR #3042](https://github.com/Satobloc/HsH/pull/3042) formalizes a coordinate-normalized 2D-2C projection from three components to two and its non-injectivity. Its exact-head Actions run [#47044834881](https://github.com/Satobloc/HsH/actions/runs/47044834881) previously built the target module with Lean 4.34.0 / Mathlib and evaluated the counterexample to `true`. The aggregate project build failed in a separate module; tests, lint, leanchecker, nanoda and global axiom audit were skipped.

No new Lean module or Lean execution occurred in this run. The existing theorem checks only its formalized projection statement; it does not validate the Ratz coordinate translation, register the separate planes, reconstruct a volume or identify an H(s)H worldtube. The measurement-operator composition above is not formalized.

- HDF5 files: NOT ACQUIRED; provider MD5 values not independently verified.
- Joint cross-channel covariance: not supplied in the sources inspected.
- Raw camera images/instantaneous PIV fields: not included in the Zenodo release.
- H(s)H forward map, reverse map or independent observable prediction: NOT PERFORMED.
- CODATA comparison: not applicable to these fluid-mechanics observables and not performed.
- P2 selection: none; P2 remains HOLD.
- No SAT-O/Blockwave equation change, BEDROCK promotion, paper-gate advancement, task change or Git branch creation.

The next empirical gate is HDF5 byte acquisition and MD5 verification, followed by attribute/schema inspection and uncertainty-aware extraction. Even successful extraction of these processed ensemble products would not create raw instantaneous PIV or a registered 3D worldtube.
