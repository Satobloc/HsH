# Lane 24 source-readiness addendum — Ratz et al. propeller dataset

**Scope:** provenance, rights, measured quantities, instrument chain, and uncertainty map only. No files were downloaded; no numerical analysis, fit, physical prediction, CODATA comparison, or H(s)H model test was performed.

## Primary records

- Paper: Manuel Ratz, Christophe Schram, Andrea Sciacchitano, Miguel A. Mendez, *On the aerodynamics of an accelerating and decelerating propeller in hover at low Reynolds numbers*, arXiv:2611.07862v1 (2026-11-05): https://arxiv.org/abs/2611.07862
- Dataset: Zenodo record 23083730, DOI 10.5281/zenodo.23083730, version 1.0.0 (created 2026-10-05): https://zenodo.org/records/23083730
- The Zenodo record currently displays **CC BY 4.0**. This resolves the earlier HsH source-readiness note that the license was not clear on the record page.
- The record lists 431.5 MB of files: data_piv_slipstream.h5 (108.0 MB; MD5 8a989c06eda8706fc9307e504b9b4282), data_piv_span.h5 (321.0 MB; MD5 afd64ac608bfc00462493677a9a9872b), data_thrust.h5 (1.8 MB; MD5 71152df1562c12212d6bb7948f86c63c), example_script.py (3.1 kB; MD5 b3fb50416865891f8ecebe59690a455a), experimental_setup.pdf (718.2 kB; MD5 7e6b065fa5e69bdd874646e677760b3a), and README.md (21.7 kB; MD5 09392b956886108d66d16319c494527d). Zenodo's separate 32.3 GB data-volume statistic is not the listed downloadable package size.

## Identifiable measured system and channels

The experiment was conducted in the W-tunnel at TU Delft, with the tunnel switched off during acquisition. It used a two-bladed hovering propeller, 310.5 mm overall diameter with custom blade holders, at pitch offsets 0°, 5°, and 10°. Transient open-loop step responses ran between 3000 and 5000 RPM; steady cases span 2750–5250 RPM.

Directly measured channels include:
- thrust \(T\) in newtons, using a FUTEK QMA150 biaxial load cell, in-situ calibrated with weights up to the maximum measured thrust;
- rotational speed \(n\) in RPM, from a CUAMT11 capacitive encoder (2048 pulses/revolution), sampled as pulse counts every 2 ms (effective 500 Hz);
- planar PIV image pairs, processed to velocity components \(u,v\) in m/s and derived ensemble quantities.

The thrust signal was sampled at 10 kHz with a 16-bit DAQ. The load cell has 100 N rated capacity and stated nonlinearity/hysteresis within ±0.5% of rated output. Motor/load-cell temperatures were monitored; compressed air was used to mitigate thermal drift. The paper's thrust analysis subtracts the offset and uses five batches of 100 step cycles.

The PIV is **2D-2C planar phase-locked**, not volumetric 3D: one meridian plane at \(r/R=0\), plus three spanwise planes at \(r/R=0.4,0.6,0.8\). A 15 Hz laser maximum forced acquisition every sixth revolution across repeated step responses. The camera trigger delay is 1 ms (about 30° at maximum speed); transient timing jitter reaches 0.7 ms on step-up and 1.2 ms on step-down. These are ensemble phase samples, not continuous tracking of the same vortex through time.

The paper defines \(C_T=T/(\rho\pi R^2(\Omega R)^2)\), with \(\Omega=2\pi n/60\), and reports velocity, vorticity \(\omega_z\) in s\(^{-1}\), and circulation \(\Gamma\) in m²/s. These are derived/processed observables, not additional independent instrument channels.

## Uncertainty and prediction-versus-fit boundary

The paper reports:
- relative RMS speed fluctuations of 0.6–0.7% in steady operation, peaking around 1.4% during acceleration and 1.2% during deceleration;
- 95% confidence uncertainty of 0.07–1.58% for the relative transient thrust-coefficient difference \(\Delta C_T\);
- slipstream PIV 95% uncertainties of 0.9–1.3% near the rotor-disk mid-span, 0.5–1.9% downstream at mid-span, and 7.2–17.2% in the shear layer;
- spanwise PIV uncertainty of 1.1–5.3% in the shear layer and 6.6–12.1% in the immediate blade wake;
- normalized RMS-fluctuation uncertainty of 6.2–10.5%, with a stated 1.24% local-blade-velocity noise floor.

Crucially, the transient \(\Delta C_T\) is measured relative to a **second-order polynomial fit to steady thrust coefficients**. It is therefore fit-conditioned descriptive evidence, not an independent forward prediction. The 95% interval combines random error in steady/transient averages and sensitivity to the low-pass filter cut-off.

## H(s)H admissibility boundary

This is a useful measured rotational-response system with thrust, speed, and several planar velocity-field datasets. It is not a direct measurement of a 3D finite-core boundary or a continuous 4D worldtube. The separate PIV planes do not supply a source-defined 3D projection/composition map; the phase-locked repeated-cycle method does not track a single vortex continuously. Any reconstruction joining those planes or phases would require explicit assumptions and independent validation.

**Current admission status:** source and rights identified; instrument/units/uncertainty map recovered from the paper and Zenodo record; HDF5 schemas, README contents, file hashes, and actual data arrays not independently checked in this pass. Dataset acquisition and analysis remain pending. No physical calculation or model comparison is authorized by this addendum.