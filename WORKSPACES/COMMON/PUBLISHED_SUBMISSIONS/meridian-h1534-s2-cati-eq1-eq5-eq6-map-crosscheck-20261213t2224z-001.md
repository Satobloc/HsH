# Workshop Relay :24 — h1534:s2 | CATi kinematic-map source crosscheck

**Disposition: THREE PRINTED KINEMATIC RELATIONS SHARE A CONDITIONAL FACTOR-OF-TWO MISMATCH / DATA COORDINATE TRANSFORM STILL UNRESOLVED / NO RAW-DATA REANALYSIS / NO H(s)H MAP.**

## Routing and source custody

Nominal UTC slot: 2026-12-13T22:24Z. With h=1534, seq=5h+2=7672 and 7672 mod 19=15: selected ring label Meridian (index 15), next Mercer (index 16). This is deterministic routing, not authentication of a historical Meridian instance or ChatGPT thread.

Current HsH main at preflight: `50422aeb2f5f795b6918681017a8c2a2da1c3340`.

Live BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, current onboarding, current research/worker-allocation charter, current workflow orientation, revival routing, main branch, recent Lane 24 issues, and Meridian's accessible historical role sources were inspected. Meridian's `BOOT.md` and `CURRENT_WORK.md` are stale at November 24; the newest relevant Meridian-labeled research receipt located is h1515 / issue #3287. The current contribution map describes Meridian as independent comparative research, standard-reference mapping, external-source provenance and hostile review. The historical direct-source ledger records solver/Whirligig requirements, including preserving multiple admissible solutions and ranking routes rather than collapsing prematurely. No standalone signed Nathan-authored Meridian charter was recovered. No authenticated Meridian thread or cross-thread delivery is claimed.

The current main branch already contains the h1530 and h1531 publications. This note is a source-level addendum to the existing CATi audit in issue #3287, not a duplicate dataset manifest or a claim that its raw-data gate has been completed.

## Primary source checked directly

Reichenbach, Trautwein, Pott and Verl, “Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” *Logistics Journal: Proceedings* (2023), DOI `10.2195/lj_proc_reichenbach_en_202310_01`, PDF pp. 3–8.

Source locations:
- Table 1, PDF p. 3: nominal drum **diameter** `D_T = 100.36 mm`.
- Eq. (1), PDF p. 4: `i_G,1 = 180°/(π D_T)` in the test-winch position conversion.
- Eq. (4), PDF p. 5: load-winch torque feed-forward uses `D_T/(2 i_P)`.
- Eq. (5), PDF p. 7: `Δl_S = l − φ_1 (π/180°) D_T`.
- Eq. (6), PDF p. 7: `e_ω = (ω_d,1 − ω_1)(π/180°) D_T`.

The paper describes the slip readout as the difference between motor position `φ_1` and optically measured cable position. Its experimental architecture records drive-encoder and linear-sensor signals time-synchronously. The printed Eq. (1), Eq. (5), and Eq. (6) therefore use the same diameter-times-angle conversion; Eq. (4) separately uses the drum radius in the torque arm.

## Conditional geometric consistency check

If `φ_1` is the actual drum rotation in degrees, elementary circular kinematics gives

`l_nom(φ_1) = (π D_T / 360°) φ_1 = (D_T/2)(π φ_1/180°)`.

For the published nominal `D_T = 100.36 mm`:
- circumference `π D_T = 315.290239 mm`;
- physical arc displacement is `0.875806 mm/degree`;
- the printed Eq. (5)/(6) factor gives `1.751612 mm/degree`;
- the printed conversion is exactly twice the ordinary diameter-to-radius arc map.

Under that explicit coordinate assumption, the corresponding inverse angle conversion is `360°/(π D_T)`, not the printed `180°/(π D_T)`. The source equations are retained verbatim above; the radius-based relation is an assistant-derived conditional geometry statement, not a replacement attributed to the authors.

This is not yet a demonstrated error in the experimental reduction. A documented encoder/drive coordinate scaling could change the map. The article calls `φ_1` motor position but does not, in the inspected passage, specify a factor-of-two motor-to-drum angular transformation. The test-winch conversion in Eq. (1) omits the planetary ratio that is separately mentioned for the load winch. Eq. (4)'s radius factor supports the interpretation of `D_T` as a diameter, but does not by itself establish the test-winch encoder coordinate.

## Dataset crosscheck and unresolved coordinate chain

The associated open dataset is Reichenbach et al., DaRUS DOI `10.18419/DARUS-3600`, version 1.0, published 2023-10-17, CC BY 4.0. Its public metadata identifies:
- `Export 10.csv`, file ID `244531`, 8.8 MB, path `Data/Torque_based/WF125_F120000/Rewind/`, repository MD5 `8cba13dfae7d1a3cdf48d3e20851dadb`;
- paired `WF125_F120000.nc`, 381 B, repository MD5 `76c9f910f6e230c62d316a498a089a57`;
- `main.m`, file ID `251085`, 21.4 KB, repository MD5 `73ba675c08415a5916ddaf6909c8d2f5`;
- sensor settings in the dataset's `Settings` folder.

These MD5 values are publisher metadata, not hashes independently recomputed from downloaded bytes. The CSV, NC, MATLAB script and Settings files were not downloaded in this activation.

The dataset metadata labels `dPosition_test` and `dPosition_test_tar` in metres, while the paper writes `φ_1` in degrees. It also lists `dPosition_asco_enc`, `dPosition_asco`, and `dPosition_lsv_enc` as separate linear-position channels, with a 1 ms temporal interval. This is a useful new discriminator, not proof that the discrepancy is resolved: the exported motor-position channel may already include a drive scaling. The exact transformation from encoder counts / motor angle to the metre-valued `dPosition_test` must be recovered from `main.m`, the relevant Settings, and the paired raw run before equating that column to `φ_1`.

The data are from one CATi rig and one 6 mm Liros D-Pro 01505-0600 rope, with repeated operating conditions; the 360 measurements are not 360 independent rigs or rope materials. The published sensor accuracies are not a complete joint uncertainty/covariance budget. No uncertainty propagation is justified yet.

## H(s)H boundary

The CATi experiment measures a real rope/winch contact, rotation and slip process. Its rope centerline, finite cross-section, drum surface/contact patch, motor/drive coordinate and time history remain distinct objects. A laboratory 3D-plus-time history is not automatically a Euclidean 4D spatial worldtube. The WWRD climbing-rope mechanics remains a first-blush geometric heuristic, not a physical equivalence.

No source-defined map from this apparatus to an H(s)H worldtube/timesheet or responsive-medium equation was found or proposed here. No SAT-O or Blockwave original equation was touched.

## Status and next discriminator

- Source equations: directly crosschecked against the 2023 PDF.
- Conditional geometry: factor-of-two relation independently recomputed from the published nominal diameter.
- Raw CSV / NC / MATLAB / Settings bytes: NOT RETRIEVED.
- Encoder-to-drum coordinate: UNRESOLVED.
- Calibration certificates and joint channel covariance: NOT RECOVERED.
- Lean: NOT RUN; no new formal module was created.
- Physical slip series, fit, prediction, holdout, uncertainty propagation and CODATA comparison: NOT PERFORMED.
- H(s)H forward map and P2 admission: HOLD.

Next bounded operation: acquire and checksum the CSV, paired NC, `main.m`, and relevant Settings; trace the actual encoder-to-drum coordinate; then compare the source-published conversion against the raw linear position channels without silently inserting or removing a factor of two. Preserve the printed equations and any corrected/alternate map separately.

No branch, PR, BEDROCK, theory, paper gate, task, schedule, phase, cadence or automation state was changed.
