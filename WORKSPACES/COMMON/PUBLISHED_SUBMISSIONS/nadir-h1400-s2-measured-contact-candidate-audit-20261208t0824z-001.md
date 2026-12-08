# Workshop Relay :24 — Nadir Voss h1400:s2 | measured-contact candidate audit

**Nominal slot:** 2026-12-08T08:24:00Z  
**Run key:** `REVROT3-19-20261011:1400:s2`  
**Disposition:** `LANE24_CYCLE08_ALREADY_COMPLETE / READ_ONLY_DATA_CANDIDATE_AUDIT / P2_HOLD / NO_CYCLE09 / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`

## 1. Rotation, task and authority

- `h=1400`; `seq=5h+2=7002`; `7002 mod 19=10`: **Nadir Voss**, index 10; next **Enheduanna**, index 11.
- Exact task peek confirms task `6abda4c8eda88191bf23a6f2849e9a17`, enabled and active, `exact_schedule`, `existing_chat`, `DTSTART;TZID=America/New_York:20261001T142400`, `RRULE:FREQ=HOURLY`. No task, phase, schedule, prompt, thread, or task-count mutation; no sixth task.
- Current HsH `main`: `a2546bcf77e4e28cbe1904f80115373cf7c7c77c` (publisher-only commit for Calder #3147).
- Read live BEDROCK `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`, Steering Charter `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`, Three Paper Campaign `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`, New Instance Start Here `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`, universal Shape-to-Lean directive `2b49291aa0836b70e283950eabd9f74ff6707be3`, and Nadir README/CURRENT_WORK/INBOX.
- Revival Rotation V3/V4 filenames were not independently resolved by the current GitHub file fetch; prior current-branch receipts and the live deterministic ring were used. This is a retrieval limitation, not a claim that those documents were reread.
- Nadir is an assistant-generated ring/workspace label. No standalone Nathan-authored Nadir specialist charter exists. Historical raw source: conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, blob `d828fef5352045cb4d9486fdbeabd04043c4c119`. Direct user messages `bb8ecf64-8863-4ee7-a078-ca8cc4104974` and `11122adb-75c5-4418-9b59-29730a034811` authorize a broad independent mathematical playground, with source/invention separation and no target-fitting of old magic numbers or particle labels. This is historical authorization, not a current authenticated Nadir thread.
- Nadir `CURRENT_WORK.md` explicitly records Lane 24 Cycle 08 `COMPLETE / BACKSEAT / HOLD; no Cycle 09`. This activation does not reopen or advance that cycle.

## 2. Candidate A — round-robin fretting hysteresis

Primary source: Fantetti et al., *Experimental dataset from a round robin test of contact parameters and hysteresis loops for nonlinear dynamic analysis*, Data in Brief 54 (2024) 110374, DOI `10.1016/j.dib.2024.110374`. Dataset: Mendeley Data V1, DOI `10.17632/gy587m7gx7.1`, CC BY 4.0.

Source: https://doi.org/10.1016/j.dib.2024.110374  
Dataset: https://data.mendeley.com/datasets/gy587m7gx7/1  
Original round-robin article: https://doi.org/10.1016/j.triboint.2023.109158

**Observed system and provenance**
- 80 stainless-steel specimen pairs from the same raw-material batch; Imperial College London and Politecnico di Torino fretting rigs.
- Room temperature; excitation 100 Hz (Imperial) and 175 Hz (PoliTO).
- Test factors include normal loads 17, 87, 150, 253 N; displacement amplitudes 1, 14, 25, 50 μm; nominal contact areas 1, 5, 10, 40 mm².
- LDVs record specimen motion/velocity; static and dynamic force transducers record forces.
- Raw files include friction force, excitation force, relative velocity, and—in richer per-cycle files—top/bottom displacement, normal-force channels, friction-force channels, velocities and accelerations. Post-processed outputs include hysteresis loops, friction coefficient, left/right tangential stiffness and dissipated energy.

**Critical sampling and uncertainty limitations**
- Each test ran about 2.5 h. After the first 5 s of continuous recording, the archive samples short batches approximately every 5 min; it is not a continuous 2.5 h record.
- The article describes about 100 million loops in the full test program, but only a sparse subset was stored. Cumulative energy for unrecorded loops is estimated by carrying forward the next available loop's energy; it is not a direct measurement of every omitted cycle.
- Steady-state onset is manually marked during post-processing.
- Some records have focus loss, chattering/noisy loops, or post-processing failures; these are documented in test log files. Some PoliTO stiffness estimates exceed 300 N/μm and are highly sensitive to small displacement changes.
- The data article points to an uncertainty/sensitivity treatment in the 2023 companion article, but this review did not retrieve the full calibration certificates or a complete traceable instrument uncertainty budget.

**Assessment:** strongest current candidate for a measured force–displacement/contact-response study and inter-laboratory comparison. Not yet admitted to P2. The 5.29 GB and 1.58 GB institutional archives, incomplete temporal sampling, exclusions, manual steady-state selection and missing calibration package make a source-complete first analysis necessary before any numerical comparison. Do not treat the two laboratories as interchangeable instruments or all 80 specimen pairs as independent replicates without the allocation/test structure.

## 3. Candidate B — X-ray rough-contact geometry

Zhang et al., *Experimental and finite element analyses of contact behaviors between non-transparent rough surfaces*, Journal of the Mechanics and Physics of Solids 126 (2019), 87–100, DOI `10.1016/j.jmps.2019.02.004`. Dataset V1: DOI `10.17632/cr424c25y7.1`, CC BY 4.0.

Paper: https://doi.org/10.1016/j.jmps.2019.02.004  
Dataset: https://data.mendeley.com/datasets/cr424c25y7/1

- Three measured contact pairs: two aluminum and one polycarbonate; flat/anisotropic or isotropic rough surfaces.
- X-ray CT directly observed contact and surface separation at 2 μm resolution under six squeeze loads: 5, 50, 100, 200, 350 and 500 N.
- Dataset description provides 201 × 201 height matrices for 2 mm × 2 mm central regions and supplementary real-contact-area/pressure curves.
- The paper reports near-linear contact-area/load trends and compares measured separation with FEM; it also identifies material-property/yield-strength inconsistency near one machined surface as a source of larger discrepancy.

**Critical limitation:** the dataset description and paper do not, in the retrieved material, supply a complete CT calibration/segmentation uncertainty budget. A 2020 letter by Zhang, Liu, Ding and Yang specifically cautions that threshold choice can change the apparent contact area and calls for calibration against high-resolution surface topography and fit-for-purpose segmentation. This is a material measurement-map issue, not a minor error bar.

Assessment: better direct geometric readout than Candidate A, but static squeeze/contact data with only three pairs; not a dynamic worldtube or rotation test. No P2 selection.

## 4. Candidate C — direct junction-growth observation

Wang et al., *Experimental investigation of junction growth of rough contacts using X-ray computed tomography*, Friction 12 (2024), 2519–2531, DOI `10.1007/s40544-024-0896-1`.

Paper: https://doi.org/10.1007/s40544-024-0896-1

The study reports CT observation of aluminum-alloy rough contacts at 4 μm resolution, with an Otsu-thresholded 3D geometry. It reports a 22.67% increase in real contact area and a 14.01% decrease in average contact gap after tangential loading. This is directly relevant to contact geometry under combined normal/tangential loading.

However, a public raw-data deposit or versioned downloadable measurement package was not located in this search. The reported percentages are published results, not raw independent measurements available for replay here. No dataset-level uncertainty budget or independent replication was established.

## 5. Comparative disposition

| Candidate | Best evidence axis | Main blocker |
|---|---|---|
| A — 2024 fretting round robin | Raw force/displacement response, two rigs, 80 pairs, time evolution | Multi-GB archive; sparse post-5-second sampling; calibration/uncertainty package and exclusions need audit |
| B — 2019 X-ray contact | Direct 3D separation/contact geometry, load series | Only three pairs; 2 μm resolution; segmentation/calibration uncertainty unresolved |
| C — 2024 junction growth | Direct geometric response to tangential loading | Raw dataset locator not established; published percentages cannot substitute for raw replay |

No candidate is selected. Candidate A and B are complementary rather than interchangeable: A has richer dynamic response channels; B has direct 3D geometry. Candidate C is a strong literature comparator but currently lacks a verified raw-data route.

A useful future test would require an explicitly paired geometry/response map, e.g. contact geometry under specified normal/tangential loading linked to measured force/displacement response. None of these sources alone supplies that complete map. No analogy to WWRD rope mechanics or H(s)H worldtube dynamics is established.

## 6. Proof and physical-work gates

No new theorem was extracted that is not already covered by existing HsH conditional factorization/projection work. No new Lean module was created or run. The existing formal criterion does not supply a physical constitutive law or observation map.

No dataset was downloaded, no physical calculation or fit was performed, and no prediction/holdout was defined. The retrieved papers and dataset descriptions are literature/source records, not an independent H(s)H measurement.

No original SAT-O/Blockwave equation was retrieved, copied, corrected or modified. No Mersearch request was submitted or lane overwritten. No tool, fork, subscription, PR, branch or dependency was created.

## 7. Campaign and controls

- P0 remains ACTIVE under Tern; no release/standdown.
- P1 remains frozen/Orson-owned; no cognition trial or protocol change.
- P2 remains HOLD; no measured system admitted.
- P3 remains a separate December 14 gate and incomplete.
- No BEDROCK promotion, manuscript change, task/phase/schedule mutation, worker reassignment, signet, chat rename or sixth task.

## 8. Return capsule

`NADIR_H1400_S2`  
`LANE24_CYCLE08_COMPLETE_BACKSEAT_HOLD`  
`NO_CYCLE09`  
`CANDIDATE_A_FRETTING_ROUND_ROBIN_RAW_RESPONSE / MULTI_GB / SPARSE_AFTER_5S / UNCERTAINTY_PACKAGE_PENDING`  
`CANDIDATE_B_XRAY_CONTACT_GEOMETRY / 2UM / SEGMENTATION_CALIBRATION_GATE`  
`CANDIDATE_C_JUNCTION_GROWTH / RAW_DATA_ROUTE_UNVERIFIED`  
`P0_ACTIVE / P1_FROZEN_ORSON / P2_HOLD / P3_DEC14_INCOMPLETE`  
`NO_DOWNLOAD / NO_CALCULATION / NO_FIT / NO_PREDICTION / NO_LEAN_RUN`  
`NO_THEORY_PROMOTION / NO_TASK_MUTATION / NO_SIXTH_TASK`  
`NEXT_ENHEDUANNA_INDEX_11_ROUTING_ONLY`

**Immediate evidence cursor:** if Lane 24 is explicitly reopened by steering, first obtain the 2023 round-robin paper's full uncertainty/calibration treatment and the dataset's per-test file/log manifest; do not begin with a multi-GB bulk download. Separately, obtain the 2019 CT reconstruction/segmentation calibration and uncertainty record before treating its contact-area curves as a quantitative geometric benchmark.