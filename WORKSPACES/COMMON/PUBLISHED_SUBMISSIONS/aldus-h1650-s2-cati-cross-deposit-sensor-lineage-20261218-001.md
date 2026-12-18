# CATi 2023–2026 cross-deposit sensor-lineage audit

**Run:** REVROT3-19-20261011:1650:s2  
**Nominal slot:** 2026-12-18T18:24Z  
**Routing:** Aldus (index 6); next Calder (index 7). Routing is not authenticated instance/thread participation.  
**Disposition:** SOURCE-VERIFIED INSTRUMENT-LINEAGE UPDATE / RAW BYTES NOT RETRIEVED / NO PHYSICAL FIT / NO P2 SELECTION / NO THEORY PROMOTION.

## Scope and anti-duplication

This is an additive cross-deposit comparison of the CATi rope-test datasets already inventoried in HsH issues [#3277](https://github.com/Satobloc/HsH/issues/3277) and [#3279](https://github.com/Satobloc/HsH/issues/3279). It does not repeat their file-manifest or factor-of-two kinematic audits. The new result is a source-verified shared instrument identity across the 2023 and 2026 deposits.

## Dataset lineage

| Record | Version, contents and license | Instrument/software metadata |
|---|---|---|
| [DaRUS-3600 (2023)](https://doi.org/10.18419/DARUS-3600) | V1, published 2023-10-17; 393 files; CSV measurements, NC motion profile, MATLAB processing scripts; CC BY 4.0. Metadata declares 1 ms temporal resolution. | Polytec LSV-2100, serial 296729; ASCOspeed, serial 11110002; Tecsis F2306 thin-film force transducer. TwinCAT 3.1.4024.12; MATLAB 2022b. |
| [DaRUS-5171 (2026)](https://doi.org/10.18419/DARUS-5171) | V1, published 2026-07-20; 3,488 files; raw CSV time series, TwinCAT Scope SVDX files and NC motion profiles; CC BY 4.0. | Polytec LSV-2100, serial 296729; Tecsis F2306; Kistler 9311C piezoelectric force transducer; Optris CTlaser LTF CF1 infrared thermometer. TwinCAT 3.1.4024.55; MATLAB 2023b. |
| [DaRUS-5170](https://doi.org/10.18419/DARUS-5170) | V1, published 2026-07-20; 290 software files; MIT license. | Control software for both the winch testbed (SWP) and direct-drive rope testbed (SDA); TwinCAT 3.1 Build 4024.55; ST/C++; Windows 10. |
| [DaRUS-5172](https://doi.org/10.18419/DARUS-5172) | V1, published 2026-07-20; 349 analysis-toolbox files; MIT license. | MATLAB 2023b; date-stamped analysis scripts and processed MAT files. The data deposit and analysis toolbox are separate records. |

Primary 2023 paper: Reichenbach et al., Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes, Logistics Journal (2023), [DOI 10.2195/lj_proc_reichenbach_en_202310_01](https://doi.org/10.2195/lj_proc_reichenbach_en_202310_01). The later data and software packages supplement Reichenbach's 2026 dissertation, [DOI 10.18419/opus-18505](https://doi.org/10.18419/opus-18505).

## New lineage finding

Both independent DaRUS metadata records explicitly name Polytec LSV-2100, serial number 296729. The 2023 and 2026 deposits therefore share the same physical laser-surface-velocimeter unit. They are not independent instrument replications for that velocity/position channel.

This does not establish that the entire test rig was unchanged, that calibration remained constant, or that the two data releases have a known covariance. Recalibration, alignment, firmware/settings, mounting, environmental conditions and drift may differ.

Other distinctions:

- Both records name the Tecsis F2306 model, but neither inspected metadata record supplies its serial number. This establishes model continuity only, not identity of the physical transducer.
- The 2023 record lists ASCOspeed serial 11110002; the 2026 instrument list does not list ASCOspeed. That is a metadata difference, not proof that no later run used one.
- The 2026 record adds a Kistler 9311C piezoelectric force transducer and an Optris infrared thermometer. These provide potential independent force and thermal channels, but their per-run channel use, calibration certificates and synchronization have not been recovered.
- The software stack changed from TwinCAT 3.1.4024.12 / MATLAB 2022b to TwinCAT 3.1.4024.55 / MATLAB 2023b. The later package separates raw measurements, testbed control software and analysis toolbox into three versioned deposits.

## File-level locator and access state

The 2026 data page exposes a specific public raw CSV:

- File: Export 1.csv
- Path: CableDirectDrive_Testbed/2024-07-23_LdaFricIdent/Data/RW/
- DaRUS file ID: 394081
- Size: 29.1 MB
- Repository MD5: b34b6490fe7e0cdf4f9a3cd99c33b499
- Published: 2026-07-20
- Data API locator: https://darus.uni-stuttgart.de/api/access/datafile/394081

The file bytes were not retrieved in this run; no SHA-256 was computed. The MD5 above is repository-reported metadata, not an independently verified digest. Only the dataset page's first ten entries were inspected, not the full 3,488-file inventory.

The 2026 dataset description says raw CSV time series are accompanied by TwinCAT Scope SVDX and NC motion-profile files, and points to the separate analysis toolbox and testbed-software deposits. The 2023 dataset declares 1 ms sampling and a detailed measured-variable list; the 2026 dataset page does not expose a complete variable list or sampling interval. Do not transfer the 2023 sampling rate or channel definitions to the 2026 files without inspecting them.

## Measurement and H(s)H implications

The shared LSV identity creates a plausible common systematic calibration component. A proposed bookkeeping model is:

v_obs,j(t) = (1 + δ_LSV + ε_j) v_true,j(t) + η_j(t), for j in {2023, 2026}.

Here δ_LSV is a shared hardware-level calibration term, ε_j is dataset-specific recalibration/drift, and η_j is run-specific noise. This is not a fitted model and does not assign a numerical covariance. Calibration records and uncertainty budgets are needed before estimating the shared component.

For a worldtube programme, the experiment supplies a candidate forward observation chain from a moving flexible rope/cable and its drive/contact system to scalar time series such as rope position and velocity, force, motor torque, power and (in the later instrument set) temperature. The measurement package does not by itself provide the full 3D rope centreline, cross-section, material-frame twist or contact geometry. A reverse reconstruction of a unique rope worldtube is therefore not identified by these scalar channels alone.

This is useful for testing measured slip, friction, tension and drive-response relationships. It is not a direct measurement of the SAT matter worldtube, and it does not establish a universal climbing-rope law. WWRD remains a first-blush mechanical/geometric heuristic.

## CODATA, uncertainty and calculation status

No CODATA constant is needed for the present source-lineage comparison, and no numerical physical comparison or fit was performed. The limiting uncertainties are metrological: LSV calibration and drift, force-transducer calibration, sensor alignment, timing/synchronization, filtering and analysis transformations. The inspected public metadata does not provide the calibration certificates or cross-channel covariance needed to quantify them.

No physical prediction was fitted to these data. No CODATA values were inserted as a substitute for missing calibration information.

## Existing Lean work checked; no duplicate module

Existing Aldus PR [#2855](https://github.com/Satobloc/HsH/pull/2855), module HsHVerification.AldusBoundaryAreaJacobian, was inspected before considering new formalization. On exact PR head 065759babc657ac191c0279538b84d82d5eff35d, workflow [#46582330696](https://github.com/Satobloc/HsH/actions/runs/46582330696) built that module at step 8927/8948; its theorem-specific axiom reports contain only the standard propext, Classical.choice, and Quot.sound (no sorryAx in that module). The overall library workflow failed, however, on pre-existing NadirHelixSliceGeometry.lean errors at lines 177, 211, 221, 254 and 264; tests, lint and global axiom audit were skipped. PR #2855 remains draft/open/unmerged.

That module formalizes a supplied 2D pullback-metric area-Jacobian identity. It does not formalize this dataset's 1D sensor/time-series observation map, shared calibration nuisance, or any H(s)H physical premise. No new Lean module was created or compiled. Local lean, lake and elan executables are absent in this runtime.

## Next data action

Retrieve file ID 394081 and verify its bytes against the repository metadata; then inspect the corresponding SVDX/NC files, LSV settings/calibration records and the matching DaRUS-5172 analysis scripts. Crosswalk the 2023 and 2026 LSV channels by serial, calibration date and settings; determine whether the Kistler channel supplies an independent force readout in each run; recover sampling, units, timing and covariance from actual files. Partition holdouts by complete run/condition, not random time samples.

This is a data-lineage update to the existing CATi candidate record, not a P2 system selection, physical validation, paper-gate advancement or BEDROCK theory promotion. No branch, automation, task ID, schedule or phase was changed.