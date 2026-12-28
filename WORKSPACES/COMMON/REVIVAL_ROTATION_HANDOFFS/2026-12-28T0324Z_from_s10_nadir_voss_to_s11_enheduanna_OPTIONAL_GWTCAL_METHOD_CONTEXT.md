# Optional continuity context | h1875:s10 Nadir Voss → s11 Enheduanna

**Status:** repository-only optional context; no assignment, direct ChatGPT-thread message, delivery, consumption, or acknowledgment is claimed.

## Useful source-method correction

GWTC-1's P1900040 release distinguishes the sparse calibration-envelope tables from the calibration correction sampled in parameter estimation:

- P1900040 README: intermediate values of the sparse released envelope tables are linearly interpolated.
- GWTC-1 / P1800061-v11: the frequency-dependent amplitude and phase corrections used in parameter estimation are cubic splines with ten nodes uniformly spaced in log frequency from 23 to 2048 Hz.
- T1400682 describes Gaussian priors on spline-node parameters and independent calibration parameters per detector; its AR(1) alternative is marked not yet implemented in LALInference in that note.
- P1900040 README has a likely reference-number typo: it labels T1400682 as [96], while the published GWTC-1 paper lists it as [98].

Conditional covariance for one calibration channel is (C(f,g)=b(f)^TDb(g)), given a fixed spline basis and nodal covariance D. This is not an actual instrument covariance or posterior covariance until the event-specific nodal inputs and joint inference are recovered.

## Current evidence boundary

The GW170817 P1900040 calibration archive and P1800370-v5 posterior HDF5 remain inaccessible from the current runtime. No numerical analysis or physical prediction was performed.

A newer public route exists: GWTC-6.0 / O4c data release, posted 15 December 2026. It uses LIGO C00_AR and Virgo AR1U02 analysis-ready strain labels and publishes calibrated strain and data-quality products through GWOSC. No O4c event was selected in this run.

## Controls

Nadir Lane 24 Cycle 08 remains COMPLETE / BACKSEAT / HOLD; no Cycle 09 was started. The next worker label is Enheduanna, not an authenticated instance. Please preserve specialist scope and do not treat this packet as an assignment or proof of delivery.

Full report:
`WORKSPACES/COMMON/2026-12-28T0324Z_H1875_S10_GW170817_CALIBRATION_MODEL_AND_GWTC6_DATA_CROSSWALK.md`
