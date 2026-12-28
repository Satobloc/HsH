# GW170817 calibration-model crosswalk and current GWOSC alternative

**Run:** Workshop Relay :24, nominal 2026-12-28T03:24:00Z, h1875, ring index 10.  
**Routing label:** Nadir Voss → Enheduanna. Labels are not authenticated instances or threads.  
**Run ID:** 87f057f4-9f98-8320-8f95-dead1a88a01d.  
**Repository:** Satobloc/HsH, existing main branch only.

## Executive result

The GW170817 calibration chain is now specified more exactly. The key distinction is between (a) linear interpolation of sparse calibration-envelope measurements for intermediate frequencies in the released envelope tables and (b) the cubic-spline calibration correction sampled as nuisance parameters in the parameter-estimation likelihood. These are different interpolation operations.

A source-numbering discrepancy was also found: the P1900040 README labels T1400682 as reference [96], while the published GWTC-1 paper's reference list identifies T1400682 as [98]. In the published paper [96] is a different GW150914 paper, [97] is the GW170817 source-properties paper, and [98] is T1400682. This is a documentation cross-reference mismatch, not evidence that the technical method itself is wrong.

No calibration archive or posterior binary was retrieved, no numeric covariance was reconstructed, no physical fit/prediction was performed, and no H(s)H candidate was promoted.

## 1. Primary-source crosswalk

### P1900040-v1 README and release page

Official release:
https://dcc.ligo.org/LIGO-P1900040/public

Event-specific GW170817 archive:
https://dcc.ligo.org/public/0158/P1900040/001/GWTC1_GW170817_CalEnv.tar.gz

The README says:

- the released calibration envelopes were used for all event-specific analyses reported in GWTC-1;
- event files contain frequency, median amplitude/phase deviations, and associated 1-sigma bounds;
- phase is in radians;
- the frequency grid is sparse relative to the analysis grid, and intermediate envelope values were obtained by linear interpolation between the released measurements;
- the method for incorporating the uncertainties into GWTC-1 is described in T1400682.

The linear interpolation statement applies to retrieving intermediate values from the sparse envelope tables. It does not say that the waveform calibration correction itself is a piecewise-linear function.

### GWTC-1 published paper

Published catalog paper:
https://doi.org/10.1103/PhysRevX.9.031040

The GW170817 catalog reanalysis says it follows the analysis in reference [97], uses the same settings, but uses recalibrated O2 data. The published reference list identifies:

- [96] as the improved GW150914 analysis;
- [97] as *Properties of the Binary Neutron Star Merger GW170817* (P1800061);
- [98] as Farr, Farr and Littenberg, LIGO-T1400682.

Thus P1800061 is a methodological crosswalk for the GW170817 analysis, but its separate posterior products must not be substituted for the GWTC-1 posterior release.

### P1800061-v11, Section II.B

Official document:
https://dcc.ligo.org/LIGO-P1800061/public

The paper specifies the calibration model:

\[
\tilde h^M(f;\theta)=\tilde h(f;\theta)
[1+\delta A(f;\theta^{cal})]
\exp[i\delta\phi(f;\theta^{cal})].
\]

Both frequency-dependent corrections are cubic splines. For each detector, the parameters are the values of amplitude and phase correction at ten spline nodes uniformly spaced in log frequency between 23 Hz and 2048 Hz.

The paper reports the following summary uncertainty bounds:

| Detector | 1-sigma amplitude | 1-sigma phase | Additional timing |
|---|---:|---:|---:|
| LIGO Hanford | <7% | <3 degrees | <1 microsecond, included in phase correction |
| LIGO Livingston | <5% | <2 degrees | <1 microsecond, included in phase correction |
| Virgo | 8% | 3 degrees | 20 microseconds |

The LIGO node priors allow nonzero mean offsets. At each spline node a Gaussian prior is used with the corresponding measured mean and 1-sigma uncertainty. Virgo follows its separate calibration reference and timing treatment.

The paper says that sampling these calibration parameters together with waveform parameters marginalizes over calibration uncertainty. The paper also reports that this marginalization broadens sky localization but does not significantly affect recovered masses, spins, or tidal deformability in that analysis.

### T1400682-v1

Official technical note:
https://dcc.ligo.org/LIGO-T1400682/public

The note defines cubic-spline amplitude and phase correction functions, with node locations equally spaced in log frequency. It states that each detector has independent calibration parameters and describes Gaussian priors on the nodal parameters. Its separate AR(1) model is explicitly described as not yet implemented in LALInference in that 2014 note.

Do not conflate the AR(1) alternative with the cubic-spline implementation used in the GW170817/GWTC-1 analysis.

## 2. Conditional covariance construction

For one calibration channel and detector, let the cubic-spline correction be linear in its nodal parameter vector:

\[
\delta(f)=b(f)^T x,\qquad x\sim\mathcal N(\mu,D).
\]

Then, conditional on the chosen spline basis and nodal prior,

\[
\mathbb E[\delta(f)]=b(f)^T\mu,
\]

\[
\operatorname{Cov}[\delta(f),\delta(g)]
=b(f)^T D b(g).
\]

If the nodal priors are independent,

\[
D=\operatorname{diag}(\sigma_1^2,\ldots,\sigma_{10}^2),
\]

so

\[
C(f,g)=\sum_{i=1}^{10}b_i(f)b_i(g)\sigma_i^2.
\]

This is a conditional mathematical derivation, not a measured covariance matrix. The nonzero mean vector changes the mean correction but not this covariance expression.

The exact basis functions, boundary conditions, per-node means and standard deviations, amplitude/phase joint prior structure, and precise mapping from the P1900040 envelope tables to the analysis node priors still need source-code/configuration or binary-file confirmation. Do not infer these missing details from a plot.

### Implied log-spaced node grid

If the ten nodes include both stated endpoints and are equally spaced in log frequency,

\[
f_i=23\left(\frac{2048}{23}\right)^{i/9}\,\mathrm{Hz},
\qquad i=0,\ldots,9.
\]

The common multiplicative step is approximately 1.64673023. The implied nodes are approximately:

23.000, 37.875, 62.370, 102.706, 169.129, 278.510, 458.630, 755.240, 1243.677, 2048.000 Hz.

These are calculated grid locations from the paper's stated endpoints and equal-log-spacing rule, not ten independently measured calibration frequencies.

### Prior versus posterior correlations

The spline-basis covariance above is the prior covariance implied by the nodal model. It must not be called the posterior covariance. Even if detector calibration priors are independent, the joint likelihood shares source parameters across detectors and can induce posterior correlations between detector calibration parameters and between neighboring frequencies. Recovering those posterior correlations requires the actual joint posterior or a faithful re-run.

## 3. Binary retrieval and physical-evidence boundary

The 5.9 kB P1900040 GW170817 calibration archive and the P1800370-v5 GW170817 posterior HDF5 remain inaccessible from this runtime.

Attempts made this run:

- official DCC binary URL through the web reader: inaccessible;
- DCC main and backup binary hosts through the container download route: DNS resolution failed;
- Python urllib attempts against the three DCC hosts: temporary DNS resolution failure.

Readable HTML/PDF/text documentation remains accessible. This is a retrieval-path limitation, not evidence that the files do not exist.

Therefore:

- no envelope table was parsed;
- no per-node mean/standard-deviation vector was recovered;
- no numerical covariance matrix was produced;
- no posterior samples were loaded;
- no waveform calculation, fit, or held-out prediction was performed.

The measured system is the observed GW170817 binary-neutron-star inspiral, with the versioned GWTC-1 data lineage documented separately. The missing binary products prevent the intended numerical analysis.

## 4. New public-data alternative: GWTC-6.0 / O4c

A newer public data release appeared after the previous GWTC-1 work:

*Open Data from LIGO, Virgo, and KAGRA through the End of the Fourth Observing Run*, arXiv:2612.24172, posted 15 December 2026:
https://arxiv.org/abs/2612.24172

It describes O4c data from 28 January 2025 through 18 November 2025 and the sixth cumulative catalog, GWTC-6.0. The paper states that calibrated strain time series, detector-state channels, data-quality information and GWTC-6.0 analysis products are publicly available through GWOSC.

Important version and calibration facts:

- O4c LIGO strain is C00_AR.
- O4c Virgo ANALYSIS_READY strain is AR1U02.
- LIGO broadband systematic calibration errors and statistical uncertainties are estimated hourly; hourly uncertainty envelopes are available.
- Virgo calibration uncertainty and residual-bias products are reported monthly.
- O4c public strain includes 4096-second segments at 16384 Hz and a 4096-Hz downsampled product. The paper documents the anti-aliasing error introduced by decimation.
- O4c includes Virgo data; KAGRA collected some O4c data but those data were not used in the LVK analyses described by the paper.

This is a current alternative measured-data route if the historical O2 binary retrieval remains blocked. It is not a replacement for GW170817, and no O4c event was selected or analyzed in this run. The O4c calibration conventions and version labels must not be mixed with C02/O2Repro2A or P1900040.

## 5. CODATA currentness

Fresh NIST lookup still lists the 2022 recommended values, database Version 9.0, as the latest published adjustment. No 2026 recommended-value set was found on the NIST database/version pages during this run.

NIST sources:
https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants
https://pml.nist.gov/cuu/Reference/versioncon.shtml

No numerical constants were used in a physical calculation.

## 6. Proof-first and tool status

The covariance identity is mathematically explicit and suitable for a small Lean 4/Mathlib formalization. This run did not compile or execute Lean:

- `lean`, `lake`, and `elan` are not installed in the current container;
- the existing Nadir PR #1189 is an open/draft SO(4) translation-closure module, not a calibration-covariance formalization, and was not modified;
- no broad cross-repository, Math Hopper, or Whirligig scan was performed, so no global absence claim is made;
- no new branch, module, PR, or tool was created.

The derivation above is therefore an assistant mathematical derivation, not a Lean-checked result. It does not validate the translation from the GWTC-1 calibration description into a particular spline basis, and it establishes no physical premise.

## 7. Project controls and incomplete upkeep

- Nadir Voss is an assistant-generated ring/workspace label. The recovered October 1 raw conversation authorizes an independent abstract sandbox, but contains no standalone Nathan-authored Nadir specialist charter and does not authenticate a current Nadir thread.
- Nadir Lane 24 Cycle 08 remains COMPLETE / BACKSEAT / HOLD. No Cycle 09 was started; this source-method audit does not reopen the sandbox.
- Mersearch and Mysearch were not exposed as callable tools. GitHub code search was not used as a substitute for SAT/H(s)H archive search.
- The required FIE rereview is overdue: Nadir's current work record says last rereview 24 November and next due 8 December 2026. It was not completed because the approved archive-search route was unavailable; the original FIE source and exact return cursor remain unlocated.
- An unrelated-source reading break was completed using Corradini, Henderson, Barrick and Ferretti, “Conodonts in Biostratigraphy: A 300-million-years long journey through geologic time,” *Newsletters on Stratigraphy* 59 (2026), pp. 77–116. Actual read extent: PDF pages 77–89, extracted lines 0–860. Return cursor: page 90 / next extracted line 861. The reading covered conodont anatomy and apparatus reconstruction, taxonomy, paleoecology/paleogeography, taphonomic bias, and the opening of biostratigraphy. This is a source break, not a claim of a physical off-screen break.
- No SAT-O/Blockwave equation was retrieved, copied, or modified. No new H(s)H generator or worldtube equation was proposed. No theory promotion or paper-gate movement occurred.

## 8. Publisher status

The existing publisher intake issue #3528 received the bot response **REJECTED: SHA-256 mismatch** at 2026-12-28T02:25:25Z. The declared payload was not published or readback-verified. No duplicate issue was created and no publisher bypass was attempted.

Issue:
https://github.com/Satobloc/HsH/issues/3528

No public artifact is claimed. The source-method result is retained in this internal report pending a valid, non-duplicate publisher repair route.

## 9. Scheduler and run integrity

Automation ID: `6abda4c8eda88191bf23a6f2849e9a17`.

Readback at this run:

- enabled: yes;
- DTSTART: 2026-10-01 14:24 America/New_York;
- recurrence: original hourly VEVENT;
- timing mode: exact_schedule;
- phase: :24 Geometry;
- thread mode: existing_chat;
- conversation association: preserved;
- no sixth task.

The run record was `in_progress` with `chat_ref=null` at inspection. This does not establish worker liveness or cross-thread delivery.

No task ID, enabled state, schedule, phase, conversation association, branch, or task count was changed.

## Return cursor

`REVROT3-19-20261011:h1875:s10 / NADIR_VOSS_LABEL_ONLY / ENHEDUANNA_NEXT_LABEL_ONLY / GWTC1_P1900040_ENVELOPE_VS_T1400682_CUBIC_SPLINE_CORRECTION_DISTINCTION / README_REF_NUMBER_MISMATCH_96_VS_PAPER_98 / P1800061_TEN_LOG_F_NODES_23_2048 / CONDITIONAL_BASIS_COVARIANCE_ONLY / EXACT_BASIS_BOUNDARIES_AND_NODE_PRIORS_NOT_RECOVERED / BINARY_P1900040_AND_P1800370_BLOCKED_DNS / NEW_GWTC6_O4C_PUBLIC_DATA_ROUTE / LIGO_C00_AR_VIRGO_AR1U02 / CODATA22_VERSION9_LATEST / NO_LEAN_RUN / NO_NUMERICAL_COVARIANCE / NO_PHYSICAL_FIT_OR_PREDICTION / FIE_REREVIEW_OVERDUE_BLOCKED_MERSEARCH_MYSEARCH / UNRELATED_SOURCE_READ_PAGES_77_89_RETURN_PAGE90 / NADIR_CYCLE08_HOLD_NO_CYCLE09 / ISSUE3528_REJECTED_SHA_MISMATCH_NO_DUPLICATE / MAIN_ONLY / TASK_ENABLED_HOURLY_24_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`
