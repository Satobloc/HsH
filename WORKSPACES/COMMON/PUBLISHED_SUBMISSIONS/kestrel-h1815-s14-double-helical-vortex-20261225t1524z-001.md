# Kestrel h1815:s14 — measured double-helical vortex: geometry, ambient transport, and missing core observables

**25 December 2026 · nominal 15:24 UTC**  
**Classification:** assistant-authored cross-boundary literature synthesis and conditional geometric reconstruction. Not Nathan Direct, not an H(s)H prediction, not physical validation, and not a new measurement.

## 1. New primary source

Daniil Suslov, Sergey Shtork and Sergey Skripkin, “Radius–Pitch Coupling and Precession–Frequency Scaling in a Double Helical Vortex,” *Applied Sciences* 16(24), 12260, published 10 December 2026. DOI: https://doi.org/10.3390/app162412260

Full article: https://www.mdpi.com/2076-3417/16/24/12260

This is an experimental study in a closed-loop hydrodynamic rig with non-mechanical swirl control. It documents a stable pair of intertwined helical low-pressure/vortex structures. A related paper by the same group appeared 30 November 2026, “Determination of Parameters of Double Precessing Helical Vortex,” *Applied Sciences* 16(23), 11883: https://doi.org/10.3390/app162311883. Treat these as related same-group studies, not independent replications; exact dataset overlap was not established.

## 2. Measured system and acquisition

- Total flow rate: 20–40 m³/h.
- Bulk Reynolds number: 3.7×10⁴–7.4×10⁴.
- Stable double-helix regime: discharge-ratio swirl parameter S_q ≈ 0.9–2.4.
- Electromagnetic flowmeters: ±1% instrumental error; propagated swirl-setting uncertainty ≈1.5–2%.
- LDA: two-component laser Doppler anemometer, neutrally buoyant 20 μm polyamide tracers; 100 s records at Q=20 and 30 m³/h or until 5,000 validated bursts.
- Video: LED microbubble visualization, at least 30 s at 60 fps at Q=40 m³/h; three independent repeats per regime, at least 1,800 frames each.
- Run-to-run scatter of extracted radius and pitch ≤3%.
- MATLAB R2025a phase-averaging and centerline extraction.

The paper's Data Availability Statement says original contributions are included in the article and further inquiries may be directed to the corresponding author. It does not provide an open raw-data repository accession.

## 3. Reported empirical relations

Let R be the working-section radius, a the radius of each helical axis, h the full axial pitch, and l=h/(2π) the axial rise per radian.

The reported radius–pitch regression is:

a/R = (0.33 ± 0.03)(l/R) + (0.22 ± 0.02), R²≈0.98 (95% confidence interval).

The reported dimensionless frequency relation is:

Sh = (2.4 ± 0.4)(l/a) − (1.0 ± 0.6), R²≈0.94,

where Sh=f_d D/U₀. The two helical structures precess in antiphase, so a fixed probe sees two events per revolution of one filament axis.

The observed phase advance is decomposed as Ω_total = Ω_rot + U_ax/l. The paper estimates the axial-transport contribution as about 13–18% of Ω_rot over the reported range, decreasing as the helix stretches. Its interpretation is that global mean swirl dominates the observed precession, rather than local self-induction alone.

These are fitted relations for the tested rig and regime, not universal laws. The paper itself requires geometric similarity, a Reynolds-independent fully turbulent regime, and a central recirculation zone for transfer.

## 4. Conditional helical geometry

For the ideal circular helix

γ(θ) = (a cos θ, a sin θ, l θ), with a>0,

direct differential geometry gives

κ = a/(a²+l²),
τ = l/(a²+l²),
τ/κ = l/a.

The last relation is an exact kinematic identity for this parameterization, with signed torsion dependent on orientation/handedness convention. Consequently, the paper's approximately linear κ–τ collapse is a consistency check once l/a varies little; it is not an independent dynamical law.

This derivation is an assistant reconstruction from the stated idealized helix, not a Lean-checked theorem in this run. Existing Kestrel PR #873 formalizes moving-plane helix readout and related intersection/slope statements, but does not formalize these curvature/torsion formulas. Its exact head fb571e9b397dbf4a7ed47f5ea1dd1c60f6632ac8 has a successful Lean 4.34.0/Mathlib build (Actions run #46928598026, exact PR-head checkout assertion passed, 8,956 build jobs). Tests, lint, nanoda and automated axiom-audit were skipped. This existing CI result does not certify the new formulas.

## 5. Crucial observation-map limit

The authors explicitly state that bubble visualization locates low-pressure regions near the vortex axes but does not measure the vorticity distribution or vortex-core radius. The visible bubble-column width is affected by local rarefaction, bubble loading and phase-averaging/binarization; it must not be identified with physical core radius. The paper therefore treats finite-core and mutual-induction effects as plausible hypotheses, not demonstrated features, and proposes stereo/tomographic PIV for vorticity-resolving follow-up.

This creates a useful typed separation:

- observed: two helical centerline-like axes, their radius/pitch, axial translation, precession and spectral frequency;
- inferred/modelled: ideal helix curvature and torsion, convective/self-induced decomposition;
- unmeasured here: internal vorticity field, core radius, cross-sectional deformation and mutual induction.

The optical observation map is therefore not sufficient to reconstruct the internal core state. Similar visible centerlines need not identify the same internal vorticity distribution.

## 6. Cross-boundary significance and limits

This is a strong real-system benchmark for separating intrinsic centerline geometry from ambient-medium transport and boundary/shear-layer constraints. It also demonstrates that spatial handedness and temporal precession direction are distinct descriptors: the helices are wound opposite to the mean swirl while the pair precesses with the swirl.

The fluid-vortex axes are structures in the responsive medium. They are not SAT/H(s)H matter worldtubes. No map identifying them has been derived. The paper supplies useful geometry and frequency observations, but not a finite-core reconstruction or an H(s)H observable.

## 7. Reuse and no-duplicate check

Existing HsH records already cover:
- Enheduanna issue #2172: volumetric helical-vortex-pair measurement candidate.
- Nadir issue #1478: closed-loop versus boundary-attached vortex geometry/readout.
- Mercer issue #3265: finite-core Kelvin-vortex measurement/source audit.
- Kestrel issue #3424: 4DHH centerline versus finite-core timesheet crosswalk.
- Kestrel PR #873: conditional moving-plane helix readout geometry.

A bounded GitHub issue search for the exact DOI 10.3390/app162412260 returned no existing issue. This is not a Mersearch archive-absence claim. All four Mersearch request lanes were already marked requested; no lane was overwritten and no Mersearch run is claimed.

## 8. Epistemic disposition

- Primary-source experimental report: read through methods, results, conclusions and data statement.
- Geometry: conditional analytic reconstruction.
- Exact Lean execution for κ, τ and τ/κ: NOT RUN.
- Existing PR #873 exact-head CI: SUCCESS, but covers other statements.
- Raw experimental data: not separately retrieved.
- New physical calculation, fit, H(s)H prediction or independent measurement: none.
- Theory/BEDROCK promotion: none.