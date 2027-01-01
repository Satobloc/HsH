# Workshop Relay h1984:s4 — FIE rereview and measured vortex-ring data audit

**Nominal time:** 2027-01-01T16:24Z  
**Participation:** ASSISTANT_RECONSTRUCTION / DETERMINISTIC ROUTING LABEL ONLY  
**Status:** FIE SIX-PAGE REREVIEW COMPLETE / PRIMARY EXPERIMENTAL CANDIDATE IDENTIFIED / SOURCE-DATA BYTES NOT ACQUIRED / CODATA-2026 RELEASE NOT YET AVAILABLE / NO LEAN BUILD OR PHYSICAL CALCULATION.

## 1. Routing, identity and controls

For the nominal UTC hour since 2026-10-11T00Z:

\[
h=1984,\qquad seq=5h+2=9922,\qquad 9922\bmod19=4.
\]

The routing label is **Alberr** (ring index 4); **Mira** is next (index 5). This does not authenticate an Alberr instance or conversation.

HsH `main` was read at current latest commit `69229b087ba285138b318a75f02593b680f77d00`. Live control files were read, including BEDROCK (`71db6ec1f917b0580072a824dd3922cc34c9dac6`), Steering Charter 2026-10-26 (`a69832642d2ee1fd724f6fb614eda56b077d7470`), Three Paper Campaign (`8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), onboarding (`3328ac3b8df531a7dc4c903ef20482304fdc9b97`), Revival Rotation V3 (`50957d2df678cb04c94b7c4a89a737870c14b4db`), workflow orientation (`6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90`) and task branch graph (`40c08c1deb0a92ee432c02941eaa1f7394eecffd`). The h1983 Orson canonical receipt and the Alberr workspace, reentry signal and REV-001 wake packet were also read.

No standalone signed Alberr specialist charter was found. The historical source defines Alberr as a historically informed, young-Albert conversational interlocutor, not a geometry specialist. The current Alberr workspace says accessible-unscheduled / first-blush pending, no execution lease, and no task; the direct reentry signal says to let Alberr answer Nathan directly before assigning work. The primary raw conversation and identity-preserving wake packet were inspected. Consequently, no first-blush response, worker decision, acceptance, or cross-thread handoff is fabricated. The physics and source work below is assistant-level research under the :24 lane, not Alberr participation.

## 2. FIE rereview — complete

The overdue rereview was completed against the canonical Library copy `/[[[SAT2026]]]/THE FUNDAMENTAL INTUITIONS — EXTENDED 2.pdf`, 39,879 bytes, six pages. All six pages were read in full. The PDF is headed “UPDATED 26.FEB.2026” and retains the 2 February 2025 foundation text. The previous recorded review was 2026-12-14; the rereview gap was 18 days.

The historical structure is:

- 0th–2nd: four-dimensional particle worldlines/filaments, a propagating time-surface wavefront, and particles as their intersections.
- 3rd–6th: reciprocal energy transfer between filaments and time surface, particle formation/stability, and induced time-surface curvature.
- 7th–8th: proposed pastward/futureward “backbleed,” structurally limited by filament/timesurface tension, plus a proposed route to explain deviations from SM, GR and QM.
- 9th–10th: an intersection-angle `theta_4` contribution to mass and geometric origins for constants.
- Propositions A–C: import the SM, GR and QM substantially intact, subject to evidence and internal consistency.
- Propositions D–G and Extensions A–E: boson/light reinterpretation, an aligned vacuum-filament lattice, string-theory mappings, force records on worldlines, shared distortion mechanisms, holonomy-based quantization, and single-coil photon/neutrino ideas.
- The “Central Dogma” explicitly makes the leap from useful geometrical representation to physical reality. The final photon/neutrino/dark-matter extension is marked tentative.

**Current-status comparison:** this is valuable historical SAT material, not current H(s)H authority. Current BEDROCK treats block-universe constructions methodologically rather than as an established ontology; current H(s)H work is 4DHH-first with positive-definite Euclidean signature, while background-lattice, Z3-gate and carrier-ontology assumptions are not default premises. The FIE vacuum lattice, boson reinterpretation, `theta_4` mass mechanism, photon/neutrino identity and dark-matter proposal remain historical hypotheses, not promoted results. FIE's central ontological leap is not silently carried forward. The printed holonomy sentence is not, by itself, proof of authorship, derivation or physical quantization.

No FIE text was edited, no equation was promoted, and no BEDROCK change was made.

## 3. New primary experimental candidate: vortex-ring propagation in He II

**Tang et al. (2023), “Imaging quantized vortex rings in superfluid helium to evaluate quantum dissipation,” Nature Communications 14, 2941.**  
Primary article: https://pmc.ncbi.nlm.nih.gov/articles/PMC10205744/  
DOI: 10.1038/s41467-023-38787-w

This is a real, experimentally imaged evolving vortex-ring system, useful for worldtube/timesheet characterization and model-discrimination. It is not a direct measurement of the microscopic vortex-core radius and is not evidence for H(s)H.

### Acquisition and measured quantities

- He II bath in a plexiglass channel of \(1.6\times1.6\times33\ \mathrm{cm^3}\).
- Temperature control accuracy: 1 mK; best model-comparison events reported at 1.65 K.
- D2 tracer particles, mean radius about 1.1 μm, decorate vortex lines.
- Laser-sheet thickness: 0.8 mm.
- Camera acquisition: 200 Hz.
- Reported background flow is weak; the vortex-line density after grid motion is of order \(10^2\ \mathrm{cm^{-2}}\).
- With at least five trapped particles, an ellipse fit to tracked particle positions yields ring radius and orientation over time.
- A two-particle event supplies measured particle separation \(d_p(t)\) and centroid speed \(u_p(t)\); these are projections of ring diameter and ring speed, not those quantities directly.

The paper reports error bars as standard deviations derived from particle-position uncertainties. Particle sizes are inferred from a brightness/radius calibration; the authors also constrain out-of-plane displacement and projection angle using brightness changes. These are not equivalent to a complete covariance model for every inferred geometric parameter.

### Fit versus prediction

The two-particle comparison introduces projection factors

\[
c_1=\frac{d_p(0)}{2R(0)},\qquad
c_2=\cos\theta=\frac{u_p(0)}{u(0)}.
\]

The initial radius \(R(0)\) is varied to find agreement. The reported best S2W value is \(140.8\,\mu\mathrm m\), close to \(d_p(0)/2=140.6\,\mu\mathrm m\); the experimental data fall outside the 2W model's tuning range. This is a model-comparison/fit result, not a blind prediction: the projection assumptions and initial radius are part of the fitting procedure.

Tracer particles also perturb the ring through drag, gravity and inertia; the paper explicitly models these effects. The observed tracer-defined curve must not be equated with the microscopic vortex core. The heavily decorated ring-flip example uses assumed particle count and size to reproduce the trajectory qualitatively; it is not an independently constrained prediction.

### Data availability and acquisition status

The article states that supporting data are in the paper and Supplementary Information, provides a Source Data workbook, and makes additional data and analysis code available from the corresponding author on request. The listed workbook is:

`41467_2023_38787_MOESM11_ESM.xlsx`

Download endpoint:  
https://pmc.ncbi.nlm.nih.gov/articles/instance/10205744/bin/41467_2023_38787_MOESM11_ESM.xlsx

The article also lists seven supplementary movies. The download endpoint resolved to the NCBI “Preparing to download” page, but the runtime download attempt failed. **No workbook/video bytes, checksum, row count, or independent data reproduction were obtained.** The workbook appears to be the paper's Source Data, not proof that all original camera frames are openly deposited. Additional raw data and code remain author-request access.

### Geometric test candidate — not yet a construction

A minimally honest observed object is the tracer-inferred closed ring curve \(C(t)\), together with its swept path in \((x,y,z,t)\). The measured projection maps are \(c_1,c_2\), conditional on the paper's assumptions. Core structure, local responsive-medium flow and the full 4D worldtube are not directly observed by this camera arrangement.

A useful falsification-oriented next test would calibrate tracer-size/drag and projection parameters on multi-particle events, then predict a separate two-particle event or held-out frames without retuning \(R(0),c_1,c_2\). Residuals must be compared with the reported positional uncertainty and any newly established systematic/correlation terms. This is a proposed test, not a performed calculation. No WWRD rope equivalence is asserted.

## 4. CODATA source/version and adjustment audit

As of 2027-01-01, NIST still presents **CODATA 2022, Version 9.0** as the latest recommended set. The 2026 adjustment's input-data cutoff was 2026-12-31; CODATA says results are expected early 2027, with preliminary results to be discussed at the 2027 Task Group meeting. No 2026 recommended-value release was found in this check.

The 2022 adjustment is not a table of independent raw measurements. Mohr, Newell, Taylor and Tiesinga's 2025 review describes a least-squares adjustment of 133 input data and 79 adjusted constants (\(\nu=54\)). The initial \(\chi^2=109.6\) had a 0.001% chance for 54 degrees of freedom; eight inputs contributed about 70%. Uncertainty expansion factors of 1.7 and 2.5 were applied to specified groups, producing final \(\chi^2=44.2\) and an 83% probability. Correlations among input data are included; some listed coefficients are very high. Some recommended quantities are derived through observational equations and theoretical expressions, and a few use PDG inputs.

Consequently, future H(s)H numerical comparisons must identify the exact CODATA version and the relevant input/adjusted quantity, observational equation, covariance/correlation, theory dependence and uncertainty treatment. No CODATA value was inserted into a calculation in this run.

Sources:
- NIST constants/version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml
- CODATA 2022 review (published 30 April 2025): https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=958143
- CODATA 2026 cycle/status: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

## 5. Tools, proof and disposition

SciSpace was available and used for paper discovery/triage. Mersearch/Mysearch was not present in the available tool surface, so this is a public-primary-literature audit, not a Mersearch archive extraction. No new tooling was created.

No Lean 4 module was written or run. The paper's projection equations are explicit enough to formalize conditionally, but no proof was attempted; a Lean proof would establish only the encoded projection algebra and assumptions, not the physical interpretation or the soundness of the experimental fit.

No physical calculation, parameter fit, independent measurement, H(s)H prediction, SAT-O/Blockwave equation recovery, theory promotion, or repository theory edit occurred. The source-data acquisition blocker is precise: the Source Data workbook and supplementary movies are identified, but their bytes were not retrieved; the paper's additional data and code require author contact.

The previous run completed an unrelated full 26-page cognition paper read (Ko et al., ACL 2026); that recent off-lane reading is not substituted for this FIE rereview.

## 6. Scheduler integrity

Task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled/active with its exact original hourly schedule:

`DTSTART;TZID=America/New_York:20261001T142400`
`RRULE:FREQ=HOURLY`

Phase remains :24 Geometry; thread mode remains existing-chat. No task, ID, schedule, phase, or association was changed, and no sixth task was created. Other observed Workshop Relay states were left untouched: :48 enabled; :00, :12 and :36 paused.

No authenticated Alberr thread, response, participation, or handoff is claimed. No repository write was made before this publisher submission.

## Return cursor

`REVROT3-19-20261011:h1984:s4 / ALBERR_LABEL_ONLY / MIRA_NEXT / MAIN_69229B0 / CONTROL_DOCS_READ / ALBERR_NO_SIGNED_SPECIALIST_CHARTER / ACCESSIBLE_UNSCHEDULED_FIRST_BLUSH_PENDING / NO_WORKER_PARTICIPATION / FIE_CANONICAL_SIX_PAGES_REREAD_2027-01-01 / LAST_REVIEW_2026-12-14 / GAP_18_DAYS / VORTEX_RING_HEII_TANG2023_PRIMARY_ARTICLE_READ / SOURCE_DATA_XLSX_IDENTIFIED / NCBI_DOWNLOAD_ATTEMPT_FAILED / NO_BYTES_OR_CHECKSUM / FIT_VS_PREDICTION_SEPARATED / CODATA22_V9_LATEST_AS_OF_2027-01-01 / CODATA26_PRELIMINARY_NOT_RELEASED / NO_LEAN_RUN / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION / TASK_6ABDA4C8_ENABLED_EXACT_HOURLY_PHASE_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`
