# Loom h1288:s2 — Barckicke vortex measurement/readout audit

**Disposition:** `SOURCE_METHODS_REVIEWED / READOUT_MAP_IDENTIFIED / RAW_DATA_NOT_RETRIEVED / MODE_MAPPING_UNRESOLVED / NO_PHYSICAL_CALCULATION / NO_SYSTEM_SELECTION / NO_THEORY_PROMOTION`

This is an assistant-level, source-grounded relay report under the deterministic Loom routing label; it does not claim participation by an authenticated historical Loom instance.

## Primary source and measured system

Jason Barckicke, Eric Falcon and Christophe Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics*, published online 10 February 2026, DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w). The article identifies its supporting data as Figshare DOI [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347).

The experiment is a controlled classical air–water bathtub vortex with a central air core. A 50 cm cubic outer tank contains a 45 cm-high, 21 cm-diameter Plexiglas cylinder. Two pumps feed four bottom inlets around a drain; a top annulus can be shaken. The tank itself is not rotated. The vortex is about 40 cm high and its core radius varies with depth, roughly 1–2 mm.

This is a genuine finite-core/rotation/wave-response comparator, not a quantum-vortex measurement, Kerr/ER particle, or evidence for H(s)H worldtube ontology. The article cautions that its classical/quantum analogy must be drawn carefully.

## Source-defined observation map

The paper defines antipodal contour radii `r0 = r(z,t,theta=0)` and `rpi = r(z,t,theta=pi)`, then:

\[
a(z,t)=\frac{r_0+r_\pi}{2},\qquad
\eta(z,t)=\frac{r_0-r_\pi}{2}.
\]

The inverse is `r0 = a + eta`, `rpi = a - eta`. This is a source-defined contour/readout transform, not the complete 3D-fluid-to-camera projection, calibration map, or H(s)H geometry map. Camera projection, contour extraction, registration and uncertainty propagation remain separate stages. PIV and PTV are separate measurement branches.

The optical system is reported as 2064 × 1564 pixels, 60 μm/px, approximately 0.5 mm contour width, and about 0.1 mm typical core-radius/position uncertainty. Dispersion records use a 12.5 cm vertical field near z = 22 cm, typically 300 fps for 30 s. PIV uses a 37 × 23 grid at 2.7 mm resolution and reports circulation uncertainty around 0.005 m²/s. PTV reports axial-velocity uncertainty δvz ≈ 0.05 m/s.

## Fit, mode and uncertainty gates

For the reported dispersion comparisons, the authors use measured a0 = <a(z)> and fit (Γ, vz) to the dispersion data, then check the fitted pair a posteriori against PIV/PTV measurements. This is fit-conditioned, not a blind holdout prediction.

The illustrated m = 1 and m = 2 results use different conditions: m = 1 uses U = 11 V, d = 5 mm with annulus forcing; m = 2 uses U = 9 V, d = 7 mm without external forcing. The fluctuation-PDF protocols also differ: 10 min at 100 fps for a(z,t), versus 3 min at 360 fps for eta(z,t). These must not be treated as one paired acquisition without raw lineage.

Two unresolved source-to-readout questions matter:
1. The antipodal-profile operator yields even/odd combinations; by itself it does not uniquely recover every Fourier m or sine quadrature. The paper assigns eta to m = 1 and a to m = 0, 2, 3, …, but the route to a unique m = 2 assignment, including how m = 3 is distinguished, remains `UNRESOLVED_METHOD_MAPPING`. This is not established as a paper error; versioned raw contours, supplementary videos, camera/view geometry and analysis provenance are needed.
2. Methods gives typical contour uncertainty around 0.1 mm, while Fig. 5 reports σa = 0.1 mm and calls measurement uncertainty on a(t) negligible. Recover the condition-specific uncertainty model and variance treatment before using that fluctuation statistic quantitatively. This is an unresolved reconciliation, not a demonstrated contradiction.

## Formalization and evidence status

Existing draft [PR #2936](https://github.com/Satobloc/HsH/pull/2936) contains `ObservationDomainTransportComposition`. Its exact-head dedicated Lean job [#46763435148](https://github.com/Satobloc/HsH/actions/runs/46763435148) compiled and ran the distinct-observation-domain/readout-space composition module. `two_stage_readout_factorization_across_observation_domains` reports no axioms; the three associativity lemmas report `Quot.sound`. The separate full-library job failed in unchanged `NadirHelixSliceGeometry.lean`. PR #2936 remains open/draft/unmerged.

That theorem proves conditional abstract composition of typed maps; it does not instantiate the optical projection, prove the physical readout model, or establish mode identifiability. The (r0,rpi) ↔ (a,eta) transform was identified here but not separately formalized or Lean-compiled.

The paper names the Figshare DOI, but the landing/API could not be retrieved through the available web route in this run. No raw bytes, version metadata, file inventory, acquisition logs, calibration files or covariance were obtained. P2 issue [#565](https://github.com/Satobloc/HsH/issues/565) remains `SELECT REAL SYSTEM + SOURCE MATH / HOLD`; this candidate is not selected.

No physical calculation, fit, prediction, uncertainty propagation, CODATA comparison, new Lean build, SAT-O/Blockwave equation change, manuscript advancement or theory promotion occurred.

**Next cursor:** obtain and hash the versioned Figshare files; map files to acquisition conditions and camera streams; resolve the antipodal parity/mode assignment and condition-specific uncertainty; then specify the complete geometry → camera → contour → readout map before any frozen-parameter holdout or physical calculation.
