# GWTC-6 methods update: calibration and likelihood boundaries for GW250207

**Source:** LIGO Scientific, Virgo and KAGRA Collaborations, *GWTC-6.0: Methods for Identifying and Characterizing Gravitational-wave Transients*, arXiv:2612.29074, submitted 15 December 2026; LIGO-P2600205-v7 (DCC page lists the initial arXiv-upload version; arXiv is the live text source).

## New source-grounded findings

1. **On-source PSD:** GWTC-6.0 parameter estimation uses a BayesWave on-source PSD. BayesWave constructs a posterior over PSD realizations; the collaboration uses the median PSD value at each frequency as the point estimate in the likelihood.
2. **Calibration is frequency-dependent and detector-specific:** independent amplitude and phase shifts are represented by spline calibration parameters and marginalized in parameter estimation. The paper gives
   \[
   \tilde d_\star=\tilde\eta_R\tilde d,\qquad
   \tilde d=\frac{\tilde h(\theta)}{\tilde\eta_R}+\tilde n.
   \]
   The correction factor and its uncertainty are not a single scalar rescaling.
3. **GW250207 is a specific exception:** for this O4c event the collaboration relies on astrophysical calibration in Hanford. The companion PRL states that Hanford had no reliable in-situ response measurement at the event time; its wide calibration prior is informed by the signal itself, while Livingston and Virgo use in-situ-informed priors. The astrophysical calibration inference assumes a GR waveform.
4. **O4 likelihood-normalization history:** the methods paper documents a Tukey-window normalization error discovered during O4a production. It affected earlier O1–O3 inferences and O4a preliminary analyses, but the paper explicitly states it does not affect parameter estimation for new O4c candidates. GW250207 is therefore not subject to that identified PE normalization error.

## Consequence for an H(s)H comparison

A future alternative source waveform cannot simply be compared against a fixed Hanford astrophysical-calibration posterior as if that posterior were model-independent: the calibration was inferred using a GR waveform assumption. A defensible competing-model analysis would need to keep the detector calibration nuisance functions and source waveform jointly identifiable in a coherent H1/L1/V1 likelihood, while retaining the released PSD and detector-specific prior provenance. Frequency-independent amplitude and phase scales have known degeneracies with source distance and reference phase; frequency-dependent morphology is more informative.

This is a **methodological comparison requirement**, not an H(s)H prediction, fit, or test. No strain/posterior binary was downloaded or parsed; no physical calculation, likelihood reconstruction, Lean execution, or independent measurement was performed. No theory status is changed.

## Sources

- arXiv: https://arxiv.org/abs/2612.29074
- LIGO DCC: https://dcc.ligo.org/LIGO-P2600205/public
- GW250207 astrophysical calibration, PRL 137, 071401 (published 13 August 2026): https://journals.aps.org/prl/abstract/10.1103/gzrj-mwv3
- GWTC-6.0 data release documentation: https://gwosc.org/GWTC-6.0/
