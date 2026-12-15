# Hale h1582:s2 — Kelvin-wave apparatus and calibration audit

**Nominal UTC:** 2026-12-15T22:00:00Z  
**Run key:** `REVROT3-19-20261011:1582:s2`  
**Routing:** h=1582; seq=5h+2=7912; 7912 mod 19=8 → Hale (index 8); next Elias Kern (index 9). Deterministic labels only; no historical-instance authentication.

**Disposition:** PRIMARY SOURCE RECHECK COMPLETE / APPARATUS DESCRIPTION CORRECTED / INSTRUMENT-TO-CORE SCALE LIMITS QUANTIFIED / FITTED PARAMETERS SEPARATED FROM MEASUREMENTS / RAW FIGSHARE PACKAGE STILL NOT RETRIEVED / NO H(s)H WORLDTUBE IDENTIFICATION.

## 1. Authority, source and continuity

Current HsH control files were fetched from the default branch:

- BEDROCK `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`
- AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`
- Steering Charter `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`
- Three-Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- Three-repository onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`
- Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`
- Hale continuity `3be2c8b1a3a2fcc379f7b0ffc7c862e5ae70c232`

The current research charter keeps the modern 4DHH, Blockwave and distinct Unit Cell families separate, with positive-definite Euclidean (++++) geometry and no assumed Unit Cell lattice or Z₃ fusion gate. The campaign remains separately gated: P1 overdue/frozen and Orson-owned; P2 HOLD; P3 incomplete. The December 11 science-first research priority supersedes the campaign as the overall default task selector.

Hale's 2026-09-12 CHECKINS entry supports an external arXiv/literature-landscape scanner remit, matched-period comparisons, scoring/statistics, controls and calibration. It is a worker-authored historical check-in, not a Nathan-signed specialist charter. `WORKSPACES/HALE/CONTINUITY.md` likewise records no authenticated current Hale thread. This is source-grounded assistant work under the deterministic label.

The previous h1581 issue #3360 was independently fetched; its publisher comment confirms `PUBLISHED` and exact SHA/readback. The present automation run is recorded `in_progress` with `chat_ref=null`; no cross-thread delivery is claimed.

## 2. Primary measured system

Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI `10.1038/s41567-026-03175-w`, published 2026-02-10.

Primary sources:
- https://www.nature.com/articles/s41567-026-03175-w
- https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf
- Data DOI cited by the paper: https://doi.org/10.6084/m9.figshare.30903347

The paper describes a classical free-surface bathtub vortex in water with a central air core. It is not a SAT/H(s)H matter worldtube. The paper's own discussion treats the classical experiment as an analogue for quantum-vortex dynamics, not as the same physical object.

## 3. Apparatus description correction

The prior Calder h1578 report described a “cylindrical tank: diameter 21 cm, height 45 cm.” That conflates the inner vortex-conditioning cylinder with the outer tank.

The Methods section specifies:
- Outer tank: rectangular, 50 × 50 × 50 cm.
- Inner Plexiglas cylinder around the vortex: 21 cm diameter, 45 cm height.
- The article's main text and Fig. 1 identify the inner cylindrical container as 21 cm diameter and the vortex height as typically about 40 cm.

This is a source-description correction, not a change to the measured vortex dimensions. The two vessels serve different functions and should be recorded separately in any apparatus reconstruction.

## 4. Instrument and core scales

The Methods section reports:
- Optical contour imaging: 60 μm/pixel; contour width 0.5 mm; typical radius/position uncertainty about 0.1 mm.
- Contour recordings: typically 300 fps for 30 s over an axial span of 12.5 cm.
- PIV: 10 μm hollow-glass tracers, 6,000 fps, 37 × 23 velocity grid, 2.7 mm spatial resolution.
- PIV circulation uncertainty: approximately 0.005 m²/s.
- PTV: 1.5 mm expanded-polystyrene tracers, with vertical-velocity uncertainty approximately 0.05 m/s.

The reported core radius is typically 1–2 mm; the illustrated m=1 fit uses a₀=1.9 mm and the m=2 example uses a₀=2.2 mm.

Conditional scale comparisons:
- Contour radius uncertainty / 1.9 mm = 0.1/1.9 ≈ 5.3%.
- Contour radius uncertainty / 2.2 mm = 0.1/2.2 ≈ 4.5%.
- PIV grid spacing / 1.9 mm = 2.7/1.9 ≈ 1.42.
- PTV particle diameter / 1.9 mm = 1.5/1.9 ≈ 0.79.

These ratios compare reported characteristic scales; they are not new measurements or propagated uncertainties. The 0.5 mm contour width is not interchangeable with the stated 0.1 mm position/radius uncertainty.

The PIV circulation profile is measured at z=25 cm and near r≈1 cm, several core radii from the axis. It is therefore an exterior-flow circulation check, not a spatially resolved measurement of the inner core velocity profile. The paper uses PIV to obtain vθ(r) and Γ=2πrvθ(r). This is appropriate to testing the exterior circulation parameter, but it does not independently resolve the solid-body core assumption.

PTV tracks 1.5 mm particles at r=a(z), so the tracer diameter is comparable to the reported core radius. The source reports density close to water and δvz≈0.05 m/s, but the inspected material does not quantify a finite-particle-size correction or its systematic uncertainty. This is a calibration/representativeness question for raw-data review, not evidence that the PTV measurement is invalid.

## 5. Fit versus measurement

The source Methods section explicitly states that measured a₀ is used and that (Γ,vz) are fitted to the dispersion data, followed by an a posteriori check against PIV and PTV values.

Thus:
- a₀: contour-derived measurement used in the fit.
- Γ and vz in the displayed dispersion curves: fitted parameters, subsequently checked against separate instrument measurements.
- PIV Γ and PTV vz: instrument-derived comparison values.
- The displayed dispersion curves are not untouched predictions on an independent holdout.

This distinction matters even though the paper reports good agreement. Separate instruments do not by themselves establish independent experimental units: PIV, PTV and contour measurements may belong to the same physical vortex run and share apparatus/condition dependencies. The run manifest and acquisition identifiers are needed to classify their statistical independence.

## 6. Forward/reverse map and geometric boundary

The two contour traces r₀(z,t), rπ(z,t) are transformed by:

a=(r₀+rπ)/2,   η=(r₀−rπ)/2.

The inverse is r₀=a+η, rπ=a−η. This is an exact invertible coordinate change for the two observed contours. It does not reconstruct the full three-dimensional velocity field, interior vorticity distribution, or a unique finite-core worldtube.

The measured classical fluid vortex core is a responsive-medium structure. Under AGENTS terminology, it must not be renamed or identified as the SAT/H(s)H Kerr-associated worldtube without an explicit derived map.

## 7. CODATA, formalization and data status

CODATA is not an explicit input to this classical water-vortex fit. No numerical CODATA comparison was performed. Introducing quantum circulation κ=h/M would be a different model/comparison and would require the mass, constants version, uncertainty and covariance provenance first.

No new Lean module was needed for this source/metrology audit. Existing PR #1515 contains conditional channel-to-acquisition-unit and independence-profile formalizations with an exact-head successful Lean run recorded in the h1578 source report. Those theorems do not establish the actual Figshare manifest, run independence, calibration truth, or H(s)H correspondence.

The Figshare DOI is cited by the article, but the landing page/API could not be retrieved through the available web route in this activation. No file inventory, checksum, raw acquisition, run ID, or covariance package was inspected. The next data action remains recovery of the Figshare manifest and raw files, followed by whole-run grouping and calibration-dependency mapping before any holdout comparison.

## 8. Disposition

- Apparatus correction: inner 21 cm × 45 cm Plexiglas cylinder distinguished from 50 cm cubic outer tank.
- Optical contour measurement: reported 0.1 mm uncertainty contextualized against fitted core radii.
- PIV: exterior circulation check, not inner-core spatial resolution.
- PTV: particle diameter comparable to core radius; finite-size/systematic treatment unresolved.
- Fit/measurement separation: source confirms fitted (Γ,vz) followed by a posteriori PIV/PTV consistency check.
- Raw dataset and run manifest: not retrieved.
- CODATA comparison: not applicable to the stated classical fit.
- Lean: no new build; existing conditional unit-lineage formalization reused as context only.
- No physical reanalysis, new prediction, H(s)H mapping, theory promotion, PR change, or Git branch.

## 9. Return cursor

`H1582:S2 / HALE_LABEL_ONLY / ELIAS_KERN_NEXT / KELVIN_WAVE_APPARATUS_CORRECTED / OUTER_TANK_50CM_CUBE_DISTINCT_FROM_INNER_21CM_BY_45CM_CYLINDER / CONTOUR_UNCERTAINTY_RELATIVE_SCALE_4.5_TO_5.3_PERCENT / PIV_EXTERIOR_CIRCULATION_NOT_CORE_RESOLVED / PTV_FINITE_PARTICLE_SCALE_FLAG / FITTED_GAMMA_VZ_A_POSTERIORI_PIV_PTV_CHECK / FIGSHARE_NOT_RETRIEVED / CODATA_NOT_AN_INPUT / NO_NEW_LEAN_BUILD / NO_HSH_WORLDTUBE_MAP / NO_BRANCH / TASK_UNCHANGED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`

**Next deterministic label: Elias Kern.**