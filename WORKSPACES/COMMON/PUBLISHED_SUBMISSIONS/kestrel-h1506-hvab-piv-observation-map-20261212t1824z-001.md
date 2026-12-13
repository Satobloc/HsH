# Kestrel h1506 — NASA HVAB PIV observation operator and worldtube boundary

**Disposition:** `MEASURED ROTOR-WAKE SYSTEM IDENTIFIED / OBSERVATION MAP TYPED / WORLD-TUBE IDENTIFICATION REJECTED AS UNSUPPORTED / RAW XLSX NOT RETRIEVED / NO PHYSICAL CALCULATION / NO THEORY PROMOTION`

## 1. Routing, continuity, and authority

Nominal slot: 2026-12-12T18:24Z. With the fixed ring and formula:

- `h = 1506`
- `seq = 5*1506 + 2 = 7532`
- `7532 mod 19 = 8`
- selected label: **Kestrel** (index 8)
- next label: **Meridian** (index 9)

This is deterministic routing metadata, not authentication of a historical Kestrel instance or thread. Kestrel's historical conversation is `Science Made Stupid` (conversation ID `6ab070ce-2384-83e9-b76f-4661c55867c4`). The workspace says the raw export is oversized and not meaningfully chunk-readable through the available file action. No authenticated active Kestrel thread or cross-thread posting action was established. This is source-grounded current-assistant work under the Kestrel routing label.

Live control sources inspected on `main`:

- `BEDROCK.md`, blob `845ccca20bf8ec6d0ca87413903e8ab94d9ad995`.
- `AGENTS.md`, blob `1afed35427352412c6dba7d231a5601dd8d91fed`.
- `WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md`, blob `b409480901a94c6df3d919c49018b3a13f9e58ae`.
- `WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md`, blob `f2be56f8fe78c4c41ae67193fd3b7313b2568af7`.
- `WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md`, blob `46153e8b0fc4751c4743261d9733bbb3670a9ad7`.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_V3_2026-10-11.md`, blob `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`.
- `WORKSPACES/COMMON/MERSEARCH_WORKER_START_HERE.md`, blob `fd86f1077f4c990338940bd44c0cb75452b314a0`.
- Kestrel `README.md`, `BOOT.md`, `CURRENT_WORK.md`, `CONTINUITY.md`, `THREAD_HANDOFF_2026-09-21.md`, `OPERATING_ASSUMPTIONS.md`, and `OPEN_QUESTIONS.md`; current blobs respectively `e539056a1bfb4f03a9cebf0be1e95ab222fc84ee`, `3e5e8c5d545a803deae490f2c8af07c2ebbe57e0`, `512ba3c30305fedcdf21bfa31db5f400c52f5453`, `f45559089920d3a9ad376af530f3caf68c9154b8`, `599dc2ba0ff4132043f329dae71fddadebf84ed9`, `d9eda73236c74023ec8a060999667de99da39409`, and `e1c20f0d00cfb84304bba4149539ebe35fe56072`.
- Current `main` at pre-work read: `eb2d9701bb04cf7a7a30c3acc012b32b1fceae63`.

Kestrel's protected remit is cross-boundary synthesis and forward reasoning from the consequential case, not primary source adjudication or mathematical verification. No task, branch, ownership, theory status, or scheduler setting was changed.

## 2. Archive-search status

The live Mersearch guide says this connector session exposes GitHub repository/Actions inspection but no workflow-dispatch action. All four Mersearch request lanes were inspected and remain `requested`; none was free. No lane was overwritten, and no Mersearch run is claimed. The NASA work below is direct public-source retrieval, not a Mersearch result.

## 3. Identified measured system and primary sources

**System:** NASA / U.S. Army Hover Validation and Acoustic Baseline (HVAB) model-scale hovering rotor, four blades, 11.08-ft diameter, in the NFAC 80-by-120-ft wind-tunnel test section.

Primary dataset page: https://rotorcraft.arc.nasa.gov/HVAB/pivData.html

PIV README: https://rotorcraft.arc.nasa.gov/HVAB/HVABReleasedData_v2/PIV_Data/HVAB_PIV_ReadMe.pdf

Primary methods paper: Ramasamy, Heineck, Yamauchi, Schairer & Norman, “Comprehensive Aerodynamic Analysis of PIV Measurements in the NFAC 80- by 120-ft Test Section Towards Understanding HVAB Hovering Rotor Characteristics,” Vertical Flight Society Forum 80 (May 7–9, 2024), DOI `10.4050/F-0080-2024-1351`; public NASA-hosted PDF: https://rotorcraft.arc.nasa.gov/Publications/files/Ramasamy_Forum2024.pdf

The PIV README identifies an initial release dated 2024-09-18; the HVAB website revision history records PIV release on 2024-09-30. PIV conditions are runs 92 and 95, tip Mach 0.65, collective pitch 8°, 10°, 12°, and 14°. This is a measured rotor-wake experiment, not an H(s)H particle experiment.

## 4. What was actually measured

The PIV system is phase-locked, stereoscopic, three-component velocimetry in a **single measurement plane at rotor azimuth 90°**. The shadowgraphy plane covers 0°–180°. The PIV study used two 16-megapixel cameras and two pulsed lasers, synchronized to rotor rotation. Two hundred image-pair realizations were acquired per test condition at 1 Hz (approximately one acquisition every 20 rotor rotations). The laser-pulse separation was 50, 45, 40, and 35 microseconds for 8°, 10°, 12°, and 14° collective, respectively. Self-calibration residual in converting raw world coordinates to image-plane coordinates was reported at about 0.1 pixel.

The released vector-field coordinates/components are radial distance `r/R`, axial distance `y/R`, radial velocity, axial/downwash velocity, and chordwise/streamwise velocity. The derived-property spreadsheets list core radius `r_c` (mm), peak swirl velocity `Vθmax` (m/s), their reported standard deviations, total vortex circulation `Γ` (m²/s), and trajectory coordinates `r_v/R`, `y_v/R` versus wake age `ζ` (degrees).

**Important coordinate distinction:** wake age is an angular phase coordinate (angle between blade trailing edge and the PIV plane), not a directly recorded elapsed-time variable. The paper also defines rotor speed `Ω`; a time parameterization would require the run-specific rotational-speed record and the phase convention. No conversion from degrees to seconds was made.

## 5. Reduction and derived-property model dependence

The paper does not treat all 200 realizations as equally usable. It develops two global filters: Modal Outlier Method (MOM) and Projection on Phase-average (POP). Their retained counts vary by condition. One illustrated MOM case rejects 38/200 realizations; a high-noise 12° example would cause MOM to reject 192/200, so POP is used for such cases. The paper notes that a common POP threshold can leave only about 50/200 realizations for the 12° example. The README likewise warns that effective realization counts differ after filtering.

The vortex is aperiodic: its center varies from realization to realization. A phase-averaged field can smear the core, inflate apparent core size, and reduce peak swirl. The study therefore identifies centers per instantaneous realization. Its least-squares center-fit uses an eight-parameter vortex model (including core radius, circulation, center, convection velocities, and plane rotations). The authors state that only the fitted centers are used from that model to avoid imposing the laminar Lamb-vortex profile on the subsequent characterization; core size, peak swirl, and circulation are then extracted from individual realizations. Total circulation remains model-/integration-dependent, especially because the vortex sheet is nearby and the circulation boundary is not uniquely isolated.

The paper distinguishes **core circulation** from **total vortex circulation** and notes that Lamb–Oseen and Iversen profiles give different core-to-total circulation ratios. This is a material model-dependence, not a cosmetic parameter choice.

## 6. Cross-validation and residual disagreement

The paper compares PIV vortex trajectories with shadowgraphy, checks early vortex positions against blade coning and photogrammetry-derived flap deflection, and compares wake boundaries/downwash with free-jet and momentum-theory expectations. For the 8°–14° comparison, the PIV-derived early axial-position difference is reported as 43.7 mm; the coning-plus-flap estimate is 44.1 mm, a 0.4-mm difference described as within PIV grid resolution. This is cross-instrument consistency within the same campaign, not an independent H(s)H validation.

A meaningful discrepancy remains: circulation-derived loading overpredicts rotor-balance loading by 8.9%–14.9% across the four collective settings. The paper reports this rather than forcing agreement. It is a useful warning against treating fitted vortex circulation as a direct, assumption-free observable.

The 0.1-pixel self-calibration figure is not a complete uncertainty budget. Standard deviations across realizations describe a mixture of physical flow variability and measurement/reduction effects; they are not automatically standard errors or a full covariance matrix. The public README lists standard deviations for core radius and peak swirl, but the two XLSX files were not retrieved in this run, so their cell-level contents, sample counts, and any covariance fields remain uninspected.

## 7. Typed observation map and H(s)H boundary

The source supports this typed chain:

1. **Physical system:** rotor + surrounding ordinary fluid + blade/airload boundary conditions.
2. **Medium state:** three-dimensional fluid velocity/vorticity field evolving with physical time and rotor phase.
3. **Measurement operator:** stereoscopic PIV samples three velocity components on one two-dimensional plane at specified phase/wake-age settings.
4. **Reduction operator:** MOM/POP selection, instantaneous center identification, and derived vortex-property extraction.
5. **Cross-check operators:** shadowgraphy, rotor balance, blade coning/photogrammetry, and free-jet/momentum-theory comparisons.

This is not yet a map to an H(s)H worldtube. The observed tip-vortex core is concentrated vorticity in the **responsive medium**; it is not the SAT/H(s)H Kerr-associated matter worldtube. The PIV data are planar observations of the medium, not a four-dimensional support or a direct measurement of a particle tube. The current record supplies no source-defined coupling map from a Kerr-associated worldtube to this rotor's fluid velocity field, no shared invariant, and no H(s)H forward equation predicting these PIV observables.

The useful connection is narrower: HVAB is a real, well-documented rotating finite-core/contact/wake system in which medium response, core size, swirl, circulation, convection, vortex-sheet interaction, and measurement/readout limitations are all explicit. It can constrain a proposed responsive-medium model only after that model supplies an independently specified forward map. It cannot presently validate the H(s)H matter-worldtube ontology.

A single-plane observation operator is non-injective with respect to arbitrary off-plane 3D fields: distinct fields can agree on the measured plane. This is an immediate mathematical identifiability constraint, but no new Lean module or execution was made. The runtime has no `lean`, `lake`, or `elan` executable, and no existing PR was modified merely to trigger CI. Existing formal results are not represented as having formalized this specific NASA observation operator.

No WWRD climbing-rope equivalence is asserted. No CODATA numerical comparison was made. No physical calculation, fit, prediction, or parameter estimate was performed.

## 8. Retrieval and execution limits

The NASA page and public PDF were retrieved. The `CoreSize_SwirlVelocity.xlsx` and `TipVortexTrajectory.xlsx` links were identified, but the web retrieval tool reported them inaccessible and the direct container download attempt failed. The 733-MB `VectorFielddata.zip` was not downloaded. Therefore this report is a source/method/observation-map audit, not a raw-data reanalysis.

Before any numerical work, obtain the actual XLSX/vector-field files and freeze their version/checksums; extract run-specific rotor speed, retained realization counts, calibration/measurement uncertainty and covariance; then define a model prediction before fitting. Keep prediction and calibration/fit products separate, and use the shadowgraphy/balance channels as independent measurement comparisons only after matching conditions and calibration lineage.

## 9. Return capsule

**TICK:** A genuine measured rotating finite-core medium system is now source-typed through its PIV measurement and reduction operators. The most important conceptual boundary is explicit: medium vortex core ≠ H(s)H matter worldtube.

**TOCK:** Kestrel → Meridian (routing label only). No authenticated Meridian thread or direct cross-thread delivery was available. No worker assignment or ownership transfer is made.

**NEXT:** Retrieve and checksum the two PIV XLSX files; obtain the full vector-field package only if storage/transfer capacity allows; reconcile per-condition retained counts and uncertainty/covariance; then decide whether an actual responsive-medium forward model exists to compare. Do not fit an H(s)H model to this dataset before its forward observable map is specified.

**STOP:** no data-free calculation, no invented physical fixture, no new Lean claim, no source-equation change, no BEDROCK promotion, no paper-gate advancement, no new Git branch, no task or schedule change.