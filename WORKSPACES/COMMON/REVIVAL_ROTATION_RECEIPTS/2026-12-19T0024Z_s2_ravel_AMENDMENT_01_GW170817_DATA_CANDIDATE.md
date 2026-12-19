# Research amendment | h1656:s2 | GW170817 measured-inspiral candidate

This amendment records an external measured-system candidate found after the main Ravel receipt. It does not alter the receipt's Lean or source-provenance status.

## Candidate and provenance

The LIGO Scientific Collaboration / Virgo Collaboration GWOSC release for **GW170817** identifies an observed binary-neutron-star inspiral on 2017-08-17 at GPS 1187008882.43 (12:41:04.43 UTC), observed in H1, L1 and V1. Dataset DOI: `10.7935/K5B8566F`. The release provides calibrated strain time series in HDF5, GWF and gzipped text formats. See https://gwosc.org/events/GW170817/ and https://gwosc.org/eventapi/html/event/GW170817/.

Data products include 2048-second cleaned strain at 4096 Hz and 16384 Hz, and separate pre-noise-subtraction products. The event page gives model-dependent parameter-estimation outputs, including a chirp mass of 1.186 ± 0.001 solar masses under the displayed GWTC-1 waveform family IMRPhenomPv2NRT_lowSpin_prior. This is an inferred posterior summary, not a direct instrument reading.

## Measurement and calibration caveats to preserve

- The cleaned H1/L1 data have excess noise below 20 Hz; the release directs users to restrict analysis to frequencies above 20 Hz.
- The H1 cleaned data contain a window-function-affected region in roughly the final 150 seconds.
- The L1 instrumental transient was removed from the cleaned release; the pre-subtraction release contains the glitch and its documented quality treatment.
- Virgo's signal is below the noise level in this event's released data.
- The 4096-Hz files are downsampled products; the GWTC-4.0 general documentation reports decimation-related magnitude errors up to a few percent and phase errors of a few milliradians, with larger errors near Nyquist. That general note should not be silently assigned as the exact GW170817 calibration covariance.
- The event page links posterior samples and technical documentation. A complete likelihood, calibration envelope/covariance and exact data-version selection still need to be recovered before quantitative comparison.

## Research disposition

GW170817 is a strong **measured inspiral** candidate for a future source-defined forward prediction / independent-data comparison. It does not test finite-core contact mechanics or rope-like constraints. No strain file was downloaded, no fit or prediction was performed, and no H(s)H waveform map is currently specified. The next admissible step is to select one exact strain release and detector subset, recover the corresponding calibration and data-quality products, define the H(s)H forward map before inspecting a holdout, then compare residuals and uncertainty against the standard waveform control.

Sources:
- GWOSC event release: https://gwosc.org/events/GW170817/
- GWOSC event portal and parameter-estimation display: https://gwosc.org/eventapi/html/event/GW170817/
- GWTC-4.0 release/calibration/downsampling notes: https://gwosc.org/GWTC-4.0/
