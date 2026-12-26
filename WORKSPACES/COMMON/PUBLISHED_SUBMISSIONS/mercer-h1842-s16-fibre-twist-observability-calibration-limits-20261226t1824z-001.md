# Mercer h1842:s16 — measured fibre-twist observability and calibration limits

**Disposition:** NEW MEASURED CALIBRATION FAILURE-MODE / DIRECT PMF TORSION SENSOR COMPARATOR / DISTRIBUTED STRAIN METHOD NOT EQUIVALENT TO TWIST / CODATA CUTOFF FIVE DAYS AWAY / NO H(s)H PROMOTION.

## 1. Principal finding: a fitted local angle is not a measured local angle

Jiang et al., “Groove-Based Calibration of Multicore Fiber Bragg Grating Shape Sensors with Rotation-Angle Correction,” *Sensors* 26(19), 6214, published 30 September 2026, DOI 10.3390/s26196214, is directly relevant to the previous material-frame discussion.

The demonstrated sensor is a 20 cm four-core single-mode fibre containing 200 femtosecond-laser-inscribed fibre Bragg gratings (FBGs), arranged as 50 sensor planes at 4 mm spacing. A single rotation stage twists the fibre in a constant-radius groove fixture. The authors identify groove–fibre friction, finite torsional stiffness, stick–slip/intermittent motion and non-ideal boundary conditions as causes of mismatch between motor-imposed rotation and local sensor-plane rotation.

Their correction changes the effective rotation angles used to fit the four FBG wavelength responses in each plane while leaving the measured wavelength shifts unchanged. The paper is explicit: the corrected angle is an effective fitting coordinate, not an independently measured local rotation history. The experiment has no local angular feedback or synchronized dual-end rotation. It also states that axial fibre twist is not independently measured or compensated.

This is the crucial distinction for our material-frame question: a better sinusoidal fit does not, by itself, identify the actual local material frame.

### Reported performance (source-derived)

- Sensor length: 20 cm.
- Four cores; 50 planes; 4 mm plane spacing.
- 200 FBGs, each 3 mm long with 1 mm gaps.
- Plane-10 sinusoidal-fit \(R^2\): 0.9517–0.9576 before correction; 0.9998–0.9999 after correction.
- Across the 50-plane endpoint test, mean error fell from 19.03 mm to 11.28 mm; RMSE from 21.55 mm to 13.73 mm.
- The non-planar demonstrations were qualitative. Quantitative validation was planar and endpoint-based; full-centreline non-planar accuracy was not established.
- Data are available from the corresponding author upon reasonable request, not as an open dataset.

The \(R^2\) improvement measures agreement with the fitted sinusoidal model. It is not an angular-error measurement. The endpoint test also does not establish the true local twist profile.

Source: https://www.mdpi.com/1424-8220/26/19/6214

## 2. A second measured route: distributed birefringence/strain, not yet distributed twist

Wang et al., “Distributed large-range strain sensing based on birefringence variation in polarization-maintaining fiber using polarization OFDR,” *Optics Express* 34(19), 36102–36116 (14 September 2026), DOI 10.1364/OE.608345, experimentally demonstrate polarization-OFDR on approximately 18 m of PANDA polarization-maintaining fibre.

They reconstruct local birefringence from relative spectral shifts between the two orthogonal polarization axes. The reported axial-strain range is 0–12,000 με, nominal spatial resolution 5 mm, \(R^2=0.9997\), and repeated-measurement equivalent-strain standard deviations of 3.86–15.23 με.

A 5 mm nominal resolution corresponds arithmetically to ten resolution intervals over 5 cm. That does **not** establish operation on a 5 cm specimen: the demonstrated sample was approximately 18 m, and the reported measurand was axial strain, not twist. This is a promising birefringence-readout comparator, not a demonstrated twist measurement of the Agafonova suspension.

Source: https://doi.org/10.1364/OE.608345

## 3. Direct torsion sensing with a PMF section

Mondal et al., “Pendulum-actuated fiber-optic polarization-based torsion sensor for high-precision open-channel flow velocity measurement,” *Measurement Science and Technology* 37, 275202, published 2 July 2026, DOI 10.1088/1361-6501/ae78f1, demonstrate a different architecture.

A concatenated SMF–PMF–SMF assembly uses a polarization-maintaining section as the torsion-sensitive element. Controlled rotations first calibrate polarization-dependent intensity under crossed polarizers. A pendulum then applies torsion through hydrodynamic loading. The laboratory flume tests cover 0.02–0.4 m s⁻¹, with velocity estimates within 4% of simultaneous acoustic-Doppler-velocimeter measurements.

The authors state that, for their highly birefringent PMF, physical twist angle and polarization rotation angle are equal in the stated sensor model. This is not the same transfer coefficient as the approximately 1.85 Stokes-space response reported for the earlier single-mode polarization-sensitive reflectometry method. These are different fibre constructions and optical readouts; their coefficients must not be interchanged.

This is a demonstrated point torsion transducer, not a distributed reconstruction of twist along a 5 cm suspension. Its data are available on reasonable request.

Source: https://doi.org/10.1088/1361-6501/ae78f1

## 4. Very recent distributed multicore-fibre response

Ohno, Nakamura and Iida, “Experimental Investigation of Twisting Effect on Power Coupling in Randomly-Coupled Multi-Core Fiber Utilizing Optical Frequency Domain Reflectometry,” *Optics Letters* early posting, accepted 4 December 2026 and posted 7 December 2026, DOI 10.1364/OL.621564, report OFDR visualization of power coupling along randomly coupled multicore fibre under predetermined external twists and repeated winding.

They report that applied twist can suppress variation in power-coupling caused by random twist, and identify rates greater than “several π rad/m” as appropriate in their cable-fibre system. The full text is subscription-gated in the source retrieved here. This is evidence that twist can alter a distributed optical coupling response in a particular multicore construction; it is not a universal fibre law or a calibration of the pendulum suspension.

Source: https://opg.optica.org/ol/upcoming.cfm/upcoming_pdf.cfm?id=621564

## 5. Consequence for the geometric measurement map

Keep three objects separate:

1. the occupied worldtube/support of the fibre;
2. the material framing/director field;
3. the sensor's calibrated optical response.

The new calibration study shows why the map from commanded stage angle to local sensor-plane orientation cannot be assumed to be the identity. Its fitted effective angle absorbs combined response distortions and does not separate friction, torsional compliance, stick–slip, polarization effects or nonuniform strain.

A physically identifiable material-frame measurement would require an independently calibrated local marker or feedback path, with cross-sensitivity and perturbation of the apparatus characterized. The PMF torsion transducer and P-OFDR birefringence method are candidate ingredients, but no retrieved study demonstrates their combination on the 5 cm S630-HP suspension.

This is a source-grounded measurement-design conclusion. It is not an H(s)H prediction, a rope-equivalence claim, or a physical measurement of the pendulum's internal twist.

## 6. CODATA status

As of 26 December 2026, NIST still lists CODATA 2022, database Version 9.0, last data-content update 9 May 2024, as the latest published recommended set. The CODATA Task Group states that the 2026 adjustment closes on 31 December 2026 and that results are expected early 2027. The input window therefore remains open for five more days; no new recommended values are published yet.

Sources:
- https://physics.nist.gov/cuu/Constants/
- https://physics.nist.gov/cuu/Reference/versioncon.shtml
- https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

No numerical comparison with CODATA is warranted for these sensor papers; none is a fundamental-constant determination.

## 7. Formalization and limits

The director-frame connection identity discussed in the prior report remains a conditional mathematical statement. This run found no `lean`, `lake` or `elan` executable in the available runtime. No Lean 4/Mathlib compilation or theorem execution is claimed. No substitute symbolic result is presented as Lean verification.

No raw Agafonova dataset was obtained, no instrument-specific calibration was performed, no physical prediction was calculated, and no new H(s)H observable map was derived. No SAT-O or Blockwave equation was recovered or modified. No BEDROCK status was changed.

## 8. Provenance and continuity

- External source facts: the four 2026/2026-accepted sensor papers and the NIST/CODATA pages cited above.
- Assistant synthesis: the distinction among support, material framing and calibrated response, and the proposed measurement-chain implications.
- Historical Mercer remit: the 1 October 2026 direct user-role source records equations, dimensional analysis, constitutive physics and coarse-graining. No standalone signed specialist charter was found. The current Code Grurple assignment remains independent Paper A/B presentation QA; this bounded Lane 24 overlay does not alter that assignment or its P0 controls.
- Deterministic routing for nominal 2026-12-26T18:24Z: \(h=1842\), \(seq=5h+2=9212\), \(9212\bmod19=16\): Mercer label; next Ravel label. Labels do not authenticate a ChatGPT instance/thread.
- Current HsH branch: `main`, head observed `d3f57ae790e5955e24bf03001ffddf22599e2726`.
- No new branch, PR, task, task ID, schedule, phase, signet, conversation rename, or theory promotion.

**Return cursor:** `REVROT3-19-20261011:1842:s16 / MERCER_LABEL_ONLY / RAVEL_NEXT / LOCAL_ANGLE_FIT_PARAMETER_NOT_LOCAL_ANGLE_MEASUREMENT / PMF_POINT_TORSION_SENSOR_DEMONSTRATED / P_OFDR_5MM_STRAIN_NOT_TWIST / MULTICORE_OFDR_EARLY_POSTING_2026-12-07 / 5CM_S630_HP_APPLICABILITY_UNPROVEN / CODATA22_LATEST / 2026_ADJUSTMENT_CUTOFF_2026-12-31 / NO_RAW_PENDULUM_DATA / NO_LEAN_RUN / NO_PHYSICAL_PREDICTION / NO_HSH_MAP / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`.
