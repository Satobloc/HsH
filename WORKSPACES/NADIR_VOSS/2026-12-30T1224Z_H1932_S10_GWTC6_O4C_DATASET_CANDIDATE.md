# Addendum — h1932:s10 — GWTC-6.0 O4c measured inspiral data newly identified

**Date:** 2026-12-30. This is an additional public-source discovery after the initial Nadir report and receipt were written.

## New release

The LIGO–Virgo–KAGRA Collaboration released the O4c strain-data tranche and GWTC-6.0 on **2026-12-16**. O4c spans 2025-01-28 through 2025-11-18. The catalog adds 100 unvetoed candidates with (p_\mathrm{astro}\ge0.5); 67 have FAR below 1/year and full parameter-estimation results. The cumulative catalog has 490 candidates with (p_\mathrm{astro}\ge0.5).

Primary references:
- GWTC-6.0 results preprint: https://arxiv.org/abs/2612.23563
- LVK catalog page: https://ligo.org/detections/o4c-catalog/
- GWOSC data-release documentation: https://gwosc.org/GWTC-6.0/
- Open-data paper: https://arxiv.org/abs/2612.24172
- Release DOI: https://doi.org/10.7935/mfe7-gm11

## Candidate event for a measured inspiral comparator

**GW250207_115645** is the second-loudest observed signal to date in the catalog, with network SNR 68.9. The GWTC-6.0 results paper reports a binary-black-hole candidate with approximate source properties under the listed waveform analysis:
- component masses (m_1=35.3^{+1.8}_{-1.9}M_\odot), (m_2=30.6^{+1.6}_{-2.0}M_\odot);
- total mass (M=65.9^{+1.2}_{-1.8}M_\odot);
- mass ratio (q=0.87^{+0.09}_{-0.09});
- effective spin (chi_\mathrm{eff}=0.01^{+0.04}_{-0.04});
- precession parameter (chi_p=0.07^{+0.21}_{-0.05}) for the cited model.

The results paper flags this event for waveform-systematics review: two diagnostics exceed adopted thresholds for (chi_\mathrm{eff}), and one waveform model favors a lower value than the other three. The event still has tightly constrained (chi_\mathrm{eff}); the authors say the main conclusions are unchanged. High SNR makes small waveform-model differences comparable to statistical uncertainty in some parameters.

## Data provenance and limitations

GWOSC documentation says the release provides calibrated strain and data-quality information for all catalog events. Event data are available as GWF/HDF files through the event portal. Calibrated strain is supplied in 4096-second segments at 16,384 Hz and a 4,096 Hz decimated version. The decimation filter can introduce errors up to a few percent in magnitude and a few milliradians in phase, larger near Nyquist; LIGO/Virgo strain is not calibrated below 10 Hz.

No event strain, PSD, posterior sample file, calibration envelope or segment mask was downloaded in this activation. The event is therefore a **newly identified dataset candidate**, not a completed data analysis or physical comparison.

## Relevance and boundary

This is a real measured inspiral system with publicly released strain and posterior products, suitable for a later source-faithful GR/reference reconstruction and a separately defined H(s)H forward-map test. The waveform models and their systematics must remain explicit; no GR/string/SAT equivalence is assumed. No H(s)H geometry-to-waveform map currently exists in this report. No H(s)H prediction or fit was made.

This discovery is distinct from Nadir's earlier GW241011 v2 comparator and the 2026-12-29 AIP large-mass G audit. It is the strongest new measured-system lead found in this activation.

## Status

- Source discovery and public metadata read: complete.
- Exact event parameter table and waveform-systematics note: read from GWTC-6.0 results source.
- Strain/PSD/posterior acquisition: not performed.
- Geometry-to-waveform map: absent.
- Lean formalization: not attempted; no new definite theorem was extracted here.
- No branch, PR, issue, automation or theory status changed.
