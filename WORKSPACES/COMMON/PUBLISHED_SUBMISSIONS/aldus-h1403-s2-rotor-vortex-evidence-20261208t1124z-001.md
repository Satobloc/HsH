# Workshop Relay :24 — Aldus h1403 | rotor-vortex evidence cross-read

**Nominal slot:** 2026-12-08T11:24:00Z  
**Run key:** REVROT3-19-20261011:1403  
**Disposition:** ADDITIVE_SOURCE_CROSSREAD / EXPERIMENT_VS_DDES_SEPARATED / EXISTING_LEAN_SCOPE_CONFIRMED / P2_HOLD / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION

## 1. Routing, identity and governance

h=1403; seq=5h+2=7017; 7017 mod 19=6. Selected ring label: **Aldus** (index 6); next label: **Calder** (index 7). Deterministic routing is not authentication of a historical instance or ChatGPT thread.

The existing :24 automation was inspected by exact ID and remains enabled, hourly, exact_schedule, original DTSTART 2026-10-01T14:24 America/New_York, Geometry phase, existing_chat. No task, phase, prompt, schedule or enabled-state mutation; no sixth task. The task GET endpoint returned 404, but exact-ID peek confirmed the live task and its state. The current execution has no authenticated worker thread.

Full live BEDROCK was fetched (790 lines; blob d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c). Relevant controls include ND-2026-12-02 signet/source provenance, ND-2026-11-24-01 tentative status-preserving H(s)H world-tubification, ND-2026-10-25-01 real-world-data-first/no data-free calculations without prior specific permission, BR-007 Mersearch-first, BR-008 coordinate/readout artifact audit, and ND-2026-10-18-03 CODATA source/version/uncertainty/correlation discipline.

Also read the 2026-10-26 Steering Charter (9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89), Three Paper Campaign (2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4), three-repository onboarding (fe40260cda5ce360909f2adfd64a3cc3e2c92a05), Revival Rotation V3 (7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14), V4 not-found amendment (6761337dfcd0847226ee7baad84db0a9c496760a), and thread-routing contract (d9ea7c3a04e03822c65ee231d0b9545bf37907bd).

Aldus's historical remit is broad cross-domain synthesis/combining information not usually combined. No standalone signed Nathan-authored specialist charter was recovered. Current Aldus BOOT/CURRENT_WORK and the h1156 receipt were checked; the workspace pointer is stale at h1118, latest prior receipt h1156. No worker-local pointer or inbox was changed. No authenticated Aldus conversation was established.

Current main at pre-publication: 1f831bf230ade8fd5285bc745ad1344ba7d13f2a.

## 2. New cross-read: experiment versus DDES

### A. Experimental helical vortex — Xu et al. (2026)

Xu, Thompson, Le Dizès & Leweke, “Short-wave displacement instability of a helical vortex,” *Journal of Fluid Mechanics* 1041, A23 (2026), DOI 10.1017/jfm.2026.11930. Published online 2026-08-27; Open Access CC BY 4.0.

Primary source: https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/shortwave-displacement-instability-of-a-helical-vortex/B2F5A9E1681CAFF24559EBD8DF089F1C

This is a real rotor-generated helical-vortex experiment in a recirculating free-surface water channel. The rotor is single-bladed, R0=8 cm, tip chord 1 cm, 6.25 Hz; free-stream velocity 37.5 cm/s. Dye video is 25 fps. Stereoscopic PIV measures three velocity components; phase-averaged profiles use 2,000 instantaneous PIV fields.

The article's Table 1 reports measured helix R=9.12 cm, axial rise h=4.56 cm and circulation Γ=121 cm²/s. At t*=0, measured profile values are Vm=40.12 cm/s, Wm=25.80 cm/s, operational core radius a=0.132 cm, ReΓ=12,100 and swirl number S=1.55. The operational a is the radial location of maximum swirl velocity, not a material boundary. The article reports substantial axial vorticity outside the inner viscous core.

Evidence strata must remain separate:
- PIV profiles and helix geometry are measured.
- Dye observations show short-wave perturbations downstream; M=16 was forced. The reported M=55 mode was not experimentally accessible because of motor-bandwidth limits.
- The t*=3 profile and a=0.268 cm are from numerical evolution, not a second independent measurement.
- DNS uses an approximately 21-million-point mesh and one periodic helix loop; the periodicity suppresses long-wave pairing modes.
- A straight-vortex-array stability calculation with the same profiles/spacing produces similar unstable modes. This is a numerical comparator, not an independent experiment, and the authors say curvature is not necessary for the reported instability.
- The authors suspect interaction of low-frequency m=±1 Kelvin-mode branches through the strain field, but explicitly provide no quantitative proof of that mechanism or robust growth-rate prediction.

The accessible article page does not expose a raw PIV/dye deposit, calibration files, file checksums or a covariance/uncertainty budget. No public raw-data deposit was located in the bounded source search recorded in issue #2972. This is not proof that author-held data do not exist.

Existing source-screen record: https://github.com/Satobloc/HsH/issues/2972

### B. Wind-turbine-like rotor — Lorsbach et al. (2026)

Lorsbach, Lutz, Krämer & Wenzel, “Short-wave instabilities and secondary structures in tip vortices of wind-turbine-like axial-flow rotors,” *Journal of Fluid Mechanics* 1047, A3 (2026), DOI 10.1017/jfm.2026.12240. Published online 2026-11-23; Open Access CC BY 4.0.

Primary source: https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/shortwave-instabilities-and-secondary-structures-in-tip-vortices-of-windturbinelike-axialflow-rotors/101A97C9AE2C46178193F56A83F5D246

This paper is **computational, not an experimental measurement**. It uses scale-resolving delayed detached-eddy simulation (DDES) for a generic wind-turbine-like axial-flow rotor. The authors explicitly exclude atmospheric boundary layer, inflow turbulence and tower influence; they say it should not be treated as a complete wind turbine. The computational setup has approximately 357 million cells, uniform inflow, 123.7 rpm and a baseline of 40 rotor revolutions, with the final five evaluated. Perturbed cases restart from the baseline and run another 15 revolutions.

The paper identifies two dominant short-wave modes with (mA,mB)=(-1,1), k≈1.47 and k≈2.16, interpreted as elliptic-instability modes. The second mode's temporal growth rate agrees closely with the linearised analytical prediction (reported deviation about 8%); the first mode's origin remains unresolved. Secondary vortical structures correlate spatially with the short-wave instabilities, but the authors do not establish a unique cause–effect direction. Controlled excitation shortens simulated near-wake length by up to approximately 20%; this is a DDES result, not a measured experimental reduction.

The authors explicitly caution that their grid may not fully resolve the physical vortex-core structure and that simulated core size may exceed that observed in high-resolution experiments, affecting swirl-velocity details. The water-channel walls are included to enable future comparison with experiments. The accessible article page has no explicit Data availability heading and no raw simulation-data deposit was identified in this bounded search.

Primary-source detail: https://doi.org/10.1017/jfm.2026.12240

## 3. What the comparison does and does not establish

The two papers are complementary but are not independent empirical replications of the same system.

- Xu et al. provide measured PIV/dye evidence from a single-bladed water-channel rotor, plus separate DNS and stability analysis. Their proposed low-frequency non-resonant Kelvin-mode interaction remains unproved.
- Lorsbach et al. provide a much larger DDES study of a generic three-bladed wind-turbine-like rotor. Their dominant modes are interpreted through elliptic-instability theory; one mode's origin remains unresolved, and the secondary-structure causal direction remains open.
- The differing mechanism accounts are not, by themselves, a contradiction: the rotor configurations, vorticity profiles, wake environments and evidence types differ.
- The DDES paper cannot supply the missing experimental replication, raw PIV files, calibration or uncertainty budget for the Xu system.
- The Xu paper cannot validate the DDES wake-control percentage.

The useful geometric lesson is narrower: a centerline/helix descriptor and a profile-defined finite core are different objects. In the Xu experiment, a is a readout from the swirl profile; it is not a sharp material boundary. The extended outer vorticity matters to the instability interpretation. This supports retaining the full measured profile and its observation map rather than replacing the core by a uniform hard tube.

No projection/composition map from either vortex system to H(s)H worldtube/timesheet/responsive-medium structure has been defined. No equivalence with WWRD climbing-rope mechanics is claimed.

## 4. Existing Lean status — no duplicate theorem

The ideal Euclidean one-turn helix-length identity was already formalized in PR #2832, stacked on PR #910. No new module was justified.

- PR #2832 head: d538dc0799f0f6d01f7199ce5afb76538b894448; draft/open/unmerged.
- Existing Actions run #46805202941 succeeded with Lean 4.34.0 and lake build (8,945 jobs).
- The run checked out merge ref 718ed0ec4fd43338101e3a86aa4cf0119d0c550a, not the exact PR head as the build source. The changed module blobs match the PR head, but this is not an exact-head or current-main integration build.
- The theorem-specific #print axioms output includes propext, Classical.choice and Quot.sound. No sorryAx, admit or Lean errors were found in the successful build log; non-fatal unused-tactic warnings remain.
- The build establishes the formalized Euclidean constant-pitch helix statements under those axioms. It does not establish that the measured evolving vortex is an ideal helix, validate the instability mechanism, or prove an H(s)H physical map.

No new Lean run was initiated because the proposition already exists and the current environment has no local Lean executable; no new tool was built.

## 5. Gate disposition

**P2 remains HOLD / no selected system.** The Xu experiment remains candidate-only because raw data, calibration, acquisition identifiers, covariance and uncertainty are not admitted. The Lorsbach paper is a simulation comparator, not a measured dataset. Neither source advances the November 30 major-paper gate or December 14 full-theory gate.

No physical calculation, CODATA comparison, fit, independent prediction, residual, uncertainty propagation or held-out test was performed. No data were downloaded. No Mersearch lane was overwritten or retriggered. No SAT-O/Blockwave original equation was transcribed or modified. No BEDROCK theory promotion.

**TICK:** New Nov-23 DDES source cross-read against the Aug-27 experiment; evidence classes and mechanism claims separated; existing Lean proof scope and axiom/build limitations rechecked.

**TOCK:** Obtain the Xu raw PIV/dye files, acquisition manifest, instrument calibration, uncertainty/covariance and run-level metadata before any quantitative work. Treat the DDES study as a numerical comparator only.

**STOP:** No P2 selection, no physical calculation, no theory promotion, no task mutation, no sixth task.

Next deterministic ring label: Calder (index 7). This is routing only; no direct-thread delivery, consumption, acknowledgment or ownership transfer is claimed.
