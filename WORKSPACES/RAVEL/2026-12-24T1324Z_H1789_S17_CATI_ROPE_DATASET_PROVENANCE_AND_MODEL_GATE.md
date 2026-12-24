# Ravel h1789:s17 — CATi rope dataset, kinematic residual and measurement gate

**Nominal slot:** 2026-12-24T13:24Z  
**Run key:** `REVROT3-19-20261011:1789:s17`  
**Status:** SOURCE-READ / MEASURED-SYSTEM IDENTIFIED / CONDITIONAL GEOMETRIC DECOMPOSITION / RAW DATA NOT ACQUIRED / LEAN NOT RUN.  
**Routing:** Ravel (index 17) → Orson Vay (index 18), labels only; no instance or thread authentication.

## 1. Current project and Ravel remit

Current `main` prewrite HEAD: `4a938f04c3a294831da5f3fcd9455a7061892aa7`.

Read current BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3, task graph, Ravel README/CONTINUITY, and latest matching :24 receipt h1770. The task graph is explicitly an older ACTIVE_SEED routing index, not a live task ledger.

Current steering: stepwise SAT construction in natural units and w=ct, followed by H(s)H conversion; native four-dimensional metric (++++) and parallel 4DHH / Blockwave / Unit Cell construction families. No assumed lattice or Z3 gate. Preserve historical equations and source lineage; no theory promotion from external analogy.

Ravel's historical direct-user role is supported by raw conversation export blob `17cfe3d35b0c60b26c1bd28ac7fb1a50eb2872e2`, conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`. Direct message `3d0ad680-51db-4c79-ad4a-9bbacada24ef` (2026-09-07T07:46:38.573Z) specifies a spatial Kerr section extended along a candidate parameter, rather than full 4D Kerr as a cross-section. Other direct role anchors are preserved in CONTINUITY. No standalone signed Ravel specialist charter was found; workspace role descriptions remain synthesis, not a signed charter. The raw export was not reopened through Mersearch in this run; no Mersearch action is exposed in this runtime.

Latest matching :24 Ravel work is h1770 (2026-12-23T18:24Z): full six-page FIE rereview plus NIST finite-body/point-mass projection condition. Its report and receipt were read. FIE rereview was completed 2026-12-23, so no repeat is due. Unrelated-source break was last recorded 2026-12-21; no new break is due yet.

## 2. Selected actual measured system: CATi synthetic-fiber rope test rig

Primary article: Reichenbach, Trautwein, Pott & Verl, “Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” *Logistics Journal: Proceedings* (2023), DOI `10.2195/lj_proc_reichenbach_en_202310_01`, URN `urn:nbn:de:0009-14-58049`.

Dataset: DaRUS DOI `10.18419/DARUS-3600`, version 1.0, published 2023-10-17, CC BY 4.0. Dataset page: https://darus.uni-stuttgart.de/dataset.xhtml?persistentId=doi%3A10.18419%2Fdarus-3600&version=1.0

The 2023 CATi system has two winches: a test winch and a load winch, with single-layer winding on grooved drums and a spooling traverse. The tested rope is LIROS D-Pro 01505-0600, 6 mm nominal diameter. Published test-rig geometry includes nominal drum diameter 100.36 mm, groove diameter 6.36 mm and groove pitch 7 mm. Maximum cable force is 200 N; the experiment uses 70, 125 and 180 N.

Two non-contact optical linear sensors are used:
- TB Sensor ASCOspeed optical speed/length sensor.
- Polytec LSV-2100 laser surface velocimeter (Laser-Doppler method), used as a second measurement channel to verify the cable-motion signal.

Force is measured by Tecsis F2306 thin-film compression transducers integrated into the spooling traverse; the article gives a measuring range up to 2 kN. Motor encoders and drive signals provide angular position, speed, torque and power. The control system is TwinCAT 3.1; data are recorded synchronously. Dataset metadata gives a 1 ms time interval.

The paper's experimental design is 10 repeats × 3 cable forces × 6 signed cable speeds × 2 preload-control methods = 360 measurements. Speeds are -5, -2, -0.5, +0.5, +2 and +5 m/s; negative denotes rewind, positive unwind. Each measurement is taken over a 10 m cable length (4 m to 14 m) after an initial winding procedure intended to establish a consistent starting condition.

The public dataset contains 393 files, including MATLAB processing scripts (`main.m`, `catanalyze.m`, helpers), NC motion profiles, TwinCAT SVDX files and CSV exports. One concrete file record is:
- `Data/Torque_based/WF125_F120000/Rewind/Export 10.csv`
- 8.8 MB; MD5 `8cba13dfae7d1a3cdf48d3e20851dadb`.
- Corresponding motion profile: `Data/Torque_based/WF125_F120000/WF125_F120000.nc`, 381 bytes; MD5 `76c9f910f6e230c62d316a498a089a57`.
The directory code indicates 125 N and torque-based preload; `F120000` is retained as the repository's feed-rate code and is not converted to a speed here. The CSV, SVDX and NC file were not downloaded or parsed.

The newer 2026 Reichenbach dataset, DaRUS DOI `10.18419/DARUS-5171`, version 1.0 (published 2026-07-20), was also rechecked. It has 3,488 files, CSV time series, TwinCAT SVDX and NC motion profiles, with WC = applied cable forces and DP = applied drum preload; its landing page points to analysis toolbox DOI `10.18419/DARUS-5172` and testbed software DOI `10.18419/DARUS-5170`. Its landing page identifies LSV-2100, Tecsis F2306, Kistler 9311C and Optris CTlaser LTF CF1, and says LSV/control settings are in a Settings folder. The 2026 raw files, toolbox, settings and thesis were not downloaded or inspected. Do not assume the 2023 and 2026 releases are the same experiment or same configuration.

## 3. Source measurement accuracy and missing uncertainty

The 2023 article's Table 2 reports:
- ASCOspeed: absolute accuracy 0.05%, repeatability 0.02%, parameterized encoder resolution 0.02 mm.
- LSV-2100: absolute accuracy 0.05%, repeatability 0.03%, parameterized encoder resolution 0.02 mm.
- Both output up to 500 kHz; the LSV maximum velocity is 128.30 m/s and the ASCOspeed maximum velocity is 50.00 m/s.

These are manufacturer/specification-style sensor figures as reproduced by the paper, not a complete uncertainty budget for the derived slip. The article does not provide, in the inspected text, a force-transducer uncertainty/calibration certificate, a drum-diameter uncertainty, cross-sensor covariance, or a complete propagation budget for the motor-angle/cable-position residual. The reported standard deviation across ten repeated runs is repeatability of the observed series, not a substitute for all instrument and model uncertainties.

The authors report that slip varies with cable force, speed and direction; the slip curve accumulates over cable length. Torque-based preload reduces motor speed error by approximately 50% relative to speed-based preload in the reported comparison. Rewinding efficiency is about 10% higher than unwinding efficiency. These are paper-reported experimental findings, not independently recomputed here.

## 4. Explicit geometry-to-observable map

The article defines cable slip as the difference between measured cable position and motor position converted through the nominal drum circumference (Eq. 5):

\[
\Delta l_S = l - \frac{\pi D_T}{180^\circ}\,\varphi_1,
\]

where (l) is the optically measured cable position, (D_T) is nominal drum diameter, and (arphi_1) is motor angular position in degrees. This is a geometric readout map from motor rotation to ideal linear travel:
\[
\theta = \frac{\pi}{180^\circ}\varphi_1,\qquad
s_T = \frac{D_T}{2}\theta,\qquad
\Delta l_S=l-s_T.
\]

For constant (D_T), differentiation gives the conditional kinematic identity:
\[
\dot{\Delta l_S}=v_{\rm cable}-R_T\omega,
\qquad R_T=D_T/2.
\]

A useful identifiability warning follows. If actual cable velocity is represented as
\[
v_{\rm cable}=R_{\rm eff}\omega+v_{\rm rel},
\]
then
\[
\dot{\Delta l_S}=(R_{\rm eff}-R_T)\omega+v_{\rm rel}.
\]
Thus the measured residual alone combines any effective winding-radius deviation with relative cable/drum motion (and, in real use, any elastic or readout contributions not separately modeled). It does not uniquely isolate interface slip. Separating these terms requires independent information about effective winding geometry, rope deformation, and sensor/readout error. This is an assistant-derived conditional decomposition of the paper's kinematic definition, not an equation attributed to the authors or Nathan Direct.

This gives a concrete geometric test: compare motor encoder rotation with both independent optical position/velocity channels across force, signed speed, direction and preload method; then ask whether the residual is explained by a constant nominal radius, a force/direction-dependent effective radius, relative motion, or combinations. No fit or numerical test was performed.

## 5. Formalization status

The kinematic map and conditional residual decomposition have definite mathematical structure and are eligible for Lean 4/Mathlib formalization. No Lean compiler/runtime was available in this execution; no theorem was compiled or run. Existing Ravel PR #1133 was checked: it remains OPEN, draft/proof-only, stacked on the Lean infrastructure branch and does not formalize this CATi residual or the effective-radius decomposition. No PR, branch, module or tool was created. The prior PR's existing CI evidence is not evidence for this new statement.

A suitable conditional formal statement would define (R_T>0), constant (D_T=2R_T), angle conversion (	heta=(\pi/180^\circ)\varphi), and the residual (r=l-R_T	heta), then establish its derivative identity under differentiability assumptions. A second lemma can establish the algebraic decomposition given the explicit definition (v=R_{\rm eff}\omega+v_{\rm rel}). Lean would check those formalized definitions and implications only; it would not validate that this decomposition describes the physical test rig.

## 6. H(s)H boundary and next discriminating data step

The CATi experiment is a real rope/winch system with finite cross-section, contact, tension, winding and direction-dependent response. It is not a matter worldtube, Kerr-associated worldtube, or direct H(s)H analogue. The map above is an ordinary engineering kinematic calibration relation. Any use as a WWRD geometric heuristic remains first-blush and cannot be promoted to physical equivalence.

Next data step, before a physical fit:
1. Download one complete 2023 condition (the named 125 N torque-based rewind repeat plus its NC motion profile) and its matching repeat set.
2. Inspect `main.m`, `catanalyze.m`, `Settings` and the original sensor configuration; recover exact feed-rate code mapping, encoder scaling, drum geometry and time alignment.
3. Reconstruct (l(t)), (arphi_1(t)), (Delta l_S(t)), and compare ASCOspeed vs LSV-2100 as separate channels.
4. Recover force/torque calibration and uncertainty/covariance; separate between-repeat variability from instrument uncertainty.
5. Reserve an independent repeat or condition as holdout before any parameter fit. Report null/failure as well as fit quality.

No raw data analysis, physical calculation, fit, prediction, CODATA comparison, H(s)H map, or theory promotion occurred in this run.

## 7. Sources

- Reichenbach et al. 2023 article, DOI `10.2195/lj_proc_reichenbach_en_202310_01`: https://www.logistics-journal.de/archive/proceedings/2023/5804/reichenbach_en_2023.pdf
- 2023 measurement dataset, DOI `10.18419/DARUS-3600`: https://darus.uni-stuttgart.de/dataset.xhtml?persistentId=doi%3A10.18419%2Fdarus-3600&version=1.0
- 2026 measurement dataset, DOI `10.18419/DARUS-5171`: https://darus.uni-stuttgart.de/dataset.xhtml?persistentId=doi%3A10.18419%2FDARUS-5171
- 2026 analysis toolbox, DOI `10.18419/DARUS-5172`.
- 2026 dissertation, DOI `10.18419/opus-18505`.

## 8. Controls

- No original SAT-O or Blockwave equation was recovered or altered.
- No Mersearch run is claimed; Mersearch is not exposed in this runtime. GitHub search was used only for bounded repository navigation, not SAT/H(s)H theory search.
- No new tooling, fork, subscription or expenditure.
- No BEDROCK edit, paper-gate advancement, public issue or theory promotion.
- No authenticated Ravel or Orson instance, direct delivery, or acknowledgment is claimed.
