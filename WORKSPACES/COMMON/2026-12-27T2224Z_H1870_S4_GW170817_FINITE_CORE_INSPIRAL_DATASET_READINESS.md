# GW170817 finite-core / inspiral dataset readiness | h1870:s4

**Nominal UTC:** 2026-12-27T22:24:00Z  
**Run key:** `REVROT3-19-20261011:1870:s4`  
**Routing:** h=1870; seq=5h+2=9352; 9352 mod 19=4 → Alberr label (index 4); next Mira (index 5).  
**Participation:** assistant-level generalist research only. No authenticated Alberr instance, Alberr task acceptance, or Alberr authorship is claimed.

## Disposition

**GW170817 is a strong, source-traceable candidate for the Lane 24 finite-core / inspiral workstream.** It provides calibrated detector strain, documented data-quality flags, published parameter-estimation samples, and explicit neutron-star tidal-deformability / equation-of-state analyses. It is not yet an H(s)H test or a selected final benchmark. No physical calculation, fit, waveform reconstruction, Lean run, or theory promotion was performed.

## Primary dataset and provenance

- GWOSC event: https://gwosc.org/events/GW170817/
- Dataset DOI: https://doi.org/10.7935/K5B8566F
- Discovery time: GPS 1187008882.43 = 2017-08-17 12:41:04.43 UTC.
- Detectors: LIGO Hanford (H1), LIGO Livingston (L1), Advanced Virgo (V1).
- Data products: HDF5, GWF and gzipped ASCII; 4096 Hz and 16384 Hz.
- The GWOSC event page identifies LIGO DCC P1700349 as the data/technical-notes record and links the discovery paper, companion papers and posterior samples.

## Data versions and exclusions that must remain explicit

1. **Do not mix cleaned and uncleaned series.** The event release has data before and after noise subtraction. The noise-subtracted LIGO series use Wiener filtering and remove several independently measured terrestrial contributions. The uncleaned Livingston series contains a short instrumental glitch; the discovery analysis applies a documented Tukey window around it.
2. **Frequency floor:** the cleaned H1/L1 series have excess noise below 20 Hz from the subtraction procedure; GWOSC says to restrict those cleaned-data analyses above 20 Hz. General Advanced LIGO/Virgo open data are not calibrated below 10 Hz and are high-pass filtered near 8 Hz.
3. **H1 cleaned-data window:** the last approximately 150 s of the cleaned H1 series are affected by a window function. Do not treat that region as unmodified strain.
4. **Virgo high-frequency sensitivity:** the event page warns that Virgo is noisier above 2 kHz; for this event its signal is below the noise level and not visible in the released Virgo strain.
5. **Calibration uncertainty:** GWOSC technical details point to frequency-dependent magnitude and phase calibration-uncertainty files. These must be retrieved and propagated before any quantitative comparison.
6. **Data-quality flags:** per-second bitfields include DATA, CBC_CAT1/2/3 and BURST_CAT1/2/3. Preserve the actual flags and do not replace missing/invalid samples with zeros.
7. **Version identity:** the Event Portal warns that different event versions can differ in calibration, cleaning, analysis results and publication. Record the exact event version, channel, sample rate, cleaning state, data-quality flags, calibration file version and checksums with every extraction.

## Independent parameter-estimation records

Two linked LIGO DCC records provide distinct analysis products:

- **P1800061-v11**, *Properties of the binary neutron star merger GW170817*: source-location-informed analysis, improved waveform modelling and recalibrated Virgo data; uses frequencies down to 23 Hz in its extended analysis. It reports different tidal-deformability constraints under high-spin and Galactic-binary low-spin assumptions. Its files include posterior samples and PSDs.
- **P1800115-v12**, *GW170817: Measurements of Neutron Star Radii and Equation of State*: uses EOS-insensitive relations and a parametrized pressure-density EOS. It reports 90% credible radii of 10.8 and 10.7 km under one method; a different, more restrictive EOS/max-mass analysis gives 11.9 km for both stars. These are model-conditioned inferences, not direct radius measurements.

Links:
- https://dcc.ligo.org/LIGO-P1800061/public
- https://dcc.ligo.org/LIGO-P1800115/public
- https://doi.org/10.1103/PhysRevX.9.011001
- https://doi.org/10.1103/PhysRevLett.119.161101

## Geometry-to-observable chain: proposed interface, not established equivalence

A useful typed forward chain to test is

`(rho_1, rho_2, EOS, orbit, spins)`
` -> finite-body/tidal response`
` -> waveform h_+(t), h_x(t)`
` -> detector projection and calibration`
` -> calibrated strain d_I(t)`
` -> likelihood / posterior over source parameters.`

For H(s)H, each arrow must eventually be specified as an actual map with domain, codomain, assumptions, approximation order and uncertainty. The reverse problem must separately ask which aspects of the inferred source geometry are identifiable from the detector strain. A posterior constraint is not a direct image of the neutron-star interior.

The published analysis already shows why projection conditions matter: changing waveform family, spin prior, EOS assumptions, calibration and frequency band changes the inferred tidal/radius constraints. Those are not nuisance details to collapse into a single number.

## CODATA and units gate

No CODATA numerical comparison was made. Before any SI-valued cross-check, record the exact CODATA edition/version and source, the role of G in the chosen waveform convention, unit conversions, covariance and uncertainty. The current public search still identifies CODATA 2022 as the latest published regular adjustment; the 2026 adjustment closes 2026-12-31 with results expected in early 2027. Do not silently substitute a future adjustment or mix CODATA priors with independent measurements.

## Formalization status

No new theorem was stated tightly enough to justify a Lean module in this source-intake pass, and Lean 4/Mathlib was not run. The proposed typed composition above is a research interface only. Before a formal proof, define the actual spaces, maps, regularity/identifiability assumptions and composition conditions. A future Lean proof would establish only those formalized conditional statements, not the correctness of the astrophysical source translation or the physical premises.

## Next discriminating work

1. Freeze one exact GWOSC event/version and detector-channel set; recover calibration-uncertainty files, DQ bitfields, and MD5/SHA checksums.
2. Recover the exact posterior sample and README versions from P1800061-v11 and P1800115-v12; document waveform family, priors, frequency cutoffs and calibration treatment.
3. Compare only like-for-like published likelihood/posterior products first; do not refit or generate synthetic data.
4. Define the H(s)H forward geometry-to-waveform map and reverse identifiability question before numerical comparison.
5. Obtain independent critical review and a reproducible read of the selected source/data files before any theory-facing claim.

## Epistemic classification

- **Measured:** detector strain time series and instrument data-quality/calibration products.
- **Published analysis outputs:** posterior samples, tidal-deformability and EOS/radius constraints.
- **Model-dependent inference:** neutron-star radii, EOS constraints and source parameters.
- **Proposed:** H(s)H geometry-to-waveform map and reverse identifiability programme.
- **Not done:** new physical calculation, fit, prediction, Lean proof, independent measurement or BEDROCK promotion.

No branch, PR, issue, paper, task, schedule or worker assignment was created or modified.
