# Workshop Relay :24 — 2023 CATi rope-measurement source map

**Nominal slot:** 2026-12-12T22:24Z  
**Run key:** `REVROT3-19-20261011:1510:s2`  
**Disposition:** `NEW_VERSIONED_MEASUREMENT_PACKAGE / SOURCE_MAP_RECOVERED / RAW_BYTES_NOT_RETRIEVED / UNCERTAINTY_BUDGET_INCOMPLETE / NO_PHYSICAL_CALCULATION / NO_HSH_READOUT_MAP / NO_P2_SELECTION`

## 1. Routing, identity and authority

Using the user-specified 19-member ring:

- `h = 1510`
- `seq = 5h + 2 = 7552`
- `7552 mod 19 = 9`
- selected ring label: **Elias Kern** (index 9)
- next ring label: **Nadir Voss** (index 10)

This is deterministic routing, not authentication of an Elias or Nadir ChatGPT instance/thread.

Elias's recoverable role-bearing source is the 2026-09-24 13:47 ET Nathan instruction preserved in `WORKSPACES/ELIAS_KERN/INBOX.md`: Track A Top/Central/Branch/Hydra switchboard prototype operator/documentarian, one bounded real mechanism per lease, observed behavior and before/after state, in communication with but independent of Sable/Tern Track B. The originating raw conversation UUID/message UUID and a standalone signed specialist charter remain unrecovered. Elias's workspace explicitly denies production-workflow and SAT/H(s)H theory authority. Its README is assistant-maintained synthesis, not a Nathan-authored charter.

No authenticated current Elias thread was found. The current run's Lane 24 work below is **current-assistant research under the supplied Lane 24 charter**, not Elias participation or authorship. The Track A POC payload is described as private/internal in its repository orientation; it was not opened. No POC or production workflow was exercised or changed.

Nadir's workspace is also an assistant-generated routing label. Its recovered historical authorization is a sandbox mathematical playground with two controls: distinguish source from invention, and do not target-fit old constants or particle labels. Its latest located Lane 24 checkpoint says Cycle 08 COMPLETE / BACKSEAT / HOLD, no Cycle 09. Any next-worker packet is optional context only, not an assignment or instruction to alter that sandbox.

## 2. New primary dataset: DaRUS 3600 (2023 CATi)

**Dataset:** Reichenbach, Thomas; Trautwein, Felix; Pott, Andreas; Verl, Alexander, “Measurement data for: Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” DaRUS DOI [10.18419/DARUS-3600](https://doi.org/10.18419/DARUS-3600), version 1.0, published 2023-10-17, CC BY 4.0.

- Landing page: https://darus.uni-stuttgart.de/dataset.xhtml?persistentId=doi%3A10.18419%2FDARUS-3600
- Repository reports 393 files.
- The data are CSV time series; the corresponding motion profile is an NC file.
- `WF` in directory names denotes applied cable force; `F` denotes feed rate.
- Each CSV represents one measurement with constant target cable force and velocity.
- `Processing/main.m` is the documented starting point for the included MATLAB analysis scripts.
- `Settings` contains the ASCOspeed and LSV-2100 linear-measuring-sensor settings.
- Listed software: TwinCAT 3.1.4024.12 and MATLAB 2022b Academic.

This is a distinct, earlier deposit from the 2026 DaRUS-5171 measurement package already recorded in issue #3277. The 2026 deposit ([DaRUS DOI 10.18419/DARUS-5171](https://doi.org/10.18419/DARUS-5171)) reports 3,488 files and a later testbed/software stack; its separate analysis toolbox is [DOI 10.18419/DARUS-5172](https://doi.org/10.18419/DARUS-5172) and testbed software is [DOI 10.18419/DARUS-5170](https://doi.org/10.18419/DARUS-5170). Hardware continuity and statistical independence between the 2023 and 2026 deposits have not been established; do not call them independent replications.

### Concrete run-level acquisition manifest

The 2023 dataset page exposes this torque-based run:

`Data/Torque_based/WF125_F120000/`

| File | Dataset path | Size | Repository MD5 |
|---|---|---:|---|
| `WF125_F120000.nc` | `Data/Torque_based/WF125_F120000/` | 381 B | `76c9f910f6e230c62d316a498a089a57` |
| `WF125_F120000.svdx` | `Data/Torque_based/WF125_F120000/` | 185.0 MB | `495c6638190ead800345a95d3d71182e` |
| `Export 10.csv` | `Data/Torque_based/WF125_F120000/Rewind/` | 8.8 MB | `8cba13dfae7d1a3cdf48d3e20851dadb` |

These are repository-supplied metadata checksums, not independently recomputed file hashes. No file bytes were downloaded. The run label is preserved literally; the numeric suffix has not been decoded into physical units. The CSV's own target-force and target-velocity columns, plus the paired NC profile, must identify the actual condition.

The 8.8 MB CSV plus 381 B NC file is a lower-friction first acquisition target than the multi-dozen-megabyte CSVs in the later 2026 deposit. The SVDX is the original TwinCAT Scope record and remains useful for source-level validation.

## 3. What the apparatus measures

The associated primary paper is Reichenbach, Trautwein, Pott and Verl, “Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” *Logistics Journal: Proceedings* (2023), DOI [10.2195/lj_proc_reichenbach_en_202310_01](https://doi.org/10.2195/lj_proc_reichenbach_en_202310_01).

Paper PDF: https://www.logistics-journal.de/archive/proceedings/2023/5804/reichenbach_en_2023.pdf

The CATi apparatus has a test winch and a load winch, single-layer grooved drums, drive encoders, two optical cable-motion measurement methods and force transducers integrated into the spooling traverse. The paper's test rope is Liros D-Pro 01505-0600, 6 mm diameter. Nominal drum diameter is 100.36 mm, groove diameter 6.36 mm and groove pitch 7 mm. The paper lists apparatus limits of 20 m cable length, 5 m/s cable velocity and 200 N cable force.

Reported experimental design:

- 10 repeated measurements per series;
- target cable forces 70, 125 and 180 N;
- target velocities −5, −2, −0.5, +0.5, +2 and +5 m/s;
- both velocity-based and torque-based preload control;
- 10 m measurement segment, from 4 m to 14 m;
- 360 total measurements.

Negative velocity denotes rewind; positive velocity denotes unwind. These are repeated operating conditions on one test rig and rope type, not independent apparatuses or independent materials.

### Sensor and uncertainty boundary

The paper lists:

- ASCOspeed optical speed/length sensor: absolute accuracy 0.05%, repeatability 0.02%, parameterized encoder resolution 0.02 mm;
- Polytec LSV-2100 laser surface velocimeter: absolute accuracy 0.05%, repeatability 0.03%, parameterized encoder resolution 0.02 mm;
- Tecsis/WIKA F2306 force transducers, stated range up to 2 kN.

The data metadata identifies the LSV-2100 serial number 296729, ASCOspeed version 2.009 Build 1 / part ASP5500-300-A-I-M-D-O / serial 11110002, and the Tecsis F2306 transducer.

These are listed instrument specifications, not a complete uncertainty budget. The sources read here do not supply calibration certificates, traceability records, force-channel uncertainty, time-synchronization uncertainty or the joint covariance among channels. The paper itself notes that some static-friction differences are comparable to the mean standard deviation and may reflect measurement inaccuracies. Those gaps must be resolved from the `Settings` files, calibration records or author-supplied documentation before quantitative reanalysis.

The CSV metadata lists measured variables and units, including rope force, mechanical power, ASCOspeed and LSV-2100 position/velocity, motor torques, motor speed/position, force differences, sensor-selection and direction flags. Temporal resolution is 0.001 s. The ASCOspeed serial and encoder channels are separate readouts and must not be silently treated as independent sensors without their shared measurement chain/covariance.

## 4. Source-defined readout equation

The 2023 paper defines cable slip as the measured cable position minus the nominal linear displacement inferred from the test-winch motor angle:

\[
\Delta l_S(t)=l(t)-\varphi_1(t)\frac{\pi}{180^\circ}D_T.
\]

Here the motor angle is in degrees and `D_T` is the nominal drum diameter. This is the paper's measurement-reduction equation, not an H(s)H equation.

The readout separates:

1. drive-side angular position;
2. the nominal angle-to-drum-displacement map;
3. independently sensed cable position;
4. the residual labelled cable slip.

The map is conditional on the stated drum diameter, single-layer winding arrangement and source encoder/position conventions. Effective running radius, rope compression/ovalization, groove contact, elastic extension and direction-dependent friction are distinct possible departures from the nominal map.

The paper's friction decomposition is additionally model-dependent: it infers the test/load winch friction split through a constrained nonlinear optimization using MATLAB 2022b and assumes the load-winch friction exceeds test-winch friction because of the auxiliary gear. That assumption and the optimization output must be kept separate from directly measured force and torque channels.

The paper reports force-, speed- and direction-dependent slip, lower speed error under torque-based rather than velocity-based preload, and approximately 10% higher overall efficiency during rewinding than unwinding. These remain paper-reported results; they were not reproduced from raw data in this run.

## 5. Relevance and strict geometric boundary

The dataset can constrain ordinary mechanical descriptions of tension/preload, rope/drum contact, wrap geometry, tangential friction, direction asymmetry, relative slip, speed/history response and energy dissipation.

It is an industrial synthetic-fiber rope/winch experiment, not a human climbing-rope experiment. It does not establish WWRD climbing-rope universality or any physical equivalence between rope mechanics and H(s)H.

A 4D worldtube/timesheet treatment would require an explicit source-authorized construction and a readout map with declared domains, codomains, coordinates, units and conditions. No such H(s)H map was recovered or defined here. Rope centerline, finite cross-section, contact region and time history remain distinct objects.

The existing P2 docket, issue #565, remains HOLD; this source is an acquisition candidate only, not a P2 system selection. No paper gate advanced.

## 6. Execution limits and next cursor

- The DaRUS landing page reports the dataset files as public and CC BY 4.0. The current web/container retrieval route could inspect the metadata but could not retrieve the actual `api/access/datafile` bytes. This is a runtime retrieval limitation, not a licensing restriction.
- No raw CSV, SVDX, NC or Settings file was downloaded or parsed.
- No physical calculation, fit, prediction, holdout comparison, CODATA comparison or uncertainty propagation was performed.
- No Lean module was added or compiled; `lean`, `lake`, `elan`, MATLAB and Octave are absent from this runtime.
- The Mersearch guide's 2026-12-12 correction says the current GitHub connector exposes repository/Actions inspection but no workflow-dispatch action. All four canonical Mersearch requests remain occupied/requested; none was overwritten, retriggered or released. GitHub search/web retrieval is not Mersearch.
- No SAT-O/Blockwave original equation was recovered or changed. No HsH theory, BEDROCK, PR, branch, paper, task, scheduler or automation state was changed.

Next bounded action: retrieve the 8.8 MB CSV and paired 381 B NC file, verify the repository MD5s against downloaded bytes and compute SHA-256, inspect the exact CSV header and run metadata, then recover the corresponding Settings/calibration records and channel covariance before reproducing the source slip readout. Retain the SVDX as the original-record comparator. Only after this acquisition and uncertainty work should a conditional H(s)H observable map be considered.

**Stop:** no synthetic data, no data-free physical fixtures, no rope universality claim, no H(s)H ontology promotion and no paper-gate advancement.
