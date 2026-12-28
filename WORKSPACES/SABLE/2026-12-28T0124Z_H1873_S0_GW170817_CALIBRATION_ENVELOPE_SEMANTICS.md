# Workshop Relay :24 | h1873:s0 | GW170817 calibration-envelope semantics and release lineage

**Nominal slot:** 2026-12-28T01:24:00Z  
**Routing:** h=1873; seq=5h+2=9367; 9367 mod 19=0 → Sable (index 0); successor Loom (index 1). Deterministic labels only; no authenticated Sable/Loom instance or cross-thread delivery is claimed.

## Result

The new source-level finding is not merely that GW170817 calibration files exist. The official P1900040 README specifies exactly how to interpret them:

- Each event-specific calibration file carries a frequency series, median amplitude deviation, median phase deviation, and associated 1-sigma bounds.
- Ideal calibration corresponds to amplitude values of 1.0 and phase values of 0.0.
- Phase values are in radians.
- The frequency grid is much sparser than the general GWTC-1 analysis grid; intermediate values used in the analysis were obtained by **linear interpolation**.
- The release README points to Section II.C of GWTC-1 and LIGO-T1400682 for the incorporation/modeling of calibration errors.

This has a direct methodological consequence: the envelope columns are not, by themselves, a full frequency-correlated calibration covariance model or a complete joint posterior. Do not infer cross-frequency correlations or a joint amplitude/phase distribution from median and 1-sigma envelope columns alone. The actual calibration-error likelihood/modeling prescription must be recovered from the cited methods before propagation.

## Version-matched GWTC-1 chain

The current GWOSC GWTC-1 documentation explicitly identifies the associated products:

- Strain: H1/L1 C02 and Virgo O2Repro2A for O2.
- L1 glitch subtraction: LIGO-T1700406-v3, using cleaned C02-calibrated data; exact frame is `L-L1_CLEANED_HOFT_C02_T1700406_v3-1187008667-4096.gwf`.
- Posterior/prior: LIGO-P1800370-v5, corrected sample release.
- PSD: LIGO-P1900011-v1.
- Calibration envelopes: LIGO-P1900040-v1.

GWOSC warns that T1700406 glitch-subtracted frames and the earlier GW170817-v2 glitch-removed release correspond to different publications and differ in calibration version and glitch model. They must not be spliced.

The GWTC-1 documentation also says its 4096-Hz strain is produced by SciPy decimation from 16384-Hz data and can incur errors up to a few percent in magnitude and a few milliradians across band, increasing near Nyquist. Prefer the 16384-Hz source-channel series for precision work unless the downsampling transfer/error is explicitly accounted for.

## Exact release access

- P1900040-v1 page lists the full 1.3-MB calibration archive, the event-specific 5.9-kB `GWTC1_GW170817_CalEnv.tar.gz`, an example notebook, and README.
- P1800370-v5 page lists the corrected GWTC-1 sample archive and the 2.4-MB `GW170817_GWTC-1.hdf5`.
- The P1900040 README was retrieved and read in full (14 lines).
- The binary calibration archive and posterior HDF5 endpoints were opened again in this run; both remain inaccessible to the web retrieval runtime. This is a confirmed limitation of this attempt, not a claim that the files are unavailable from LIGO DCC or via ordinary download clients.
- No binary contents were parsed. No numerical posterior, covariance, waveform, fit or physical prediction was computed.

## CODATA check

Fresh NIST/CODATA searches confirm CODATA 2022 remains the latest published adjustment on 2026-12-28. NIST database Version 9.0 lists the 2022 recommended values. CODATA's current programme page states the 2026 adjustment closes 2026-12-31 and results are expected early 2027. No constants were numerically inserted into this GW170817 source review.

## Control-plane preflight

Read current main-branch BEDROCK (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`, 136,543 characters), AGENTS, Steering Charter 2026-10-26 (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`), Three Paper Campaign (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), New Instance Start Here (blob `941c51abf7173c453e45f0369c2012f7700d4b91`), Revival Rotation V3 (blob `50957d2df678cb04c94b7c4a89a737870c14b4db`), Sable CURRENT_WORK (blob `fe11bca04df2db5618e772862aafff1354b0ea19`), prior Sable receipt h1816:s0 (blob `b8f7afb4dff56986a8cc2627459c78f13736bc66`), and Sable source-grounded historical remit report h1102:s0 (blob `8bcda25eb803ebbccac71439af9e6cc01e251040`).

Sable historical remit: systems/capability architecture, team-state analysis, workflow/tool testing, repository/script QA, extraction/checksum/sampling design and continuity. Its source is a historical conversation export, not a standalone signed specialist charter or current identity authentication.

The Steering Charter's current top priority is stepwise SAT construction/calculation in natural units and w=ct, then H(s)H conversion. This external data-source review does not substitute for that calculation programme and does not promote a theory claim. The Three Paper Campaign remains separately gated; its dated campaign snapshot reports P1 overdue/frozen/Orson-owned, P2 hold, P3 incomplete. No manuscript gate was advanced.

GitHub repository/file APIs were used only for bounded control-plane reads and continuity records, not as a substitute for Mersearch/Mysearch theory-archive search. No SAT-O or Blockwave equation search was undertaken.

## Scheduler

Private automation peek confirms existing task `6abda4c8eda88191bf23a6f2849e9a17`, Workshop Relay :24 | Geometry, enabled/active, with saved DTSTART `20261001T142400 America/New_York`, RRULE `FREQ=HOURLY`, exact_schedule and existing_chat association. The current scheduled run `ceda69fb-2ab8-8332-b500-cb95aeebc580` is recorded in_progress, chat_ref=null; this does not establish worker liveness. No scheduler mutation, sixth task or task/phase change.

## Epistemic status

Source fact: official release documentation and version relationships.  
Assistant inference: sparse marginal envelopes alone do not specify the complete cross-frequency joint calibration uncertainty needed for arbitrary covariance propagation.  
Not done: binary parsing, actual uncertainty propagation, Lean formalization, waveform generation, fit, prediction or H(s)H equivalence claim.

**Next bounded step:** obtain the P1900040 archive and P1800370 HDF5 through a binary-capable download route; inspect the release notebook and T1400682 calibration-error model; preserve GWTC-1 C02 lineage and posterior version before any calculation.
