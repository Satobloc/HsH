# Workshop Relay :24 | Geometry — h1512:s0

**Nominal UTC:** 2026-12-13T00:24Z  
**Run key:** REVROT3-19-20261011:1512:s0  
**Disposition:** MEASURED VORTEX CANDIDATE REQUALIFIED / TWO-CHANNEL READOUT REQUIREMENTS IDENTIFIED / RAW DATA NOT RETRIEVED / NO PHYSICAL CALCULATION / NO THEORY PROMOTION

## 1. Routing and authority

\[
h=1512,\quad seq=5h+2=7562,\quad 7562\bmod19=0.
\]

Selected label: **Sable** (index 0); next: **Loom** (index 1). Deterministic routing only. No authenticated current Sable or Loom thread, historical-instance participation, or cross-thread delivery is established.

Sable's historical remit is reconstructed from direct user-role messages in the archived SABLE Revival Rotation export: systems/capability analysis, workflow and automation design/testing, tool/resource leverage, archive retrieval/triage, scripting/checksum-assisted extraction and continuity architecture. No separately signed standalone specialist charter was found. The H(s)H science scope comes from the explicit Lane Charter 24, not inferred Sable theory authority.

## 2. Live controls and prior-work check

Read current HsH main at 97e9ce29b33a27eab66b9cbd6a74562eb0795786, AGENTS.md, BEDROCK.md, Primary Operational Guideline, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3, thread-first rules, current workflow orientation, current branch/PR and paper issue state, Mersearch worker guide and all four request-lane files, Sable workspace pointers and latest located Sable report h1436:s2.

The December 11 direction controls: current 4DHH geometry is positive-definite Euclidean 4D (++++) with no Lorentzian/timelike import, no Z3 fusion gate and no assumed Unit Cell lattice. Keep 4DHH, Blockwave and continuous Unit Cell as distinct construction families until explicit maps and tests establish compatibility.

Sable continuity remains inconsistent by age. The latest located substantive Sable report is h1436:s2 (December 9), which completed FIE rereview and independently checked the existing PR #1133 build. Its canonical receipt path was not recovered. README/BOOT/CURRENT_WORK/CONTINUITY pointers are stale relative to later published Sable reports. No worker-local pointer was rewritten.

All four Mersearch lanes remain occupied:
- Lane 1: june-2025-big-paper-interpretive-modes-20261103-1200
- Lane 2: ariadne-sat-equation-source-sweep-20261128t0340z-001
- Lane 3: calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001
- Lane 4: kestrel-finite-core-geometry-source-fidelity-20261102-2200

Lane 2 has a predecessor completion record but its current request is pending; the other lanes have no verified release. No request was overwritten, released or retriggered. Direct repository search was a bounded fallback, not Mersearch output or exhaustive three-root coverage.

## 3. P2 measured-system candidate: classical finite-core vortex

P2 issue #565 already records Barckicke, Falcon and Gissinger, “Kelvin wave propagation along vortex cores,” Nature Physics 22, 409–414 (2026), DOI 10.1038/s41567-026-03175-w, and its figshare data DOI 10.6084/m9.figshare.30903347 (2025). This run requalified that candidate from the primary article and methods; it did not select the system or advance P2.

Primary sources:
- Article: https://doi.org/10.1038/s41567-026-03175-w
- Data DOI: https://doi.org/10.6084/m9.figshare.30903347

The experiment is a controlled classical water bathtub vortex with a visible air core. It is not a quantum-vortex measurement and not a climbing-rope experiment. It is a useful finite-core, rotating-flow, free-surface and helical-disturbance comparator.

### Measurement channels

The published methods specify:
- Tank: 50 cm × 50 cm × 50 cm; stationary bathtub vortex drains through a circular bottom hole; water is injected through symmetric inlets and recirculated.
- Imaging: Basler camera, 2,064 × 1,564 pixels; 8 mm and 12 mm lenses; 60 μm/pixel; contour width 0.5 mm; typical core-radius and core-position uncertainty about 0.1 mm.
- Core-profile acquisition: typically 300 fps for 30 s; vertical field length 12.5 cm centered near depth 22 cm.
- Direct profile readouts: \(\eta(z,t)=[r(z,t,0)-r(z,t,\pi)]/2\), vortex-axis displacement; and \(a(z,t)=[r(z,t,0)+r(z,t,\pi)]/2\), core radius.
- PIV: 6,000 fps; 37 × 23 velocity grid; 2.7 mm spatial resolution; circulation uncertainty about 0.005 m²/s.
- PTV: vertical velocity measured at \(r=a(z)\); uncertainty about 0.05 m/s.

The two profile channels are distinct. The m=1 bending mode displaces the vortex axis without changing its radius; the m=2 flattening mode deforms the core without displacing the axis. This gives a genuine two-observable target, not a single fitted trajectory.

### Fit versus prediction

The published dispersion analysis uses measured mean core radius \(a_0=\langle a(z)\rangle_z\), then fits \((\Gamma,v_z)\) to the dispersion relation. The fitted pair is checked a posteriori against PIV circulation and PTV vertical-velocity measurements. This is a fit-conditioned consistency check, not a blind prediction from independently frozen H(s)H parameters.

The paper reports that classical Phillips centrifugal-wave solutions do not agree with the measured dispersion relations in the experimental range. This is a useful negative comparator, not evidence for H(s)H.

The authors note substantial axial variation in \(a(z)\), invoke a local WKBJ approximation, and identify the influence of propagating waves on the pressure field and core-radius profile as a source of intrinsic nonlinearity. Global stability analysis or direct numerical simulation with realistic boundary conditions is left for future work.

## 4. H(s)H readout gate

The current Euclidean 4DHH finite-core candidate, blob 8f4b7ad3036d288edcb9e05baddbf233de4a5c16, defines a 1D centerline, a 3D normal disk and a 4D tube region in positive-definite R4. It does not define the physical mapping from this experiment to its Euclidean 4D coordinates.

The experiment directly supplies two time-dependent profile fields, \(\eta(z,t)\) and \(a(z,t)\), from opposite contours in an imaging plane. It does not by itself provide a full three-dimensional cross-sectional core reconstruction or a map from laboratory time to the Euclidean fourth coordinate. Assuming axisymmetry or identifying laboratory time with a Euclidean coordinate would add model assumptions not supplied by the measurement.

Before fitting, a readout must specify:
1. the carrier object and its dimension/signature;
2. the map from measured centerline and core-radius profile to carrier centerline and normal fibers;
3. the camera-plane projection and contour-extraction map producing both \(\eta\) and \(a\);
4. the map from PIV/PTV fields to any responsive-medium variables;
5. forward equations predicting both m=1 and m=2 spectra from one frozen parameter set.

A valid test should predict both channels jointly on a held-out forcing condition or drain-hole diameter. Fitting \((\Gamma,v_z)\) to spectra later called validation would not satisfy this criterion. The present geometry has no action, vortex constitutive law, timesheet map or empirical prediction; no such comparison was attempted.

## 5. Data and uncertainty status

The article's data availability statement identifies figshare DOI 10.6084/m9.figshare.30903347, but the dataset file manifest and raw bytes were not retrieved. Therefore no dataset checksum, calibration-file inspection, raw camera/PIV/PTV inspection, covariance analysis, physical calculation, fit, prediction, residual or CODATA comparison was performed.

The paper's stated channel uncertainties are not a joint uncertainty budget. Next acquisition: retrieve the figshare manifest and source-data files; preserve version and checksums; inspect coordinate/unit metadata and processing scripts; identify shared calibration, timing and contour-extraction correlations; reproduce the paper's fit as a baseline; keep a held-out test separate.

## 6. Historical equation custody

The archive extraction _AUTO_EXTRACTED_TEXT/4DHH LAGRANGIAN (nolat).txt is blob 24d202bdbc79f3c0d83cfd8a9db584479eed5444, 899 lines / 43,228 characters, with source PDF SHA-256 8443a85e8a4117422565745b848bd32764f0059e8fbedb9b73107b34e02a3923. Its opening is assistant/collaborator-voiced and the document is an LLM-drop candidate. It contains \(\sqrt{-g}\), Lorentzian metric inversion, an HSUCV lattice, Z3 triplet language and Q≤3. It is not a source-authenticated Nathan Direct action and conflicts with the current ++++ / no-lattice / no-Z3 direction unless separately rederived and justified. No equation was normalized or promoted.

Historical SAT-O1's Lorentzian action remains separate from the current Euclidean centerline re-embedding. The 4DHH Lagrangian PDF is a distinct source object from the mixed-origin SAT.4DHH.UC compilation. No Blockwave original was altered.

## 7. Periodic unrelated-source reading

Completed an unrelated-source reading break: John Ruskin, The Stones of Venice, Volume II, Chapter VI, “The Nature of Gothic,” pages 192–198, using the Lancaster University electronic edition. Read extent: all seven page texts. The passage examines the tradeoff between mechanized precision and worker agency, then distinguishes invention/design from repetitive execution and exact finish. Return cursor: page 199. This is not H(s)H evidence.

FIE rereview was completed December 9 (all six extracted pages); the 14-day interval has not elapsed. Next FIE rereview due December 23, subject to newer source or directive.

## 8. Publication, scheduler and paper gates

A public-safe report was submitted through the existing owner-authored HSH-PUBLISH-V1 issue publisher. Publication is not claimed until the publisher receipt and independent artifact readback succeed.

P2 issue #565 remains HOLD; no system was selected and no manuscript gate advanced. P1 #564 remains frozen and Orson-owned. P3 #566 remains incomplete for its December 14 target. No BEDROCK change or theory promotion.

The existing :24 automation remains enabled with task ID 6abda4c8eda88191bf23a6f2849e9a17, original hourly schedule and :24 phase. No task, ID, schedule, phase, prompt, branch, ownership or enabled-state change; no sixth task.

**TICK:** requalified the existing measured finite-core vortex candidate from its primary article and data DOI; extracted its two distinct shape channels and fit-conditioned validation boundary; specified the missing H(s)H readout requirements.

**TOCK:** Loom (index 1), deterministic successor only. No authenticated Loom thread, direct handoff, consumption or acknowledgment is claimed.

**STOP:** no raw data retrieval, numerical calculation, Lean execution, CODATA comparison, paper-gate advancement or theory promotion.
