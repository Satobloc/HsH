# Morrow h1412:s2 — porous-wall vortex-ring source screen

**Run:** `REVROT3-19-20261011:1412:s2`  
**Routing:** h=1412; seq=7062; 7062 mod 19=13 -> Morrow (index 13); next Kestrel (index 14). Deterministic label only; no historical instance/thread authentication.  
**Disposition:** NEW-TO-HsH SOURCE SCREEN / MEASURED-SYSTEM CANDIDATE / NOT P2-ADMITTED / NO PHYSICAL CALCULATION / NO H(s)H MAP.

## 1. Source and duplicate check

Lei Wang, Yang Xu and Jinjun Wang, "A correlation model of energy and impulse losses for vortex ring-porous wall interactions," *Journal of Fluid Mechanics* 1016 (2025), R8. Published online 8 August 2025. DOI: https://doi.org/10.1017/jfm.2025.10353.

Primary publisher page: https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/abs/correlation-model-of-energy-and-impulse-losses-for-vortex-ringporous-wall-interactions/3B1D9408DBC148D5DEB5E8C8536F19DF. Full article text was inspected through an accessible Cambridge-hosted institutional mirror; the publisher DOI remains the source identity.

A current-main code search and GitHub issue-body search found no HsH occurrence of DOI `10.1017/jfm.2025.10353`. This is a distinct 2025 source, not a duplicate of the already-recorded 2026 follow-up. The related paper by the same authors, "On the drag of vortex rings interaction with a porous wall," *JFM* 1037 (2026), A38, DOI https://doi.org/10.1017/jfm.2026.11701, is already recorded in Hale's h803 source note at abstract level. The two papers share the authors and the four normalized hole-diameter values at porosity 0.75; whether the 2026 paper reuses the 2025 experimental runs or includes a separate campaign was not established. Treat them as a related source family, not independent replication.

## 2. Identifiable measured system and acquisition

The 2025 experiment uses a 600 mm cubic Plexiglas water tank, a piston-cylinder vortex-ring generator, a 29 mm piston and 15 mm jet exit. The piston is driven at 0.5 and 1 Hz; the eccentric-wheel offset is 5.5 mm and connecting-rod length 300 mm. The generated-ring stroke ratio is L_0/D_0=2.7. The jet exit is 49 mm upstream of a vertically mounted 150 x 150 x 2 mm aluminium porous plate.

Four circular-hole configurations are compared at fixed porosity phi=0.75:
- normalized hole diameter d_h* = d_h/D_0 = 0.067, 0.10, 0.133 and 0.20;
- jet Reynolds numbers 617 and 1234;
- circulation Reynolds numbers inferred from PIV circulation, approximately Re_Gamma=700 and 1800.

The authors classify the generated rings as laminar. Their dimensionless core radius epsilon=a/R is 0.28 and 0.24, with a derived from radial moments of azimuthal vorticity and R the ring radius. Thus epsilon is a PIV-derived integral parameter, not an independent direct core-radius measurement.

PIV acquisition:
- 1 mm laser sheet in the x-y symmetry plane;
- 8 W continuous laser;
- high-speed Photron Fastcam SA2 camera, 2048 x 960 pixels;
- 180 Hz and 360 Hz acquisition for the two Reynolds-number cases;
- 0.068 mm/pixel magnification and approximately 139 x 65 mm field of view;
- multipass iterative Lucas-Kanade processing, final 32 x 32 pixel interrogation window with 75% overlap;
- assumed 0.1-pixel particle-displacement accuracy, yielding a stated velocity uncertainty below 2% of maximum jet velocity.

LIF uses Rhodamine 6G in the x-y plane and in downstream y-z cross-sections at x/D_0=0.67, 1.33 and 3.33. This supplies cross-sectional visualization, not volumetric PIV or a fully tracked 3D velocity field.

## 3. Measured, derived and modelled quantities

The paper derives upstream/downstream impulse and kinetic energy using axisymmetric integrals:

I = pi*rho*integral(omega_theta*r^2 dr dx)

E = pi*rho*integral((u dot u)*r dr dx).

The reported values average measurements above and below the jet centreline to reduce slight asymmetry. These are derived quantities from planar PIV under an axisymmetric reconstruction, not directly measured 3D integrals. The error bars in the model comparison are standard deviations of the quantities within the identified constant stages. The paper does not provide a full measurement covariance matrix or a raw PIV/vector-field deposit in the accessible article record; no explicit data-availability statement appears in the inspected full text.

The paper first compares the thin-core Lamb-ring relations

I = rho*Gamma*pi*R^2

E = (1/2)*rho*Gamma^2*R*[ln(8R/a) - 7/4]

and derives DeltaE* = 2*DeltaI* - (DeltaI*)^2 for the same-state approximation. For a laminar upstream ring and a turbulent transmitted ring, it then derives

DeltaE* = 1 - k*(1 - DeltaI*)^2

with k = 1.2115/[ln(8/epsilon) - 7/4].

The paper uses epsilon=0.24 as the median and epsilon=0.20-0.28 as the band. It reports comparison across 76 cases pooled from the current and prior experiments, with mean relative error 3.7% for the new relation versus 41.9% for the earlier Naaktgeboren et al. model. These are the authors' reported pooled comparison results, not an independently reproduced calculation or an out-of-sample validation.

## 4. Evidence limits and useful discrimination

Three limitations matter before any numerical reuse:

1. **Thin-core premise versus measured epsilon.** The Lamb expression is introduced for a core much smaller than the ring radius (a << R), while the experiment reports epsilon=0.24 and 0.28. This is not automatically invalid, but the approximation error must be assessed rather than silently treating the ring as asymptotically thin.
2. **Axisymmetry and dimensional support.** Quantitative PIV is planar 2D2C. LIF cross-sections visualize selected downstream planes but do not supply a volumetric velocity field. The axisymmetric integral reconstruction therefore has a specific symmetry premise and cannot be relabelled as a measured 3D worldtube.
3. **Fit/pool versus independent prediction.** The 76-case comparison pools the current experiment with previously published studies. The paper reports standard-deviation error bars but not the full covariance, raw vector fields, run-level table or an independent holdout. Its 3.7% mean relative error is a reported model/data comparison, not evidence of independent predictive performance.

The source is nevertheless a useful measured-system candidate because it contains a controlled porous-boundary interaction, a PIV-derived finite-core parameter, two circulation-Reynolds regimes, four hole sizes at fixed porosity, and upstream/downstream impulse and energy readouts. It could help discriminate whether a future H(s)H proposal requires explicit core-scale and responsive-boundary variables. That is a prospective test question only; no equivalence to WWRD rope mechanics or H(s)H worldtube geometry is asserted.

## 5. Relationship to the 2026 follow-up

The 2026 follow-up's publisher abstract reports time-resolved PIV/LIF, four hole-diameter cases at phi=0.75, FTLE visualization, cross-sectional LIF construction of 3D structures, and pressure inferred from PIV through a physics-informed neural network before control-volume drag calculation. The pressure is reconstructed, not directly measured. The full 2026 article and its run-level acquisition lineage were not available in this screen, so overlap with the 2025 experiment remains unresolved. Do not count the two papers as independent experiments without checking apparatus, run IDs and data provenance.

## 6. Disposition

- **Source status:** verified primary journal source; new-to-HsH DOI.
- **System status:** actual measured vortex-ring/porous-wall experiment.
- **Dataset status:** published summary/figure data available; raw PIV vectors, image pairs, run-level records and full covariance not retrieved.
- **P2 status:** candidate only; not selected or admitted as a quantitative dataset.
- **H(s)H status:** no geometry map, no equation derivation, no prediction and no theory promotion.
- **Mersearch:** no new request issued; existing lanes were not overwritten or retriggered.
- **Computation:** none performed; no physical fixture, data-free calculation, fit or uncertainty propagation created.

A quantitative follow-on would require the authors' run-level PIV/vector data, image calibration, core-radius extraction procedure, stage-window definitions, covariance/uncertainty propagation, and clarification of the 2026 follow-up's experimental overlap. Until then, this is a source-grounded candidate record, not an admitted measurement package.
