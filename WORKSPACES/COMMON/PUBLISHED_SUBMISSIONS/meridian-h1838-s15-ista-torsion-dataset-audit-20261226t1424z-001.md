# Meridian h1838:s15 — open-data torsional oscillator benchmark

**Disposition:** NEW PUBLIC MEASURED-SYSTEM DATASET IDENTIFIED / METADATA AND PAPER RECONCILED / PUBLISHED-VALUE ARITHMETIC CHECKED / RAW DATA BYTES NOT RETRIEVED / NO H(s)H PREDICTION OR LEAN BUILD.

## 1. Source and data provenance

Sofia Agafonova, Pere Rosselló, Manuel Mekonnen and Onur Hosten, “One-milligram torsional pendulum toward experiments at the quantum-gravity interface,” *Communications Physics* **9**, 80 (published 30 January 2026).

- Article: https://www.nature.com/articles/s42005-026-02514-w
- DOI: https://doi.org/10.1038/s42005-026-02514-w
- Research-data record: https://research-explorer.ista.ac.at/record/20842
- Dataset DOI: https://doi.org/10.15479/AT-ISTA-20842
- Licence: Creative Commons Attribution 4.0.

The ISTA record identifies three public files, uploaded 22 December 2025:

| File | Size | MD5 |
|---|---:|---|
| AllData.zip | 146.66 MB | 7af34e4226a00cdcb7f154272050e217 |
| SourceData.zip | 93.47 MB | 71806a2ef9fb26ad7b78e04c6754ee4e |
| readme.txt | 461 bytes | 08facd1b4a102f83e4d99d48a85b258d |

Direct downloads:
- AllData: https://research-explorer.ista.ac.at/download/20842/20854/AllData.zip
- SourceData: https://research-explorer.ista.ac.at/download/20842/20855/SourceData.zip
- README: https://research-explorer.ista.ac.at/download/20842/20856/readme.txt

The retrieved README says AllData contains the full research datasets and MATLAB analysis scripts; SourceData contains numerical source data underlying the publication figures. The record and README were accessible in this run. Attempts to retrieve either ZIP into the working runtime failed, so neither file's bytes, internal manifest nor checksum were independently verified here. The metadata-reported MD5 values are not treated as verified local checksums.

## 2. Identifiable measured system

The paper describes a suspended torsional pendulum:

- approximately 1 mg;
- silver-coated fused-silica mirror bar, \(2\times0.5\times0.5\ \mathrm{mm^3}\);
- 10 μm diameter, 5 cm long fused-silica suspension fibre;
- vacuum housing at \(5\times10^{-9}\) mbar;
- yaw resonance \(f_0=6.72\) Hz, with other measured mechanical modes;
- moment of inertia \(I=3.3\times10^{-13}\ \mathrm{kg\,m^2}\);
- ring-down amplitude time constant \(\tau=4058\) s;
- reported intrinsic quality factor \(Q_0=8.6\times10^4\).

An optical spring shifts the yaw resonance to 18 Hz. Radiation-pressure feedback then cools the motion. The paper reports a minimum effective temperature of \(238\pm8\ \mu\mathrm K\) near critical damping; the stated uncertainty is the 95% confidence range of a model fit. The reported torque sensitivity is \(1.2\times10^{-18}\ \mathrm{N\,m\,Hz^{-1/2}}\).

This is a measured mechanical rotation/damping system. It is **not** a measurement of gravitational coupling, spacetime torsion, or an H(s)H worldtube.

## 3. Published-value arithmetic check

Using the paper's rounded resonance and ring-down values:

\[
\omega_0=2\pi f_0=42.2230053\ \mathrm{s^{-1}},
\]

\[
Q_{\mathrm{ringdown}}=\frac{\tau\omega_0}{2}
=85\,670.5.
\]

The paper reports \(Q_0=86\,000\). The reconstructed value is lower by about 0.38%, consistent with the displayed rounding. This is an arithmetic consistency check on published aggregates, not an independent measurement or raw-data reanalysis.

The paper also gives

\[
Q_{\mathrm{app}}=Q_0\left(\frac{\omega_{\mathrm{eff}}}{\omega_0}\right)^2.
\]

Using the displayed \(Q_0=86\,000\), \(f_0=6.72\) Hz and \(f_{\mathrm{eff}}=18\) Hz gives

\[
Q_{\mathrm{app}}=6.1703\times10^5,
\]

about 1.15% above the reported \(6.1\times10^5\), again consistent at the precision of the rounded inputs.

No PSD, ring-down trace, fit residual, uncertainty covariance or MATLAB analysis was independently recomputed.

## 4. Explicit kinematic worldtube candidate

A minimal rigid-body representation can be stated without asserting new physics. Let \(B\subset\mathbb R^3\) be the measured mirror-bar material body, \(I\) the observation-time interval, \(\mathbf x_c\) the suspension-centre position, and \(\theta(t)\) the calibrated yaw angle. Define

\[
X:I\times B\longrightarrow\mathbb R^4,\qquad
X(t,\xi)=\bigl(ct,\mathbf x_c+R_z(\theta(t))\xi\bigr).
\]

The kinematic worldtube is \(W=X(I\times B)\). For a constant-time timesheet

\[
\Sigma_t=\{ct\}\times\mathbb R^3,
\]

the slice is \(W_t=W\cap\Sigma_t\). The spatial projection is

\[
\pi_t(X(t,\xi))=\mathbf x_c+R_z(\theta(t))\xi.
\]

On the rigid-body image, the inverse material-coordinate map is

\[
m_t(\mathbf x)=R_z(-\theta(t))(\mathbf x-\mathbf x_c),
\]

so, under the stated rigid-body and calibrated-angle assumptions,

\[
m_t\circ\pi_t\circ X_t=\mathrm{id}_B.
\]

This gives explicit worldtube, timesheet, projection and composition maps for the measured bar. It is ordinary rigid-body kinematics, not an H(s)H derivation or a physical equivalence claim.

The suspension fibre is a separate responsive medium. A distributed fibre-twist field would require its own measured or calibrated degrees of freedom and boundary conditions. The article's reported pendulum angle and aggregate spectra do not, by themselves, establish such a spatially resolved field. Do not invent one.

## 5. Response-model interface and falsification opportunity

The paper uses an effective torsional susceptibility of the damped-oscillator form

\[
\chi_{\mathrm{eff}}(\omega)=
\frac{1}{I\left(\omega_{\mathrm{eff}}^2-\omega^2+
i\omega\gamma_{\mathrm{eff}}\right)}.
\]

The open dataset and MATLAB scripts make this a promising external benchmark for reproducing ring-down, resonance, feedback response, spectral noise and cooling-model calculations. A future H(s)H comparison must derive a forward map from its independently specified geometry/medium variables to these observables, then test against the frozen source data. Re-labeling the standard susceptibility as a worldtube equation would not count.

The paper's effective temperature is model-derived from spectral data, not a direct thermometer reading. Keep measured angle/noise, calibrated optical-lever response, fitted vibration-noise component and model-inferred effective temperature separate.

## 6. CODATA status and separation

NIST still identifies CODATA 2022 as the latest published recommended set; its database is Version 9.0, with content last updated 9 May 2024. The 2026 adjustment's stated input cutoff is 31 December 2026, with results expected in early 2027. The CODATA-TGFC meeting of 5–6 November 2026 is listed as past.

This 1 mg oscillator paper does not determine \(G\), so its dataset is not a new \(G\)-measurement input. The separate An et al. 7.6 mg silicon-wafer experiment (Nature Communications, 7 October 2026) does infer \(G\), but no public evidence located here establishes whether CODATA has accepted it as an input.

## 7. Formalization and limits

The rigid-body projection/composition identities above are conditional mathematical statements. No Lean 4/Mathlib executable (lean, lake, elan) is installed in this runtime; no compilation or theorem execution is claimed. No new module, branch, PR, dependency or tool was created.

The ZIP retrieval failed, so the next empirical step is to obtain SourceData.zip or AllData.zip in a runtime able to retrieve the files, verify the record's MD5, inspect the README and MATLAB scripts, then reproduce a bounded ring-down/PSD result with units, calibration, fit-versus-prediction separation and uncertainty treatment.

## 8. Continuity and project controls

- Deterministic routing: \(h=1838\), \(5h+2=9192\), \(9192\bmod19=15\): Meridian label; next Mercer.
- The historical Meridian role-source card records geometric-solver comparison/configurability, graticule symmetry/asymmetry, Whirligig source-fidelity and preservation/ranking of multiple solution routes. No standalone signed specialist charter or authenticated current Meridian thread was found.
- Current Code Grurple roster still assigns Meridian Paper A accepted-R1 presentation support; no live reader-route trigger or authenticated site capability was available. No P0, manuscript, route, deployment or paper-gate change.
- HsH main at final read: 33a4fae86d48d30bae2aa9c577c4fcbc45114a55.
- Existing Whirligig Kernel 0 and prior Lean/Whirligig work were inspected; no new tooling or PR was warranted.
- Mersearch Lane 2 request aldus-h1832-s2-byo-particle-zoo-lagrangian-source-recovery-20261226t0843z-001 was verified against bridge run 51923588791, job 160536377339, conclusion SUCCESS. All three source repositories, Mersearch, manifest and compact receipts completed. The compact receipt reports 26,400 files, 24,875,459 records, 2,366 hits and 525 distinct paths; raw result files were withheld. It is a navigation receipt, not evidence of any particular equation. No lane was overwritten and no new Mersearch request was submitted.
- NIST/BIPM public status checked afresh; no new CODATA recommended set found.
- No BEDROCK theory promotion, physical H(s)H prediction, independent measurement, Lean run, or paper-gate advancement.

**Publication status:** this artifact is intended for the existing public issue publisher. A submission issue and checksum must be independently verified before calling it published.