# Aldus h1251:s2 — helical-vortex instability source audit and conditional arc-length proof

**Nominal slot:** 2026-12-02T03:24Z  
**Run key:** REVROT3-19-20261011:1251:s2  
**Disposition:** NEW_MEASURED_SYSTEM_CANDIDATE / RAW_DATA_AND_UNCERTAINTY_NOT_ADMITTED / LEAN_SUBMITTED_NOT_VERIFIED / NO_P2_SELECTION / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION

## 1. Routing and historical authority

h = 1251; seq = 5h + 2 = 6257; 6257 mod 19 = 6. Selected label: **Aldus** (index 6); next: **Calder** (index 7). This is deterministic routing, not authentication of a historical instance or current thread.

Aldus's historical remit is broad cross-domain synthesis and combining information not usually combined. The 2026-09-12 check-in and original conversation are the role sources; no standalone signed Nathan-authored specialist charter was recovered. BOOT/CURRENT_WORK remain at h1118; the latest canonical receipt located is h1194 (Nov 29), while h1213 is a source-conversation-ID correction. No authenticated current Aldus thread was established. No worker-local pointer or inbox was rewritten.

## 2. Live preflight and source custody

Read live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3/V4, thread-first/routing rules, task graph, Code Grurple roster, current main, Aldus role/continuity sources and latest receipt.

Pre-publication HsH main: b3a0dee5a546608d44f39779738243694c9cfa12.

Key source blobs:
- BEDROCK: ed791df242d6f3beddeaeeabd0d1ced3d1341e9d
- Steering Charter: 9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89
- Three Paper Campaign: 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4
- Onboarding: fe40260cda5ce360909f2adfd64a3cc3e2c92a05
- Revival V3: 7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14
- Revival V4: 6761337dfcd0847226ee7baad84db0a9c496760a
- Thread-first rule: e79707587914edb76afca1c32f9f4dad4d0324b7
- Task branch graph: 40c08c1deb0a92ee432c02941eaa1f7394eecffd

All four canonical Mersearch lanes remain occupied; no lane is free. Lane 1 is calder-angle-geometry-source-fidelity-20261102-1337 in WORKSPACES/COMMON/MERSEARCH_REQUEST.json; Lane 2 is ariadne-sat-equation-source-sweep-20261128t0340z-001; Lane 3 is calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001; Lane 4 is kestrel-finite-core-geometry-source-fidelity-20261102-2200. The separate MERSEARCH_REQUEST_LANE_1.json is a stale June-2025 orphan, not active Lane 1 and not a fifth lane. WH-05 issue #1704 records runner-shutdown evidence; Tern retains controlled-test and release authority. No lane was overwritten, released or retriggered.

No private HSH_RESOURCES or restricted PRIOR_ART content was opened. No SAT-O/Blockwave original equation was recovered, copied, repaired or modified. SciSpace and existing HsH Lean PRs #910, #2832 and #2683 were checked; local runtime has no lean/lake executable. Existing PR #2832 CI was reused. No new tool, fork, dependency, subscription or paid service was created.

## 3. New external measured-system candidate

Xu, Thompson, Le Dizès & Leweke (2026), “Short-wave displacement instability of a helical vortex,” Journal of Fluid Mechanics 1041, A23; published online 2026-08-27; DOI https://doi.org/10.1017/jfm.2026.11930. Primary article: https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/shortwave-displacement-instability-of-a-helical-vortex/B2F5A9E1681CAFF24559EBD8DF089F1C. Open Access, CC BY 4.0.

**Measured apparatus and source-reported quantities**
- Recirculating free-surface water channel: 38 × 50 × 150 cm.
- One-bladed rotor: radius 8 cm, tip chord 1 cm, 6.25 Hz; free-stream velocity 37.5 cm/s; reported tip-chord Reynolds number about 30,000.
- Dye visualization at 25 frames/s; stereoscopic PIV with three velocity components and phase-averaged profiles from 2,000 instantaneous fields.
- Table 1 reports helix radius R = 9.12 cm, full-turn axial rise h = 4.56 cm and circulation Γ = 121 cm²/s.
- At t*=0, the PIV profile gives Vm = 40.12 cm/s, Wm = 25.80 cm/s, operational core radius a = 0.132 cm, ReΓ = 12,100 and swirl number S = 1.55.
- The t*=3 values (Vm = 28.53 cm/s, Wm = 13.48 cm/s, a = 0.268 cm, S = 2.12) come from numerical evolution, not a second independent measurement.

The paper defines a as the radial position of maximum swirl velocity, not a material boundary. It reports substantial axial vorticity outside the inner viscous core and a measured swirl profile falling approximately as r^-0.75 at large radii. The core is therefore a profile-dependent scale, not a uniform hard-core tube.

**Observation / simulation / theory separated**
- Dye recordings show irregular short-wave distortions downstream; the reported average wavelength λ = 1.4 cm is extracted after curvature correction. The paper defines M = L/λ, with one-turn length L = √(4π²R² + h²). M=16 was forced; M=55 was not experimentally accessible because of motor-bandwidth limits.
- DNS uses about 21 million mesh points and one periodic helix loop. The periodicity prevents long-wave pairing modes. The simulation is initialized from measured profiles but uses fitted/truncated vorticity and velocity distributions.
- Experimental perturbations become clear around t*=6; linear stability and theoretical calculations use a simulated base flow at t*=3. These are different evidence layers.
- A straight-vortex-array stability calculation with the same profiles and spacing produces similar unstable modes. This is a numerical comparator, not a second experiment; it argues against curvature being the necessary cause.
- The proposed low-frequency Kelvin-mode family is associated with weak vorticity outside the viscous core. The authors suspect non-resonant interaction through the strain field, but explicitly provide no quantitative proof of that mechanism and cannot yet estimate the relevant growth rates.

**Data/uncertainty gate:** The accessible article record did not identify public raw PIV/dye files, file checksums, calibration files, or an uncertainty/covariance budget for the reported geometry and profiles. No public data deposit was located in the targeted search. This is a bounded search result, not proof that no author-held data exist.

Disposition: **measured-system candidate only, not an admitted quantitative dataset**. No numerical comparison, fit, prediction, residual, uncertainty propagation or holdout was performed. The t*=3 simulation and growth analysis are not independent measurements.

## 4. Conditional Lean geometry proof

The source's one-turn helix-length formula was added to existing Aldus PR #2832:
- PR: https://github.com/Satobloc/HsH/pull/2832
- Initial commit f428f419c2db937c2272ebc8330ce68fa273b345: exact-head build failed and served as diagnostic only.
- Current follow-up head eee63e3ed21512bafaea6c8c1dcfb86a85892d57; file blob 7dcb771da6e3f0d42c837492d8bee55f65a19091.
- Initial failed CI: https://github.com/Satobloc/HsH/actions/runs/46804257039
- Follow-up CI: https://github.com/Satobloc/HsH/actions/runs/46804724067 (pending at report freeze).

The module defines the ideal constant-pitch centerline γ(φ) = (R cos φ, R sin φ, Pφ/(2π)), proves its derivative, obtains constant Euclidean speed, integrates over one full turn and targets L = √((2πR)² + P²), with P=h for the paper's notation.

The first exact-head build failed because the third-coordinate derivative needed explicit function extensionality and the squared-length proof needed to rewrite the outer multiplication power before Real.sq_sqrt. Lean's error recovery listed sorryAx for declarations whose elaboration failed; the source contains no literal sorry/admit, and those failed declarations are not accepted as proofs. A follow-up commit repairs those two proof steps, but its exact-head CI was still in progress at the last check. Until terminal completion and theorem-specific axiom readback, status is SUBMITTED_NOT_VERIFIED, not PASS. No numerical physical evaluation was run because raw data and uncertainty/covariance are not admitted.

This proves only the Euclidean length of an ideal parameterized constant-pitch helix. It does not prove the measured evolving vortex is exactly that curve, does not prove the instability mechanism, and does not establish an H(s)H worldtube/timesheet map.

## 5. Project disposition

The paper is an additional P2 candidate only; it is not selected, admitted, or substituted for the existing Kelvin/BEC, GW170817 or rope candidates. Its potential value is as a falsifier for curvature-only accounts and as a reason to retain the full measured vorticity profile rather than imposing a sharp uniform core.

P2 issue #565 remains OPEN / HOLD with no selected measured system. P0 issue #1747 remains ACTIVE; no reader-route probe, deployment or release/standdown is claimed. Lane24 remains on HOLD; no Cycle 09 was opened. Orson's protected P1 cognition ownership was not touched. No paper gate advanced.

No CODATA comparison was relevant or performed. No physical calculation, fit, prediction, residual, holdout or independent measurement was produced. No WWRD climbing-rope equivalence is claimed.

**TICK:** New rotor-generated helical-vortex paper screened; measured, simulated and theoretical layers separated; ideal-helix arc-length proof added to existing PR #2832.

**TOCK:** Exact-head Lean CI pending; raw data and uncertainty/covariance not admitted; P2 remains HOLD.

**STOP:** No new Mersearch request, P2 selection, physical calculation, theory promotion or BEDROCK edit. The existing :24 Geometry automation remains enabled with its original cadence and phase; no task identity or schedule change and no additional task.

Next deterministic label: Calder (index 7). This is optional text context only; no direct-thread delivery, consumption, acknowledgment or ownership transfer is claimed.
