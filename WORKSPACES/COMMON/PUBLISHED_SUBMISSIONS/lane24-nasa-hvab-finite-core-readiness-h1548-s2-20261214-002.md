# Lane 24 source-readiness — NASA HVAB finite-core rotor-wake dataset

**Scope:** identify a measured finite-core/rotation system, its data products, measurement chain, uncertainty information, and limits. This is source-readiness only: no NASA data files were downloaded, no arrays were analyzed, and no H(s)H physical calculation or prediction was performed.

## Primary sources and release

- NASA Ames / U.S. Army DEVCOM, Manikandan Ramasamy et al., *Comprehensive Aerodynamic Analysis of PIV Measurements in the NFAC 80- by 120-ft Test Section Towards Understanding HVAB Hovering Rotor Characteristics*, VFS Forum 80, 2024, DOI 10.4050/F-0080-2024-1351: https://doi.org/10.4050/F-0080-2024-1351
- NASA PIV data page: https://rotorcraft.arc.nasa.gov/HVAB/pivData.html
- NASA PIV README, initial release dated 2024-09-18: https://rotorcraft.arc.nasa.gov/HVAB/HVABReleasedData_v2/PIV_Data/HVAB_PIV_ReadMe.pdf
- The paper declares itself a U.S. Government work, not subject to U.S. copyright, and Distribution Statement A / approved for public release. The NASA page exposes the files publicly; no separate dataset-specific licence statement was identified in the README.

## Measured system and released data

The HVAB campaign used a model-scale, four-bladed, 11.08-ft-diameter hovering rotor in the NFAC 80-by-120-ft test section. The PIV subset covers tip Mach number 0.65 and collective pitches 8°, 10°, 12°, and 14°. The PIV measurement plane is at 90° azimuth.

The measurement is **phase-locked stereoscopic 3-component PIV in one plane**, not volumetric 3D PIV. Two 16-megapixel cameras and two pulsed lasers were synchronized to rotor rotation. The README reports 200 image-pair realizations per test condition, acquired at about 1 Hz (roughly one image pair per 20 rotor rotations).

Public files:
- VectorFielddata.zip (733 MB): mean and standard-deviation vector fields.
- CoreSize_SwirlVelocity.xlsx: extracted tip-vortex core radius, peak swirl velocity, standard deviations, and total circulation.
- TipVortexTrajectory.xlsx: wake-age-dependent vortex location and its standard deviations.
- HVAB_PIV_ReadMe.pdf: test matrix, calibration, processing, variables, and file conventions.

Reported variables include core radius rc (mm), peak swirl velocity Vqmax (m/s), their sample standard deviations, total circulation G (m²/s), wake age z (degrees), normalized radial/axial vortex locations, and vector-field components vrad, vaxial, and w (m/s).

## Calibration, filtering, and uncertainty

The README reports self-calibration uncertainty of about 0.1 pixel when converting raw world coordinates to image-plane coordinates. Laser pulse separation varies by collective pitch (approximately 50, 45, 40, and 35 microseconds). The paper describes 200 realizations per condition and substantial seeding-quality problems. Modal Outlier Method (MOM) and Projection on Phase-average (POP) filters remove noisy vector fields; invalid vectors are not interpolated. Seed voids occur near vortex centers, so center/core properties are extracted using a least-squares vortex-model fit and additional local acceptance criteria.

For one 8° collective / 3° wake-age example, the paper reports mean core radius 13.37 mm with standard deviation 4.37 mm, and mean peak swirl 40.02 m/s with standard deviation 6.40 m/s. The corresponding descriptive ratios SD/mean are 32.7% and 16.0%. These are sample-scatter ratios, **not** confidence intervals or instrument-uncertainty estimates. The README explicitly warns that fewer than 200 realizations contribute to many reported means and standard deviations, with the accepted count varying by condition.

The paper reports different counts at different selection stages. For the 8°/3° example, MOM flags 38 of 200 realizations as noisy; POP independently ranks the 200 vector fields and treats the last 40 sorted realizations as noisy. The paper says almost all MOM-rejected realizations also fall on the low-POP side of the knee, so these are overlapping quality screens, not counts to add. Separately, for vortex-property extraction, the authors fit centers for all 200 realizations and apply a local circulation-consistency test; 180 samples pass that local test. The 180 is therefore not the global vector-field retention count. Per-condition spreadsheet counts and the relationship between each selected set still require direct file inspection.

## Independent comparison and limitations

The paper compares tip-vortex trajectories with shadowgraphy, circulation with rotor-balance measurements, and downwash with momentum-theory values. Its PIV-derived blade-loading estimate overpredicts the balance values by approximately 8.9–14.9% across the four collective-pitch cases. That comparison is important residual evidence, but the circulation and loading estimates use fitted vortex models and stated ideal-loading assumptions; they are not independent forward predictions from H(s)H.

This dataset is a stronger finite-core candidate than the Ratz low-Re propeller dataset because it releases core radius, peak swirl, circulation, and vortex trajectory products. Ratz remains more directly useful for transient thrust/speed response. The NASA HVAB data still do **not** provide a continuous 4D worldtube: wake age is a rotor/azimuthal coordinate, the PIV is a single measurement plane, and the core properties are fitted/filtered derived quantities.

**Admission status:** identifiable measured system and public data route found; units, calibration note, sample filtering, and reported scatter recovered from primary README/paper. Spreadsheet schemas, raw/vector arrays, per-case accepted counts, covariance, and full propagated core-parameter uncertainty remain uninspected. No physical calculation, CODATA comparison, or H(s)H mapping is admitted yet.

## 2026-12-14 source correction — filtering stages and core-property extraction

The apparent 38-versus-180 discrepancy is resolved by the experimental paper's distinct processing stages:

1. **MOM global vector-field screen:** for θ₀ = 8°, ψ = 3°, 38 of 200 realizations are identified as noisy. MOM is not suitable for every condition; at θ₀ = 12°, ψ = 150°, it flags 192 of 200, and the authors warn that the modal separation has failed in that case.
2. **POP global vector-field screen:** the same 8°/3° example is ranked by projection onto the phase-average. The last 40 sorted realizations are excluded from subsequent vector-field statistics. The paper reports that almost all 38 MOM-flagged realizations lie on the low-POP side of the knee. MOM and POP are alternative/compared quality screens, not additive rejection counts.
3. **Local vortex-property screen:** the authors fit a vortex center for each of the 200 realizations, then compare a local circular line-integral circulation with the curve-fit circulation. A sample is accepted when the two agree within 25%; 180 samples pass for the 8°/3° core-property extraction. The paper explicitly says the 25% threshold is not universal: it is tied to the assumed division of the intervening vortex-sheet circulation between adjacent blade vortices.

The fitted model has eight parameters, but the authors use only the fitted centers from it. Core radius and peak swirl are then extracted from measured velocity data: transform to polar coordinates about each fitted center, bin the azimuth into eight 45° sectors, and take the peak tangential velocity and its radial coordinate in each sector. Thus the reported core radius and peak swirl are model-assisted, filtered data reductions—not simply Lamb-vortex fit parameters.

These counts must not be summed or substituted for one another. The raw spreadsheets, per-condition accepted counts, and covariance/propagated uncertainty remain uninspected; no numerical reanalysis is claimed.

**Primary-method source:** Ramasamy et al., *Comprehensive Aerodynamic Analysis of PIV Measurements in the NFAC 80- by 120-ft Test Section Towards Understanding HVAB Hovering Rotor Characteristics* (VFS Forum 80, 2024), [NASA-hosted full paper](https://rotorcraft.arc.nasa.gov/Publications/files/Ramasamy_Forum2024.pdf), especially the global-filter discussion (printed pp. 6–9) and local vortex-property extraction (printed pp. 10–12). The paper states the experiment's scope, measurement geometry, calibration, sample counts, filtering and extraction procedures directly.
