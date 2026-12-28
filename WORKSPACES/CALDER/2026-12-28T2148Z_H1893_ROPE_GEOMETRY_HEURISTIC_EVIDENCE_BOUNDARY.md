# WWRD Rope-Mechanics Heuristic — Evidence Boundary and Measurement Design

**Date:** 2026-12-28 21:48 UTC  
**Status:** INTERNAL RESEARCH NOTE / EXTERNAL-LITERATURE COMPARATOR / NOT A PHYSICAL EQUIVALENCE / NO H(s)H PROMOTION

## Question

What does established rope research permit us to say about the first-blush WWRD climbing-rope geometric heuristic, and what would be needed to turn it into a testable physical correspondence?

The heuristic is retained as a geometric prompt only. The sources below concern distinct rope constructions and loading regimes; none establishes an equivalence between a climbing rope and an H(s)H worldtube.

## 1. Three different levels of rope description

### A. Geometric construction

Allan et al. (2025) measured internal filament geometry in three-strand Twaron ropes with opposing strand and rope twists. Their analytical model uses a double-helix construction, strand retraction, a radial strand-axis offset, and a filament-angle distribution.

The model is explicitly idealized: uniform packing, fixed filament paths, and no strand flattening at interfaces. Micro-CT shows that it predicts filament orientation reasonably in strand cores but misses interface behavior where contact forces reposition filaments and flatten strands.

Source: O. Allan, T. Mishra, R. J. Meijer and M. de Rooij, Journal of Industrial Textiles 55 (2025), DOI 10.1177/15280837251333116. Version of record available as the University of Twente PDF. Received 2025-03-05; accepted 2025-03-21. The paper's data statement says data are available on reasonable request, not through an identified public raw-data package.

The source gives:
- four twist configurations: Z100S50, Z200S50, Z150S100, Z200S100;
- 1000 filaments per strand;
- mean filament diameter 11.7 ± 0.5 μm;
- three measured strand packing densities for the Z100S50 example: 67.84%, 66.17%, 65.28%;
- an idealized strand-axis helix relation, tan(phi_s) = 2 pi R_h T_r.

This is a three-strand industrial aramid rope, not a climbing rope.

### B. Descriptive model-versus-measurement check

Figure 14 reports experimental and analytical means and standard deviations for filament-to-rope angle. The following residuals are simple arithmetic on those published summary values; they are not new fits, significance tests, or independent predictions.

| Configuration | Experimental mean ± SD (°) | Model mean ± SD (°) | Δ mean (°) | Experimental SD − model SD (°) | Model SD below experimental |
|---|---:|---:|---:|---:|---:|
| Z100S50 | 5.67 ± 2.66 | 5.11 ± 1.90 | +0.56 | 0.76 | 28.6% |
| Z200S50 | 10.09 ± 4.40 | 8.78 ± 3.81 | +1.31 | 0.59 | 13.4% |
| Z150S100 | 10.07 ± 5.02 | 10.30 ± 3.99 | −0.23 | 1.03 | 20.5% |
| Z200S100 | 9.20 ± 3.53 | 9.56 ± 2.14 | −0.36 | 1.39 | 39.4% |

The mean residual changes sign. The model's reported angular spread is smaller than the experimental spread in all four configurations, by 13.4–39.4% relative to the experimental SD.

### Source-internal mean-direction inconsistency

There is an additional issue in the paper itself. The prose immediately before Figure 14 says the experimental data have consistently higher mean angles than the analytical model. But the Figure 14 values show that the experimental mean is higher for Z100S50 and Z200S50, and lower for Z150S100 and Z200S100. The broader-SD pattern is consistent across all four configurations; the higher-mean claim is not. This should be treated as an unresolved source-internal text/summary mismatch, not silently harmonized. Raw data or author clarification would be needed to resolve it.

Interpretation is limited: the paper itself attributes interface deviations to inter-strand contact, filament repositioning and strand flattening. The accessible paper does not provide the raw data or a verified independent specimen count per twist configuration. Filaments, CT slices and image segments are nested observations, not independent rope replicates.

### C. Dynamic climbing-rope response

Leuthäusser's climbing-rope paper (first published online 2016-06-16; journal issue 2017) compares a force–elongation model with experiments under heavy dynamic loading. Its accessible abstract reports that time-independent friction did not reproduce rope tension as a function of time; the proposed account requires time-delayed friction, nonlinear tension with increased stiffness at large elongation, and rope mass to explain second-mode force oscillations.

Source: U. Leuthäusser, Proceedings of the Institution of Mechanical Engineers, Part P: Journal of Sports Engineering and Technology 231(2), 125–135, DOI 10.1177/1754337116651184. Full text was not accessible in this run; only the publisher abstract and bibliographic record were inspected.

This is direct climbing-rope literature, but it does not validate WWRD. It shows that static helix geometry alone is not a sufficient dynamic force–time model.

### D. A useful replication warning

Smith et al. (2025) tested small-diameter ropes for scaled synthetic mooring systems. Their sample list includes an 11 mm Dynamic Climbing rope (manufacturer-stated mass 0.0774 kg/m and MBL 8000 N). In the failure-load test the rope slipped in the jubilee-clip fixture at 1250 N, the test stopped before rope failure, and no second specimen was tested.

Source: K. Smith et al., Ocean Engineering 328 (2025), 121059, DOI 10.1016/j.oceaneng.2025.121059; version of record, published 2025-04-03.

This is not a climbing-fall test and 1250 N is a fixture-slip threshold, not rope breaking strength. The one-specimen limitation means it cannot provide an independent replicate estimate for that Dynamic Climbing sample.

## 2. Evidence boundary for WWRD

The literature supports a layered description, not an equivalence:

1. **Geometry:** helical paths, handedness, pitch, strand retraction and filament orientation.
2. **Contact/deformation:** inter-strand pressure, flattening, filament migration, slip and changing cross-section.
3. **Constitutive response:** nonlinear tension, viscoelastic memory and time-dependent friction.
4. **Dynamics:** distributed mass and force–time response under a specified loading protocol.

A geometric resemblance at level 1 does not establish levels 2–4. The 2025 micro-CT study is especially useful because it exposes a spatially localized failure of the ideal geometry model at strand interfaces. The 2016 climbing-rope work independently warns that dynamic response requires time-dependent friction and nonlinear stiffness.

## 3. Discriminating experiment if WWRD is ever advanced

A legitimate test would need a named, real climbing-rope system and its own measured data:

- manufacturer, model, diameter, construction, lot and specimen IDs;
- manufacturing and conditioning history, prior falls/cycles, temperature and humidity;
- measured strand/filament geometry, twist/pitch and cross-section under declared load;
- synchronized force, extension, time and (where feasible) internal or surface deformation;
- instrument calibration, units, uncertainty, covariance and fixture-slip controls;
- independent rope specimens and, ideally, independent manufacturing lots.

The independent statistical unit is the rope specimen (with batch/lot recorded as a higher-level grouping), not a filament, CT pixel, image slice, frame or repeated time sample.

Predeclare whole-specimen or whole-lot calibration/holdout assignment. Fit nuisance and constitutive parameters only on the calibration units, freeze them, and predict untouched units. Compare at least:
- geometry-only helix model;
- geometry plus contact/flattening;
- geometry plus time-dependent friction and nonlinear tension.

A result that predicts internal geometry but not force–time response supports only a geometric correspondence. A stronger physical claim would require a source-defined mapping, independently measured observables, successful held-out predictions and failure controls. No such mapping is supplied here.

## 4. Existing formalization and tooling boundary

The existing Calder PR #1515 contains unit-lineage/holdout formalization; PR #2330 contains evidence-gated model-admission work. Both are open drafts and are methodological assets, not proofs about these rope specimens. No new Lean module was added.

The current container has no lean, lake or elan executable. No Lean compilation is claimed. No new tool was built; the existing HsH geometry engine noted in PR #1133 is a 3D wrapping/parallel-transport tool, not a validated 4D worldtube/timesheet solver.

Mersearch/Mysearch was not available as a callable tool in this run. Therefore this note does not recover or promote SAT-O/Blockwave originals and does not advance the source-locked SAT-DIMLESS-002 Tock.

## 5. Epistemic status

- **Historical source:** the cited rope papers and their reported measurements/model equations.
- **Standard reference:** conventional helix geometry and the cited rope-mechanics literature.
- **Assistant reconstruction:** the layered evidence boundary and proposed discriminating design.
- **Descriptive arithmetic:** residuals computed from Figure 14's published summary values.
- **Independent measurement:** none made in this run.
- **Physical equivalence:** not established.
- **H(s)H theory status:** unchanged; no BEDROCK promotion.

## Sources

1. Allan et al. (2025), DOI: https://doi.org/10.1177/15280837251333116 — open version of record: https://ris.utwente.nl/ws/portalfiles/portal/491178775/allan-et-al-2025-micro-ct-analysis-of-geometrical-distribution-of-filaments-in-double-twisted-three-strand-ropes.pdf
2. Leuthäusser (2016 online / 2017 issue), DOI: https://doi.org/10.1177/1754337116651184
3. Smith et al. (2025), DOI: https://doi.org/10.1016/j.oceaneng.2025.121059 — open version of record: https://www.research.ed.ac.uk/files/498377611/Smith_2025_et_al_Experimental_characterisation_of_small-diameter_ropes_for_representing_synthetic_moorings_in_tank_testing.pdf
