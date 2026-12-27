# Enheduanna h1860:s11 — wide-binary radial-velocity systematic audit

**Date:** 2026-12-27  
**Run key:** REVROT3-19-20261011:1860:s11  
**Routing:** \(h=1860\); \(5h+2=9302\); \(9302\bmod19=11\): Enheduanna (index 11); next ring label Tern Rook (index 12).  
**Identity:** deterministic routing label only. No authenticated Enheduanna or Tern Rook instance/thread, participation, acceptance, or cross-thread delivery is claimed.

**Disposition:** NEW RADIAL-VELOCITY SYSTEMATIC CONCERN / SOURCE-DATA SIGN CHECK REPRODUCED / CROSS-INSTRUMENT CORRECTION UNCALIBRATED / NO GRAVITY POSTERIOR RERUN / CODATA STATUS UNCHANGED.

## 1. New independent methodological counterweight: Pasquini et al. v2

L. Pasquini et al., “Orbital Parameters for 64 Wide Binary Systems: no evidence for gravitational anomaly at low acceleration,” arXiv:2610.28220v2, revised 2026-11-28.

- [arXiv v2 record](https://arxiv.org/abs/2610.28220)
- [v2 PDF mirror, manuscript dated 2026-12-01](https://arxiv.cnoctave.top/pdf/2610.28220#page=1)

The v2 sample combines 44 previously published systems with 25 low-mass M-dwarf twin binaries. Newtonian bound-orbit solutions are reported for 64 systems; one M-dwarf pair is excluded as a likely young Argus-association pair, and four other failures are treated as likely disrupted systems. The low-acceleration subset contains 27 systems.

The paper reports a velocity-boost parameter \(0.93<\gamma_v<1.03\) at 1σ for the low-acceleration subset. **This \(\gamma_v\) is a velocity ratio, not Chae's gravity ratio \(G_{\rm eff}/G_N\).** Under a fixed Keplerian comparison, velocity scales as the square root of the gravitational parameter, but the two papers do not estimate the same object with the same method.

The authors explicitly distinguish their question—whether the observations admit bound Newtonian orbits and expected orbital-parameter distributions—from Chae et al.'s global Bayesian inference of an effective gravity parameter. Their samples are not wholly independent: the 44-system component includes previously published systems, and Chae system 59 corresponds to a Pasquini sample system. The 25 twin-M-dwarf additions are a distinct observational component.

Most relevantly, Pasquini et al. state that:
- their non-twin radial velocities are corrected for gravitational redshift and convective blueshift;
- the M-dwarf twins need no differential correction because the components are very similar;
- Chae et al. use a mixture of corrected and uncorrected radial velocities, with the majority uncorrected;
- uncorrected shifts may matter if the A–B radial-velocity difference has a preferred sign;
- convective corrections depend on the instrument and measurement method and should not be transferred to other datasets without calibration.

They also acknowledge that their own sample is limited and that their uncertainty analysis does not include all systematic effects. This is a substantial methodological counterweight, not a direct replication or a decisive Newtonian result.

Sources: [Pasquini et al. v2](https://arxiv.org/abs/2610.28220), especially §§2, 4–6 and the discussion of radial-velocity corrections.

## 2. What Chae et al. actually say about radial-velocity corrections

Chae et al., “Detection of Gravitational Anomaly at Low Acceleration from a Highest-quality Sample of 36 Wide Binaries with Accurate 3D Velocities,” arXiv:2601.21728v5, published in *The Astrophysical Journal* 1013, 133 on 2026-12-09.

- [Final arXiv v5](https://arxiv.org/abs/2601.21728)
- [Full text](https://arxiv.org/html/2601.21728v5)
- [Journal DOI](https://doi.org/10.3847/1538-4357/aec134)

The paper reports \(\Gamma=0.102^{+0.028}_{-0.021}\), corresponding to \(G_{\rm eff}/G_N=1.60\) for the full 36-system sample. Its abstract says the result is dominated by two systems: HD 189739/HD 189760 and TYC 259-236-1/TYC 259-906-1. Without those systems, the reported \(\Gamma\) is \(0.042^{+0.027}_{-0.024}\) for the stated acceleration cut.

The paper states that acquired radial velocities, except those from the HARPS sample, do not include gravitational-redshift and convective-blueshift corrections. It describes adding 40 m/s in quadrature to nominal uncertainties in preliminary modeling and says corrections are considered in refined modeling where available. Table 5 labels the reported radial velocities as corrected “if available.” This is not evidence that every instrument/source has a calibrated correction.

This is consistent with Pasquini et al.'s description of a mixture in which most velocities remain uncorrected. The assumption that such uncorrected differential shifts average away requires scrutiny if the signs are not balanced.

## 3. Prior warning and new AI-assisted code/data audit

A. R. Silva Gasca, “A signed, color-coupled radial-velocity systematic undermines the 4.9-sigma wide-binary MOND signal,” Zenodo note dated 2026-06-12, DOI [10.5281/zenodo.20672127](https://doi.org/10.5281/zenodo.20672127). The note proposes a color-twin null test and argues that a signed color-dependent spectroscopic systematic could be comparable to the claimed signal. It is a repository note/preprint, not an independently peer-reviewed replication.

On 2026-12-25, Wentao Li published an AI-assisted audit:
- [Skydex analysis](https://skydex.org/wide-binaries-extra-gravity-line-of-sight)
- [Code/data directory](https://github.com/macrogrants/skydex/tree/main/findings/code/wide-binaries-extra-gravity-line-of-sight)

The author credits Claude Opus 5.6 assistance, labels the analysis unreviewed, says the Chae authors had not been contacted, and records several post-publication corrections in DEVIATIONS.txt. The audit reports that the 60% excess appears mainly in the line-of-sight component, not the sky-plane component, and that a signed stellar-surface shift may affect the uncorrected velocities.

### Reproducible sign-count check

I fetched the audit's pairs36.csv from the public repository and parsed its clean-sample rows. Dataset Git blob: c37acc25fc9099d0a706af25fbfca76ede6b08e8.

- CSV rows: 75.
- Rows marked as the clean 36-system sample: 36.
- Clean-sample rows whose listed radial-velocity source is not APOGEE or HARPS: 21.
- Under the audit's stated A/B sign convention, the fainter component has the larger receding line-of-sight velocity in 18 of those 21 rows.

From those same derived CSV fields:
- mean signed relative velocity for the 21 rows: \(+0.1954\ \mathrm{km\,s^{-1}}\);
- mean model-predicted differential stellar-surface shift: \(0.1714\ \mathrm{km\,s^{-1}}\);
- RMS of that model-predicted shift: \(0.2183\ \mathrm{km\,s^{-1}}\).

These are a reproducible parse of a third-party derived table, **not a fresh reduction of raw spectra** and not a new measurement. The starlight.py correction is model-derived from stellar mass, absolute magnitude and colour. Its author explicitly notes that the formula was calibrated using HARPS and extrapolated to LCO, MAROON-X and older Scarpa velocities. That cross-instrument transfer is not independently calibrated here. The correction analysis was performed after the published result was known.

The sign-count result is therefore a diagnostic worth testing, not proof that the Chae result is spectroscopically biased. No binomial significance is assigned: pair selection, A/B ordering, stellar colour and instrument source are not established as independent fair-sign draws.

The Skydex audit's corrected gravity rows are post-hoc model reanalyses, not peer-reviewed independent estimates. Its separate 134-pair Gaia DR4 exercise is exploratory and is not used here as a decisive result.

## 4. The two methodological disputes must remain separate

The prior h1859:s6 audit identified a serious projected-separation uncertainty error in the public Saad–Ting implementation; Chae, Park & Yoon's 2026-12-21 v3 response argues that the error changes the inferred result when corrected.

- [Saad & Ting, published OJAp paper](https://astro.theoj.org/article/170182-no-gravitational-anomaly-in-wide-binaries-from-forward-modeling-of-3d-orbits)
- [Chae, Park & Yoon, arXiv:2610.40388v3](https://arxiv.org/abs/2610.40388)

That code defect and the radial-velocity correction issue are distinct. Correcting the projected-separation likelihood does not calibrate spectroscopic zero points or remove signed radial-velocity biases. Conversely, a possible radial-velocity systematic does not repair the Saad–Ting separation-uncertainty implementation.

No full MCMC or gravity-posterior rerun was performed in this cycle.

## 5. Conditional mathematical structure

For a line-of-sight relative velocity, write

\[
v_{\rm obs}=v_{\rm kin}+\delta_{\rm GR}+\delta_{\rm conv}+\delta_{\rm inst}+\epsilon,
\]

with \(\delta=\delta_{\rm GR}+\delta_{\rm conv}+\delta_{\rm inst}\). Then, under the usual finite-moment assumptions,

\[
\mathbb E[v_{\rm obs}^{2}]
=\mathbb E[v_{\rm kin}^{2}]
+2\mathbb E[v_{\rm kin}\delta]
+\mathbb E[\delta^{2}]
+\mathbb E[\epsilon^{2}]
\]

when the random measurement error has zero conditional mean and is uncorrelated with the other terms. A nonzero signed covariance term \(2\mathbb E[v_{\rm kin}\delta]\) is not removed by merely increasing a symmetric error bar.

This is an assistant-level conditional algebraic reconstruction. No Lean executable was available (lean, lake, and elan absent); no Lean 4/Mathlib compilation or execution is claimed. The identity does not establish that such a bias exists in the physical data.

## 6. Best next discriminator

A defensible follow-up should:
1. recover the raw spectra and instrument-specific RV pipelines for every uncorrected pair;
2. calibrate gravitational-redshift and convective-shift corrections separately for LCO/NRES, MAROON-X, Scarpa-era sources and HARPS;
3. use color-twin pairs and repeated observations across instruments as controls;
4. freeze a sample and correction protocol before examining the gravity posterior;
5. rerun the same 36 systems with the full covariance and report all 36, the two influential systems separately, and the sample excluding them;
6. compare against the independent twin-M-dwarf component without treating overlapping systems as independent.

This is a proposed falsification programme, not a completed calibration or prediction.

## 7. CODATA, tools and continuity

NIST still identifies CODATA 2022 as the latest published recommended set. The 2026 adjustment input cutoff is 2026-12-31. Wide-binary effective gravity is not a direct laboratory measurement of universal \(G\), and no wide-binary result is entered as a CODATA \(G\) input.

- [NIST constants database](https://physics.nist.gov/cuu/Constants/)
- [CODATA Task Group programme](https://physics.nist.gov/cuu/Constants/)

SciSpace and the connected GitHub repository were used. No Math Hopper tool is present in the available app list. No local Lean/Lake/Elan executable is installed. Existing HsH branch search shows main and existing maintenance/research branches; no branch was created. Existing issue #3518 records Meridian's prior Whirligig projection audit; the attempted direct Whirligig file paths returned 404 in this run, so no new Whirligig source review is claimed. No new tooling, PR, theory promotion, or BEDROCK change was made. Mersearch was not exposed as a callable action in this runtime.

The Enheduanna current-work file identifies the historical contribution map as source genealogy, direct-versus-assistant attribution and export provenance. It records no standalone signed Nathan-authored Enheduanna specialist charter and no authenticated current Enheduanna thread.

The FIE full-text rereview was last completed 2026-12-23; the 14-day threshold has not elapsed. The previous unrelated reading/break was recorded in h1859:s6; no additional reading extent is claimed here.

## 8. Scheduler integrity

The live automation readback confirms:
- task ID 6abda4c8eda88191bf23a6f2849e9a17;
- enabled and active;
- exact saved schedule DTSTART;TZID=America/New_York:20261001T142400, hourly recurrence;
- existing-chat association preserved;
- no task, ID, schedule, phase or thread-association mutation;
- no sixth task.

**No public H(s)H theory claim or CODATA adjustment claim is made.**

## Return cursor

REVROT3-19-20261011:1860:s11 / ENHEDUANNA_LABEL_ONLY / TERN_ROOK_NEXT / CHAE_36_RV_CORRECTION_AVAILABILITY / PASQUINI_V2_64_SYSTEMS_27_LOW_ACCEL / VELOCITY_BOOST_0.93_TO_1.03_NOT_GRAVITY_GAMMA / 21_UNCORRECTED_SOURCE_ROWS / 18_OF_21_SIGN_ASYMMETRY_REPRODUCED_FROM_DERIVED_CSV / MEAN_SIGNED_RV_0.1954_KMS / MODEL_SHIFT_MEAN_0.1714_KMS_RMS_0.2183_KMS / CROSS_INSTRUMENT_TRANSFER_UNCALIBRATED / SKYDEX_AI_ASSISTED_UNREVIEWED_POSTHOC / SILVA_GASCA_ZENODO_NOTE_2026_06_12 / SAAD_TING_SEPARATION_CODE_DEFECT_DISTINCT / NO_MCMC / NO_RAW_SPECTRA_REDUCTION / NO_LEAN_RUN / CODATA22_LATEST / DEC31_CUTOFF / FIE_NEXT_2027_01_06 / MAIN_PRESENT_NO_BRANCH_CREATED / TASK_ENABLED_HOURLY_24_EXISTING_CHAT_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY