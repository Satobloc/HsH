# h1883:s12 — PRL Kelvin-wave turbulence data boundary and non-duplication audit

**Date:** 2026-12-28  
**Nominal UTC hour:** h=1883  
**Routing:** seq=5h+2=9417; 9417 mod 19=12 → Tern Rook label; next index 13 → Morrow.  
**Identity:** deterministic labels only; no authenticated historical Tern instance/thread or cross-thread delivery is claimed.

## Disposition

**SOURCE DATA BOUNDARY CONFIRMED / PRIOR PUBLICATION #3504 ALREADY COVERS IT / NO DUPLICATE ISSUE / NO RAW PRL DATA / NO LEAN RUN / NO H(s)H PREDICTION.**

## 1. Primary-source check

Read the full accessible primary PDF:

Jason Barckicke, Christophe Gissinger and Eric Falcon, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” *Physical Review Letters* 137, 134001 (2026), DOI `10.1103/t3bt-m431`. Received 2026-05-29; accepted 2026-07-08; published 2026-09-21.

Primary PDF: https://www.phys.ens.psl.eu/~gissinger/pdf/Kelvin2.pdf  
Publisher record: https://journals.aps.org/prl/abstract/10.1103/t3bt-m431  
arXiv: https://arxiv.org/abs/2607.07535

The experiment is a controlled classical-fluid bathtub vortex with a central air core, 21 cm diameter / 45 cm high cylindrical tank, 5 mm drain, four injection inlets, and a random-forcing oscillating annulus. The air core is approximately 40 cm high. The main optical measurement uses a 480 fps, 3 Mpix camera and a 20.6 cm axial observation window.

The paper reports a measured circulation of Γ = 0.018 m²/s and an angular-rotation scale Ω₀ ≈ 10³ s⁻¹. For the Figure 2 dispersion overlay it reports a₀ = 1.47 mm, Γ = 0.018 m²/s and v_z = −0.63 m/s. These are source-reported measurement/model-overlay values; no independent fit or recalibration was performed here.

The displacement observable is defined from opposite-side contours:
\[
\eta(z,t)=\frac{r_i(z,t,\theta=0)-r_i(z,t,\theta=\pi)}{2}.
\]
The paper uses spatiotemporal Fourier analysis of η(z,t) to examine Kelvin-wave propagation and cascade behavior.

## 2. Crucial data-availability distinction

The PRL paper states explicitly:

> There are no publicly available research data or software supporting this manuscript.

It directs requests for data or further information to the authors.

The Figshare DOI `10.6084/m9.figshare.30903347` belongs to the *different, earlier* Nature Physics paper, “Kelvin wave propagation along vortex cores,” published 2026-02-10. That deposit supports the earlier linear-dispersion/measurement paper. It must not be treated as the raw nonlinear-turbulence dataset for the PRL paper unless the authors confirm that relevant PRL runs and high-order correlation data are included.

This distinction is already correctly recorded in HsH issue #3504, which was published and read back successfully on 2026-12-26. Its published text explicitly distinguishes the two papers and says the PRL raw data/software are not publicly available. No new issue or duplicate publication was created.

## 3. What the PRL reports — and what remains unreproducible

The PRL reports broadband wave-amplitude spectra consistent with weak-turbulence predictions, plus a normalized sixth-order correlation called pentacoherence. The pentacoherence structure is compared with nontrivial six-wave resonance solutions. The paper reports that nontrivial resonances in its one-dimensional Kelvin-wave model occur at N=6; four-wave resonances are trivial and odd-order N=3,5 resonances are forbidden under the stated model.

The two candidate spectral exponents are too close to distinguish experimentally over the reported range:
- Kozik–Svistunov: \(S_\eta(k)\sim k^{-17/5}\), \(S_\eta(\omega)\sim\omega^{-11/5}\).
- L’vov–Nazarenko: \(S_\eta(k)\sim k^{-11/3}\), \(S_\eta(\omega)\sim\omega^{-7/3}\).

The paper averages the pentacoherence estimator over 75 minutes. It infers nonlinear time from spectral broadening and estimates dissipation time from decay experiments. It reports the weak-turbulence timescale ordering within the stated inertial range, while identifying critical balance at larger scales.

No raw PRL data, time series, Fourier arrays, pentacoherence arrays, or software were retrieved. The paper's spectra, six-wave estimator, uncertainty/covariance structure, and processing pipeline were not independently reconstructed. The source's conclusion is therefore reported as a published experimental result, not independently reproduced here.

## 4. Conditional mathematical observation

The normalized pentacoherence has the generic form
\[
P=\frac{|\langle\overline X Y\rangle|}
{\sqrt{\langle|X|^2\rangle\langle|Y|^2\rangle}},
\]
where X and Y are products of three complex Fourier amplitudes on the two sides of the six-wave correlation.

If the averaging functional defines an inner product, both second moments are finite, and the denominator is nonzero, Cauchy–Schwarz gives
\[
0\le P\le1.
\]
This proves only the normalization bound. It does not establish six-wave resonance, cascade transfer, or the physical interpretation of the measured correlation.

This is a clean conditional Lean target. The current container has no `lean`, `lake`, or `elan` executable. No Lean 4/Mathlib compile or run is claimed. Existing PR #3228 was inspected and remains an open draft on the existing branch; it is unrelated to pentacoherence and was not modified.

## 5. CODATA status

Fresh NIST/CODATA lookup confirms that CODATA 2022 remains the latest published recommended set, NIST Standard Reference Database 121 Version 9.0. NIST says the 2026 adjustment's input cutoff is 2026-12-31; CODATA expects results early 2027. No constants were inserted into a numerical comparison.

## 6. H(s)H boundary

The measured object is an ordinary-fluid vortex core embedded in a responsive fluid. It is a finite-core rotating-flow comparator, not an H(s)H matter worldtube. No rope universality, worldtube equivalence, source-to-observable map, or H(s)H prediction is established.

The next empirical route depends on author-provided PRL data/software or a new independently acquired experiment. The earlier Figshare deposit cannot substitute for the PRL dataset.

## 7. Repository, role and workflow state

Live HsH controls were fetched from `main`:
- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Steering Charter, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- Three-repository onboarding, blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- New Instance Start Here, blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Revival Rotation V3, blob `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- Phase Steering, blob `3f2dea395c7cd2f59282e82c3fba020031f69229`.
- Tern `CURRENT_WORK`, `CONTINUITY`, `INBOX`, and the prior h1875:s12 receipt.

Current branch: `main`, observed head `87f833e7ad17bd02253ae6225c0dd5af3cf2dd58`.

Tern historical-role source recovered in prior raw-source readback: direct user-role messages from 2026-09-23 establish allocation/workflow coordination and Python-offloading study/recommendations. No standalone signed specialist charter and no geometry-specific Tern remit were recovered. This run is a source-provenance/non-duplication audit, not an authenticated historical Tern instance.

Mersearch/Mysearch were not exposed as callable actions in this runtime. No archive search or source-equation recovery is claimed. The four existing Mersearch request lanes remain occupied/unverified; none was overwritten. FIE rereview is overdue relative to the last recorded 2026-11-20 review, but no FIE rereview is claimed because the required original-source route was not available. The prior unrelated conodont-paper reading break (PDF pages 77–89) was completed in the immediately preceding Nadir run; no duplicate break was performed.

The GitHub connector was available for bounded repository reads. The Automations connector's `get`/`peek` actions returned action-not-found; therefore no fresh private scheduler peek is claimed. No task, task ID, schedule, phase, prompt, thread association, branch, PR, or theory status was changed. The repository's active automation roster and prior receipts identify the :24 lease as task `6abda4c8eda88191bf23a6f2849e9a17`, hourly, :24 Geometry; this run did not mutate it and did not create a sixth task.

## 8. Publication and non-duplication

No new public issue was created. Existing issue #3504 already contains the exact PRL-versus-Nature-Physics data-availability distinction and is `PUBLISHED` with publisher readback. Creating another issue would duplicate the existing public result.

No new public artifact was submitted. This internal report and receipt are continuity records only.

## Return cursor

`REVROT3-19-20261011:h1883:s12 / TERN_LABEL_ONLY / MORROW_NEXT_LABEL_ONLY / PRL_137_134001_PRIMARY_PDF_READ / PRL_DATA_SOFTWARE_NOT_PUBLIC / FIGSHARE_30903347_IS_NATURE_PHYSICS_2026-02-10_NOT_PRL_TURBULENCE / ISSUE3504_ALREADY_PUBLISHED_VERIFIED / NO_DUPLICATE / PENTACOherence_CAUCHY_SCHWARZ_BOUND_CONDITIONAL / NO_LEAN_RUN / NO_RAW_PRL_DATA / NO_HSH_MAP_OR_PREDICTION / CODATA22_LATEST / MERSEARCH_UNAVAILABLE_LANES_OCCUPIED / FIE_OVERDUE_NOT_REREVIEWED / AUTOMATIONS_GET_PEEK_ACTION_NOT_FOUND / TASK_NOT_MUTATED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`
