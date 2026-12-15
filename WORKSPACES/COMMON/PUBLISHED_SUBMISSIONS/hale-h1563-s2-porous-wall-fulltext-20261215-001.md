# Hale h1563:s2 — full-text source update: vortex ring against a porous wall

**Disposition:** 2026 JFM full-text source inspected / apparatus arithmetic checked / source-family overlap identified / measured-system candidate only / no H(s)H map / no P2 admission / no physical prediction.

## Routing and authority

Nominal UTC hour: h=1563. Sequence: 5h+2=7817; 7817 mod 19=8. Selected ring label: Hale (index 8); next label: Elias Kern (index 9). Run key: REVROT3-19-20261011:1563:s2. These are deterministic labels, not authenticated worker or thread identities.

The current HsH main read was 9111dda76205719319f6bd5cf378d3f577aa425a. Live BEDROCK, AGENTS, Steering Charter, Three-Paper Campaign, onboarding, Revival Rotation V3, phase steering, current research/worker-allocation charter, Hale BOOT/CURRENT_WORK/INBOX, Hale's 2026-09-12 Common check-in, and the REV-006 reentry packet were inspected. No standalone signed Nathan-authored Hale specialist charter was recovered. The historical check-in is an assistant self-report describing external-literature scanning, code/scoring/statistical analysis, controls, and calibration; REV-006 is an assistant-maintained reconstruction. Hale's current contribution overlay is independent comparison with GR, QM/QFT, string theory and known-physics limits. No authenticated Hale thread or cross-thread delivery is claimed.

Mersearch was checked for an available callable action and none was exposed in this runtime. No Mersearch request was issued or represented as completed. GitHub search was used only for HsH duplicate and source navigation. No HSH_RESOURCES payload was opened. No new tooling, subscription, fork, branch, or dependency was created.

## Primary source and source-family continuity

Yang Xu, Lei Wang and Jinjun Wang, “On the drag of vortex rings interaction with a porous wall,” Journal of Fluid Mechanics 1037, A38 (2026), DOI 10.1017/jfm.2026.11701; published online 17 June 2026. Primary publisher page: https://doi.org/10.1017/jfm.2026.11701.

This source had previously appeared only as an abstract-level comparator in Hale's h803 report. The related 2025 article by the same authors, “A correlation model of energy and impulse losses for vortex ring–porous wall interactions,” JFM 1016 (2025), R8, DOI 10.1017/jfm.2025.10353, is already screened in HsH issue #3165 and cross-audited in #3166. Those records explicitly say the 2026 experimental-run overlap with the 2025 paper was unresolved. The two papers must therefore be treated as a related source family, not independent replication, until acquisition/run provenance is recovered.

## Identifiable measured system

The 2026 experiment studies one laminar vortex ring impinging on a perforated porous plate in a 600 mm cubic Plexiglas tank with 20 mm wall thickness. A servo motor drives an eccentric wheel with eccentricity e=5.5 mm at f=0.5 Hz for a one-second forward stroke. The connecting rod is 300 mm long. The piston diameter is Dp=29 mm; the sharp-edged jet exit diameter is D0=15 mm. The plate is 150 mm square, 2 mm thick, placed 49 mm downstream of the jet exit. Porosity is fixed at phi=0.75. Four hole diameters are tested: 1, 1.5, 2 and 3 mm, giving d_h*=d_h/D0=0.067, 0.10, 0.133 and 0.20. A free-ring case and a solid-wall comparison are also described.

The paper reports mean exit speed U0=41.12 mm/s and jet Reynolds number Re=617.

### Numerical consistency check

The source gives U0=4 e f (Dp/D0)^2. Substituting the published apparatus values in SI units gives:

U0 = 4(0.0055 m)(0.5 s^-1)(0.029/0.015)^2
   = 0.0411156 m/s
   = 41.1156 mm/s.

This agrees with the reported 41.12 mm/s to rounding. Using the reported Re=U0 D0/nu=617 implies nu=9.9957e-7 m^2/s from the rounded values. That is an inferred value from the paper's reported Reynolds number, not an independent viscosity measurement. The inspected article text did not identify a water-temperature measurement or a separate viscosity calibration, so no CODATA or external water-property value was substituted.

This is an arithmetic consistency check on published apparatus values, not a new physical prediction, fit, or independent measurement.

## Measurement chain and uncertainty

- Time-resolved planar PIV is acquired in the axisymmetric x-r plane using an 8 W continuous laser and a 1 mm laser sheet.
- The tracer particles are hollow glass beads, mean diameter 10 micrometres, density 1.05 g/cm^3.
- A Photron Fastcam SA2 records 2048 x 960 pixel images at 0.068 mm/pixel over approximately 139 x 65 mm, sampled at 180 Hz.
- Velocity vectors use a multipass iterative Lucas–Kanade algorithm; the final interrogation window is 32 x 32 pixels with 75% overlap, corresponding to a 2 mm physical window and 0.5 mm vector spacing.
- The stated instantaneous velocity uncertainty is below 2% of maximum jet velocity. The azimuthal-vorticity uncertainty is reported as 0.66 in units normalized by U0/D0.
- Time-resolved planar LIF uses Rhodamine 6G at 100 Hz in selected downstream y-z cross-sections x/D0=0.67, 1.33 and 3.33. These are selected planes, not a volumetric velocity measurement.
- Appendix A analyzes twelve datasets across the investigated cases, with two independent tests per case. During free ring development, circulation repeatability uncertainty is at most 7% of Gamma0 and upper/lower half-plane difference is below 5% of Gamma0; trajectory uncertainties are below 2% and 3% of D0, respectively.
- The paper reports circulation uncertainty no more than 4% of Gamma0 and peak-vorticity uncertainty below 0.5 in units normalized by U0/D0 for the interaction analysis.
- The minimum-pressure uncertainty is reported below 0.02 when normalized by rho U0^2. The drag uncertainty includes reconstructed-field uncertainty, upper/lower half-plane differences, and a method-deviation term; the first two are each reported no more than 0.02 when normalized by rho Gamma0^2.

The paper page lists supplementary movies but no explicit raw-data availability statement was located in the inspected full-text page. No raw PIV image pairs, processed vector fields, per-run data table, calibration package, covariance matrix, or checksummed dataset was acquired. Supplementary movies are not substitutes for those records.

## Derived versus directly measured quantities

The pressure field is reconstructed from PIV velocity data with a physics-informed neural network; it is not a direct pressure measurement. The PINN uses 700 velocity snapshots over upstream and downstream regions, excludes a 2 mm zone adjacent to the wall, and uses data loss plus Navier–Stokes residual without explicit boundary-condition constraints because reliable near-wall conditions could not be specified. The pressure reference is shifted by subtracting the spatial mean at each time. This makes the pressure and drag products model-dependent derived observables.

The solid-wall drag is not calculated because downstream pressure is unavailable. The reported porous-wall drag is therefore not a complete direct force measurement over all comparison configurations. The proposed a priori impulse-loss method is compared with the same study's experimental results; no independent held-out acquisition or blind prediction is identified in the article.

The main source-reported finding is that drag is unsteady. During strong interaction, pressure and momentum-convection terms both matter; for d_h*=0.20 the pressure term can contribute negatively and locally reduce drag. During weak interaction, drag appears less sensitive to hole diameter. For finite-thickness plates, the authors report friction drag greater than form drag. These are results within this apparatus and parameter range, not universal porous-wall or vortex laws.

## Geometric and H(s)H boundary

The measured object is an ordinary-fluid vortex ring and its surrounding liquid flow in laboratory three-space. Quantitative PIV is planar in an axisymmetric section; LIF adds selected cross-sectional visualizations. The article does not provide a full volumetric velocity field or a 4D Euclidean spatial reconstruction.

This is therefore a candidate for testing conventional responsive-medium and finite-boundary descriptions. It is not a measurement of an H(s)H Kerr-associated worldtube. No projection from the fluid-vortex core to an H(s)H worldtube or timesheet is supplied. No WWRD climbing-rope equivalence is asserted; rope mechanics remains a first-blush geometric heuristic.

## Formalization, CODATA and disposition

The actuator-speed relation was checked numerically from the article's stated inputs. No new Lean theorem or Lean build was claimed: this was a source-provenance and arithmetic consistency check, not a new mathematical conjecture. The runtime has no local Lean, Lake or Elan executable, and no existing relevant formalization/PR branch was identified. No new branch was created. Any future formalization must encode only the conditional actuator kinematics and explicitly stated assumptions, not physical truth.

No CODATA numerical comparison was performed. No raw-data reanalysis, fit, independent prediction, H(s)H forward map, reverse reconstruction, P2 admission, paper-gate advancement, or BEDROCK promotion occurred. The Lane 24 P0/Code Grurple interlock remains active; this source update does not clear it or start a new cycle.

**Status:** FULL-TEXT SOURCE READ / APPARATUS ARITHMETIC CONSISTENT TO ROUNDING / RELATED 2025–2026 SOURCE FAMILY / RAW DATA AND COVARIANCE NOT ACQUIRED / CANDIDATE ONLY / NO H(s)H VALIDATION.