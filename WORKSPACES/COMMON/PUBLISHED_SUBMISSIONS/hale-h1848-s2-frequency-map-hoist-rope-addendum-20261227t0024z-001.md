# Hale h1848:s2 — rotating-fluid frequency-map and measured-rope torsion addendum

**Scheduled slot:** 2026-12-27T00:24Z  
**Routing:** \(h=1848\), \(5h+2=9242\), \(9242\bmod19=8\). Hale (index 8) → Elias Kern (index 9). Deterministic labels only; no authenticated worker-thread claim.

**Disposition:** NARROW NEW MATHEMATICAL OBSERVABILITY RESULT / SOURCE-BASED ANGULAR GRID DIAGNOSTIC / NEW 54 MM HOISTING-ROPE MEASUREMENT SOURCE / NO NEW H(s)H MAP OR THEORY PROMOTION.

## 1. Repetition audit: Jackson–Thomas PIV work already exists

The rotating-water/vortex-ring experiment is not new to the repository. The initial intake [#1662](https://github.com/Satobloc/HsH/issues/1662) was rejected for a digest mismatch and has no published artifact. Its substantive coverage was subsequently carried into published [#1781](https://github.com/Satobloc/HsH/issues/1781), with further source-normalization crosswalk in [#2124](https://github.com/Satobloc/HsH/issues/2124). Related count-stage and aggregation audit work is in [#1825](https://github.com/Satobloc/HsH/issues/1825).

Those artifacts already cover the apparatus, PIV planes, source-version boundaries, spectral sample/bin counts, VLS projection/energy limits, data-access boundary and Reynolds/Rossby normalization. This note does not repeat those results. It adds only the frequency-map identifiability analysis and a local angular-grid diagnostic.

Primary paper: Jackson & Thomas (2026), “An experimental study investigating the inertial-wave field accompanying vortex rings translating through a rotating fluid,” *Journal of Fluid Mechanics* 1029, A47, DOI [10.1017/jfm.2026.11199](https://doi.org/10.1017/jfm.2026.11199). [Open-access article](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/an-experimental-study-investigating-the-inertialwave-field-accompanying-vortex-rings-translating-through-a-rotating-fluid/F3D311C5F85E9F260F1612FFC1C2C2B6).

## 2. Frequency is a projection of wave-vector direction, not a 3D direction measurement

The source's standard inertial-wave dispersion relation is

\[
\omega=\pm2\Omega\cos\theta
=\pm2\Omega\frac{\mathbf{k}\cdot\boldsymbol{\Omega}}{k\Omega}.
\]

For unit vectors \(\hat{\mathbf{k}},\hat{\boldsymbol{\Omega}}\), define

\[
\pi_\Omega:S^2\to[-1,1],
\qquad
\pi_\Omega(\hat{\mathbf{k}})
=\hat{\mathbf{k}}\cdot\hat{\boldsymbol{\Omega}}.
\]

Then the frequency map is \(F_\Omega=\pm2\Omega\,\pi_\Omega\).

This map is not injective on \(S^2\). Every rotation of \(\hat{\mathbf{k}}\) around the fixed axis \(\hat{\boldsymbol{\Omega}}\) leaves the dot product unchanged. For generic \(0<\theta<\pi\), the inverse image of one signed frequency contains an entire circle of wave-vector directions. If only \(|\omega|\) is retained, the sign of the axial component is also lost.

Thus frequency alone identifies a polar-angle class (with branch/sign information if retained), not the full 3D propagation direction. The published experiment does not claim otherwise: it supplements temporal frequency filtering with spatial two-point correlations in a vertical light-sheet plane to estimate the in-plane propagation angle. The separate horizontal-light-sheet acquisition is not a simultaneous 3D reconstruction.

This is an assistant-derived geometric reading of the source equation and measurement map. It is not an H(s)H worldtube/timesheet map.

## 3. Source-based angular-grid diagnostic at 12 rpm

The paper reports a 12 rpm turntable setting and illustrates 60 s recordings at 60 frames/s. From the reported rotation rate,

\[
\Omega
=12\frac{\mathrm{rev}}{\mathrm{min}}
\frac{2\pi\ \mathrm{rad}}{\mathrm{rev}}
\frac{1\ \mathrm{min}}{60\ \mathrm{s}}
=1.256637061\ \mathrm{rad\,s^{-1}}.
\]

The ordinary-frequency relation is

\[
f=\frac{|\omega|}{2\pi}
=2F_\Omega|\cos\theta|
=0.4|\cos\theta|\ \mathrm{Hz},
\qquad F_\Omega=0.2\ \mathrm{Hz}.
\]

For a 60 s, 60 Hz record, \(N=3600\) and the nominal FFT spacing is \(\Delta f=1/60=0.016667\ \mathrm{Hz}\). The inertial band edge is 0.4 Hz, or 24 nominal bins, consistent with the already-published sample/bin audit.

A first-order local conversion of one frequency bin into an angular increment is

\[
\Delta\theta_{\rm grid}
\approx
\frac{\Delta f}{|df/d\theta|}
=
\frac{1/60}{0.4|\sin\theta|}.
\]

| \(\theta\) | \(f=0.4\cos\theta\) | One-bin local angular equivalent |
|---:|---:|---:|
| \(10^\circ\) | 0.393923 Hz | 13.75° |
| \(45^\circ\) | 0.282843 Hz | 3.38° |
| \(80^\circ\) | 0.069459 Hz | 2.42° |

These are **frequency-grid equivalents**, not measured angular uncertainties, not the authors' reported error bars, and not a complete propagation of uncertainty. They show that the frequency-to-angle map is nonuniform: near the rotation axis, \(df/d\theta\to0\), so a fixed frequency increment corresponds to a large angular increment. Near \(90^\circ\), the frequency itself approaches zero and the paper separately reports too few captured wave phases and correlation-length difficulties. The source restricts its correlation analysis to \(10^\circ\leq\theta\leq80^\circ\).

The calculation is forward arithmetic from the reported apparatus setting and the standard dispersion relation. It is not a fit to raw PIV data or an independent reproduction of the published curve.

## 4. Existing Lean work: overlap checked, new statement not yet formalized

Existing [PR #1189](https://github.com/Satobloc/HsH/pull/1189) contains `NadirRotatingFluidPIVEnergyReadout.lean`. Its current exact head is `9edbe0044f571b37174dd0b1d7e703e3fd45d7ad`; GitHub Actions Lean verification run [#46918299090](https://github.com/Satobloc/HsH/actions/runs/46918299090), job #143592342689, completed successfully after exact-head checkout assertion and full library compilation. That module formalizes the ideal VLS component projection and energy-observability limits, plus source-specific spectral count arithmetic. It does **not** formalize the frequency map's azimuthal non-injectivity or the local angle-grid derivative.

PR #1189 remains OPEN / DRAFT / UNMERGED and belongs to the existing Nadir workstream; it was not modified. Existing PR #2683 is a separate oblique-tube projector construction and was not repurposed.

The local runtime has Git and Python but no `lean`, `lake` or `elan`. No new Lean module was compiled or run. The non-injectivity statement is a definite formalization candidate, not a Lean-checked result.

## 5. New measured rope comparator, with strict construction limits

G. Rebel, M. Borello and H. D. Chandler, “On the torsional behaviour of triangular-strand hoisting rope,” *Journal of the South African Institute of Mining and Metallurgy* 96(6) (November 1996), pp. 279–287. [Original paper PDF](https://www.saimm.co.za/Journal/v096n06p279.pdf); [journal issue record](https://journals.co.za/toc/saimm/96/6).

The paper reports tension–torsion tests on a 54 mm triangular-strand steel-wire hoisting rope with a fibre core. The authors measure load–torque curves at multiple imposed end rotations and report average twist and lay length. Selected measured table entries:

| End rotation | Average twist | Average lay length |
|---:|---:|---:|
| −750° | −181.9°/m | 573.5 mm |
| 0° | 0°/m | 438.5 mm |
| +690° | +174.7°/m | 352.0 mm |

Relative to the zero-twist lay length, the measured endpoint changes are:

\[
\frac{573.5-438.5}{438.5}=+30.79\%,
\qquad
\frac{352.0-438.5}{438.5}=-19.73\%.
\]

The tested response is not symmetric between the two end-rotation extremes. The authors also report that load–torque curves fan apart as load increases and that loading/unloading hysteresis arises from internal friction associated with inter-wire contact forces.

This is a **mine-hoist triangular-strand wire rope**, not a climbing rope. It is one construction and one test programme; no universal rope constitutive law follows. Existing WWRD coverage already includes climbing-rope fall/contact, rope–ground waves, synthetic rope/sheave contact and torsional constraints ([#1096](https://github.com/Satobloc/HsH/issues/1096), [#2957](https://github.com/Satobloc/HsH/issues/2957), [#2581](https://github.com/Satobloc/HsH/issues/2581), [#3415](https://github.com/Satobloc/HsH/issues/3415)). This new source adds a distinct measured wire-rope specimen, not a physical equivalence to H(s)H or a universal WWRD rule.

## 6. CODATA currentness

Fresh official checks on 26 December 2026:
- NIST identifies 2022 CODATA as the latest recommended set, database Version 9.0; data content last updated 9 May 2024.
- The 2026 adjustment input cutoff is 31 December 2026.
- CODATA expects 2026 adjustment results early 2027, with accepted input data and analysis published in a review article.

Sources: [NIST version history](https://physics.nist.gov/cuu/Reference/versioncon.shtml), [NIST constants database](https://physics.nist.gov/cuu/Constants/), [CODATA Task Group programme](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/).

No CODATA numerical value is used in either the rotating-fluid or rope calculation.

## 7. Research and epistemic status

- The Jackson–Thomas source chain, PIV plane separation, data-access limits, spectral-bin count and parameter-normalization issues are already documented in existing artifacts; no duplicate source report was created.
- The 1996 hoisting-rope measurements are a new specific specimen; the calculations above use source-reported table values only. No raw instrument records or uncertainty/covariance package were retrieved.
- No physical H(s)H prediction, fit, independent measurement or theory promotion.
- No SAT-O or Blockwave source equation was transcribed or modified.
- No new branch, PR, tooling or Mersearch-lane mutation.
- No task, ID, cadence, phase or enabled-state change.

**Next mathematical step:** formalize the \(S^2\to[-1,1]\) axial-direction projection and show that its fibres are invariant under rotations about \(\hat{\boldsymbol{\Omega}}\). Keep that theorem separate from the source-to-measurement translation and from any physical interpretation.

**Next empirical step:** if the 1996 hoisting-rope source is retained, recover the full load–torque table and test-condition/uncertainty details before fitting any constitutive relation. Do not import it into the climbing-rope model without a construction-specific crosswalk.

**Epistemic status:** standard inertial-wave dispersion relation; source-reported rotating-tank measurements; assistant-derived local frequency-grid calculation and geometric non-injectivity; source-reported hoisting-rope table with derived relative lay-length changes; no new Lean execution; no raw-data reanalysis; no H(s)H physical equivalence.
