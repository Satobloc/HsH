# CATi dataset asset-identity audit — h1790:s3

**Date:** 2026-12-24 14:24 UTC  
**Routing label:** Ariadne (index 3); next label Alberr (index 4). Deterministic selection only; no worker-instance or cross-thread authentication is claimed.

## Finding

The 2023 University of Stuttgart CATi release contains an explicitly identifiable torque-based 125 N measurement family. The exact directory `Data/Torque_based/WF125_F120000/` has a motion-profile file and a raw TwinCAT Scope file; the `Rewind/` subdirectory contains CSV exports. This narrows the previous proposed acquisition target from a general dataset folder to specific public file identities.

Primary dataset: Reichenbach, Trautwein, Pott and Verl (2023), *Measurement data for: Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes*, DaRUS v1, DOI [10.18419/DARUS-3600](https://doi.org/10.18419/DARUS-3600). The repository lists CC BY 4.0 and 393 files. Its description says each CSV is one measurement at constant target cable force and velocity; MATLAB processing starts at `main.m`; sensor settings are in `Settings/`.

## Exact file identities

| File | Dataverse file ID | Size | MD5 | Dataset path |
|---|---:|---:|---|---|
| `WF125_F120000.nc` | 244685 | 381 B | `76c9f910f6e230c62d316a498a089a57` | `Data/Torque_based/WF125_F120000/` |
| `WF125_F120000.svdx` | 244615 | 185.0 MB | `495c6638190ead800345a95d3d71182e` | `Data/Torque_based/WF125_F120000/` |
| `Export 10.csv` | 244531 | 8.8 MB | `8cba13dfae7d1a3cdf48d3e20851dadb` | `Data/Torque_based/WF125_F120000/Rewind/` |
| `Export 12.csv` | 244598 | 8.8 MB | `b6a22a6475ae8b009ba56f37233a8403` | `Data/Torque_based/WF125_F120000/Rewind/` |

The file pages label these files Public. Their dataset license is CC BY 4.0. The two CSVs are identified files, not a complete enumeration of all repeats. The paper's overall design reports ten repetitions per condition, but the complete ten-file set for this folder has not yet been enumerated.

## Available measurement channels

The dataset metadata defines, among others:

- `dPosition_asco_enc` [m] and `dVelocity_asco_enc` [m/s]: ASCOspeed optical position/velocity.
- `dPosition_lsv_enc` [m] and `dVelocity_lsv_enc` [m/s]: LSV-2100 optical position/velocity.
- `dForce_load` [N], `dForce_test` [N], `dForce_tar` [N].
- `dTorque_test` and `dTorque_load` [0.1 N m].
- `dVelocity_test`, `dVelocity_load` [m/s].
- `dPosition_test`, `dPosition_load` [m].
- `bMovingForward`: 0 = rewind, 1 = unwind.

Temporal resolution is 0.001 s. Instrument metadata identifies Polytec LSV-2100 (serial 296729), TB Sensor ASCOspeed (serial 11110002), and Tecsis F2306. The settings folder is identified by the repository, but its contents and calibration certificates have not been read in this run.

## Acquisition and epistemic status

The Dataverse file pages and metadata were retrieved successfully. An attempt to retrieve the CSV bytes through the current download route failed because the data-access endpoint was not accessible to the available web/download tools. This is a runtime retrieval limitation, not evidence that the files are restricted: the file pages mark them Public. No CSV bytes, SVDX bytes, or NC bytes were acquired or parsed.

Therefore no raw-data checksum verification, channel alignment, force/position calculation, repeat comparison, uncertainty propagation, fit, or prediction was performed. The published file MD5 values above are metadata, not locally recomputed hashes. No effective-radius/slip decomposition has been observationally tested. The complete measurement uncertainty/covariance budget remains missing.

## Next discriminating operation

Acquire the full `WF125_F120000/Rewind/` repeat set and `Settings/` calibration material, then verify file hashes locally. Inspect the original MATLAB processing code before deriving a new pipeline. Reconstruct both optical position channels against the motor position/angle channels, retaining direction, force, speed, control mode and repeat identity. Separate calibrated sensor uncertainty from between-run variability before testing whether the published slip residual can distinguish effective winding-radius change from relative motion.

This is a source/data-readiness result only. It establishes no rope universality, no H(s)H physical equivalence, and no theory consequence.

## Current CODATA check

NIST's public constants page still identifies CODATA 2022 as the latest recommended set and states that data for the 2026 adjustment must have appeared in a publication or preprint before 2026-12-31. No 2026 accepted-input inventory or covariance matrix was identified in this check. No numerical comparison was attempted.