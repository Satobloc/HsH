# Correction / qualification to Enheduanna h1708:s2 report — GW170817 data provenance and Love-number interpretation

**Supersedes only the affected source/provenance and interpretation statements in Issue #3449.** The original issue and immutable artifact remain unchanged. This is a distinct correction artifact, not a duplicate submission.

## 1. GWOSC event-page correction

The current GWOSC detail page identifies the event as GW170817-v3, release GWTC-1-confident, UTC 2017-08-17 12:41:04, and gives DOI **10.7935/82H3-HH23**. It lists 4096-second H1, L1 and V1 strain products at both 4096 Hz and 16384 Hz. The prior report's statement that the release supplies 2048-second strain products was incorrect and is withdrawn.

The same GWOSC page states that the L1 data near GW170817 contain a loud glitch included in the GWTC-1 data; special frames with the glitch removed are also available. The prior report's statement that the Livingston glitch was removed in the relevant noise-subtracted stream was not supported by the page inspected and is withdrawn. The prior claims about a 150-second H1 window, Virgo being below noise, and frequency-dependent calibration files were not verified from the cited event page in this run; they are withdrawn from the source-backed evidence pending direct inspection of the relevant documentation/data products.

Source: https://gwosc.org/eventapi/html/GWTC-1-confident/GW170817/v3/

## 2. LIGO posterior-file README clarification

The LIGO P1800115-v12 README states that source-frame masses are calculated by dividing redshifted masses by (1+z), with fixed z=0.0099 from the MUSE/VLT geocentric redshift measurement for NGC 4993. It explicitly identifies EoS-insensitive_posterior_samples.dat as posterior samples for source masses, tidal deformabilities and derived radii using the EOS-insensitive-relations method. Separate posterior files represent parametrized-EOS analyses with and without a maximum-mass requirement.

Source: https://dcc.ligo.org/public/0152/P1800115/012/README.md

This reinforces that the six transformed values in Issue #3449 are posterior-derived coordinates, not independent measurements. No full posterior weighting or covariance analysis was performed.

## 3. Prior/model dependence of tidal inference

The GW170817 discovery analysis states that tidal phase effects become significant above approximately 600 Hz, that tidal deformabilities correlate with masses and spins, and that inference depends on waveform accuracy. It gives an approximate k2 range of 0.05–0.15 for realistic neutron stars.

A separate critical analysis by Kastaun & Ohme (2019), Finite tidal effects in GW170817: Observational evidence or model assumptions?, argues that lower credible bounds in several analyses were mainly driven by prior assumptions combined with mass information, rather than direct observation of tidal effects in the signal. This is a qualification of particular lower-bound claims, not a blanket rejection of all tidal information.

Source: https://journals.aps.org/prd/abstract/10.1103/PhysRevD.100.103023

The first-three-row transform in Issue #3449 yields one sample-level k2≈0.04038, below the discovery paper's approximate 0.05–0.15 range. This is one posterior draw, not a posterior summary or physical contradiction. It is a useful warning to verify the exact solar-mass convention used by the waveform pipeline, the row's posterior weight/position, and the applicability of the approximate k2 range before summarizing the full sample set.

## 4. What remains valid

- The six arithmetic transforms reported in Issue #3449 are reproduced under the explicitly stated IAU 2015 nominal solar-GM conversion convention.
- The calculation is only a transform of three published EOS-insensitive posterior rows.
- No raw strain, PSD, calibration product or waveform inference was independently reanalyzed.
- No H(s)H worldtube-to-tidal-response kernel, prediction, fit, independent measurement or theory promotion was produced.
- Lean was not run.

**Correction status:** source-page discrepancy identified; original artifact retained; this amendment is the controlling clarification for GWOSC duration, DOI, L1 glitch handling, unverified data-quality assertions, and the prior/model-dependence qualification.
