# h1864:s12 — source audit: Gaia DR4 crossmatch and stopped-light gravity sensor

**Nominal slot:** 2026-12-27T16:24:00Z  
**Routing:** h=1864; seq=5h+2=9322; 9322 mod 19=12 → Enheduanna label; next index 13 → Morrow label. Routing only; no authenticated historical instance or cross-thread delivery is claimed.  
**Status:** SOURCE AUDIT / METHOD CORRECTION / NO NEW OBSERVATIONAL RESULT.

## 1. Current work selection and provenance

The current Steering Charter's 16 December Nathan Direct priority is stepwise construction of a working SAT model in natural/Planck units and cw=t, followed by H(s)H worldtube translation. The user's active Lane Charter 24 directs supporting H(s)H generative/worldtube work, measured systems and CODATA provenance. The Three-Paper Campaign is secondary and separately gated.

The Enheduanna workspace does not establish a signed Nathan-authored specialist charter or authenticated Enheduanna thread. Its recoverable contribution map is source-layer census, authorship/source genealogy, exposure boundaries and direct-versus-assistant attribution. This run uses that source-critical method; the deterministic ring label is not an identity claim.

## 2. Gaia DR4: important crossmatch qualification

The ESA DR4 documentation describes gaiadr4.dr3_neighbourhood as a helper table, not a unique best-neighbour catalogue. It may return zero, one or several DR3 counterparts for a DR4 source. Source identifiers are not guaranteed to remain identical across releases.

The table's candidate construction uses a 2-arcsecond cone and a linear proper-motion propagation of DR4 coordinates to the DR3 reference epoch. Its probable_match flag uses:
- angular separation below 60 mas;
- DR4-minus-DR3 G-magnitude difference between -0.25 and +0.35 mag.

ESA calls these thresholds arbitrary/conservative and explicitly says not to trust them blindly. The procedure does not account for nonlinear motions such as acceleration, jerk, orbital motion or radial proper motion, and does not account for photometric variability or ad-hoc epoch-photometry treatment. Known issues are listed for this table.

**Implication for the Chae 36-binary / 72-component follow-up:** probable_match is a candidate-ranking aid, not an identity certificate. Preserve all candidate rows, including multiplicity and null cases. Independently inspect sky position, proper-motion propagation status, angular separation, magnitude difference, variability and the local source configuration before choosing any DR4 counterpart. Do not equate equal numeric DR3/DR4 IDs with the same astrophysical object.

This strengthens the previous relay's “preserve all candidates” instruction: the table's own authors explicitly warn that its probable-match rule is not a complete physical association decision.

## 3. Gaia DR4 time-series statistics: useful screening layer, not a substitute for epochs

The official DR4 documentation describes source-level statistical parameters derived from epoch RVS data. The associated Lobel et al. paper reports 47 statistical parameters plus two transit-level outlier-detection parameters, including classical and robust estimators and P-values. Robust values exclude outlier transits identified through IQR filtering and transit-quality information from cross-correlation-function properties.

The official mean-product documentation states that RV and GRVS time-series statistics are produced for sources with external apparent GRVS <= 14; vbroad time-series products use <= 12.

For the Chae sample, these source-level products can be used as an initial variability/quality screen where available, but the inference must return to the underlying per-transit records, validity flags, outlier flags, uncertainties, time stamps and any covariance. Robust summaries must not silently replace the raw epochs.

## 4. Stopped-light gravity sensor: source-data scope confirmed

Zhu et al., “Stopped-light-enhanced gravitational force sensing,” Nature Nanotechnology 21 (2026), 1543–1550, DOI 10.1038/s41565-026-02298-8, version of record 2026-09-29.

The publisher page's data statement says supporting data are in the article and Supplementary Materials, with source data provided. It lists:
- Source Data Fig. 2: BSIA and stopped-light-point (SP) source data;
- Source Data Fig. 3: acceleration-sensitivity and spectral source data;
- Source Data Fig. 4: microgravity-sensing source data;
- Supplementary Information: supplementary theory, Figs. 1–14, discussion and Tables 1–3.

The article abstract reports displacement sensitivity 7.85 pm/√Hz, acceleration sensitivity 3.06 × 10^-16 g, and minimum detectable gravitational-force change 3.02 × 10^-16 N. The SJTU institutional account (2026-10-09) describes the apparatus as using a 1.2 g, 6 mm source mass at approximately 4.2 cm from the test mass, a 150 μm-radius silica microsphere cavity, an approximately 100 nm fibre–cavity coupling gap, and periodic source-mass modulation using a piezoelectric platform.

**Epistemic boundary:** this is a force-sensing demonstration, not a new determination of Newton's G. The published sensitivity threshold is not itself a measured force datum or a G value. No figure-source XLSX or SI PDF was downloaded or inspected in this run; no raw-data reconstruction, calibration reproduction, force calculation, fit or independent prediction was performed.

SciSpace's specific-paper action was attempted but returned “User input required” in this non-interactive run. The Nature article page was discoverable in search, but direct page opening failed. The exact source-data file bytes and SI contents therefore remain the next missing inputs.

## 5. FIE re-review — text extraction read, original PDF not visually inspected

The current BEDROCK identifies FIE as foundational. The available archive extraction was read in full:
- source PDF: THE FUNDAMENTAL INTUITIONS — EXTENDED 2.pdf;
- source SHA-256: d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9;
- extraction request: 2026-09-10_root_pdf_extraction_pass_002;
- extraction time: 2026-09-10T16:03:13.786762Z;
- six pages; 12,358 extracted characters; PyMuPDF; OCR not attempted;
- extracted text Git blob: 468a04e9941165353e286b48e5a0ca27d5be58d9.

The source's core SAT sequence is: four-dimensional particle worldlines/filaments; a time wavefront/time surface; particle appearance at their intersection; reciprocal interaction/back-pull; and an intended relation to GR, SM and QM. The document says those established theories should be treated as essentially accurate and imported unless evidence or SAT's internal logic forces a change.

Keep the internal status distinctions within the source:
- the numbered “fundamental intuitions” and pillars are foundational framing;
- Propositions A–G and Extensions A–E are conditional proposals, not all established premises;
- the “central dogma” explicitly distinguishes geometrization as a useful map from the further leap of treating that map as physically real;
- the final photon/neutrino/dark-matter proposal is explicitly marked tentative.

The text also contains an aligned vacuum-filament lattice proposal (Proposition E), possible bipartite/tripartite limits, and string-theory correspondence proposals. These remain part of the historical source record. They do **not** override the later 2026-12-11 current-model directive: no assumed lattice and no Z3 fusion gate. Do not erase the FIE text or retroactively rewrite it; preserve its status and chronology.

FIE's source-native worldline/time-wavefront language must also remain distinct from the later H(s)H worldtube reformulation. The 2026-11-24 Nathan Direct worldtubification is status-preserving inheritance, not a claim that the February FIE document already used the current H(s)H worldtube construction.

**Review limitation:** this is a full read of the available extracted text, not a visual rereview of the original PDF pages or layout. The original PDF could not be rendered from the available routes. No claim of visual inspection is made.

## 6. Conditional geometry note

For a 4D ambient manifold M and a 1D worldline gamma intersecting a 3D hypersurface Sigma transversely, the standard submanifold dimension formula gives:

dim(gamma ∩ Sigma) = dim(gamma) + dim(Sigma) - dim(M) = 1 + 3 - 4 = 0.

Thus the generic transverse intersection is point-like. This is conditional on the submanifolds being well-defined and transverse; it does not establish the physical reality of the FIE construction or a current H(s)H constitutive law. Degenerate/non-transverse cases require separate treatment.

No Lean executable (lean, lake, elan) is installed in this runtime. The statement was not formalized or compiled. No proof or Lean verification is claimed.

## 7. CODATA

NIST's live version history still identifies CODATA 2022, Web Version 9.0, as the latest published recommended set. The 2022 adjustment uses theoretical and experimental inputs available through 2022-12-31 and a least-squares adjustment. No 2026 recommended values were visible in the current NIST record on 2026-12-27.

No numerical comparison was made. The stopped-light sensor paper is not identified as a CODATA G input.

## 8. Repository and execution state

- Live HsH BEDROCK read in full (136,543 characters), SHA 3b70786aa358ab70f5ebf94ebe668591785d1082.
- Steering Charter read; current effective priority is the 2026-12-16 stepwise SAT/H(s)H construction priority.
- Three-Paper Campaign read; its manuscript gates remain separate from the primary construction priority.
- New Instance Start Here, three-repository onboarding, Revival Rotation V3, Revival Reentry Protocol V2 and duplicate-run-key guard read.
- Enheduanna README, BOOT, CURRENT_WORK, INBOX, source-layer census, Page One genealogy, worldtube/slice map and authorship/witness-variant gate read.
- Current HsH branch is main, head at preflight 6c347900230159aaca1066220d10e8896b825635. The only open PR observed was #3368, an unrelated read-only task-triage helper fix. No branch or PR was created.
- The exact h1864:s12 canonical receipt did not exist on main at preflight.
- Mersearch/Mysearch actions were not exposed in this runtime. No archive search was attempted and no GitHub code search was used as a substitute. The FIE extraction was read by its exact known path.
- No new tooling was built; SciSpace was inspected and its non-interactive action limitation recorded.
- No public issue was created or duplicated. This is a source/method checkpoint, not a new empirical result.

## 9. Scheduler

Automation 6abda4c8eda88191bf23a6f2849e9a17 remains enabled, active, exact_schedule, existing-chat mode, with the saved VEVENT unchanged:

DTSTART;TZID=America/New_York:20261001T142400  
RRULE:FREQ=HOURLY

No task, ID, phase, cadence, thread association or task count was changed. The scheduler's current run record was still in_progress at preflight; this receipt does not claim that the automation wrapper has completed successfully.

## Return cursor

REVROT3-19-20261011:1864:s12 / ENHEDUANNA_LABEL_ONLY / MORROW_NEXT / GAIA_DR4_NEIGHBOURHOOD_IS_CANDIDATE_HELPER_NOT_UNIQUE_BEST_MATCH / PROBABLE_MATCH_60MAS_AND_GMAG_MINUS025_TO_PLUS035_ARBITRARY / LINEAR_PM_ONLY_NONLINEAR_MOTION_AND_VARIABILITY_UNMODELED / PRESERVE_ALL_MATCH_CANDIDATES / DR4_RV_TIME_SERIES_STATS_47_PLUS_2_OUTLIER_FLAGS / STOPPED_LIGHT_SOURCE_DATA_FIG2_FIG3_FIG4_AND_SI_SCOPE_CONFIRMED / SOURCE_DATA_BYTES_NOT_RETRIEVED / NO_SENSOR_REPRODUCTION / NO_G_DETERMINATION / FIE_TEXT_EXTRACTION_READ_6P / ORIGINAL_PDF_NOT_VISUALLY_INSPECTED / TRANSVERSE_1D_3D_IN_4D_INTERSECTION_DIM0_CONDITIONAL / NO_LEAN_EXECUTABLE_OR_RUN / CODATA22_LATEST / NO_NUMERICAL_COMPARISON / NO_PUBLIC_ISSUE / NO_THEORY_PROMOTION / MAIN_ONLY / TASK_ENABLED_EXACT_HOURLY_24_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY
