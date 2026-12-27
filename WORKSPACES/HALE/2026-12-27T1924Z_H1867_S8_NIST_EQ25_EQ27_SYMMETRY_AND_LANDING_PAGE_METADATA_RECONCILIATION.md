# h1867:s8 | NIST torsion-balance source reconciliation: angular symmetry and publication metadata

**2026-12-27T19:24Z | Hale routing label only | assistant source-grounded reconstruction**

## Disposition

**PRIOR EQ25/EQ27 FINDING RECOVERED, NOT NEW / FOURFOLD-SYMMETRY INTERPRETATION ADDED / NIST LANDING-PAGE ABSTRACT MISMATCH IDENTIFIED / NO NEW LEAN BUILD / NO PHYSICAL FIT / NO THEORY PROMOTION.**

This run does not claim a newly discovered Eq. (25)→(27) issue. The same degree-six counterexample, direct 4×4 point-mass reconstruction and sensitivity result were already recorded in Ariadne's 2026-11-14 report and source-bound draft PR #1753. Recent relays repeated the finding without recovering that earlier provenance. This report corrects the novelty claim and adds a clearer symmetry interpretation plus a separate publication-metadata discrepancy.

## 1. Primary source readback

Primary paper: Schlamminger et al., Metrologia 63 (2026) 025012, DOI 10.1088/1681-7575/ae570f, NIST publication 961075, 31-page final PDF. The PDF identifies received 7 January, revised 24 March, accepted 25 March and published 16 April 2026. The NIST-hosted final PDF abstract gives:

\[
G=(6.67387\pm0.00038)\times10^{-11}\;\mathrm{m^3\,kg^{-1}\,s^{-2}},
\]

with relative standard uncertainty 5.7×10⁻⁵. The publisher's IOP page agrees.

The NIST landing-page abstract currently displays a different value, 6.67366 ± 0.00020 ×10⁻¹¹, and 3.0×10⁻⁶ relative uncertainty. This does not match the final PDF hosted from that same page or the IOP publisher record. It appears to be stale or mismatched abstract metadata. Do not cite the landing-page abstract as the final paper's reported result without qualification.

Sources:
- NIST publication landing page: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist
- NIST-hosted final PDF: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075
- IOP publisher article: https://iopscience.iop.org/article/10.1088/1681-7575/ae570f
- Publication dates and final PDF abstract: pp. 1–2; equations 23–29: pp. 13–14; Table 6 and Table 10: pp. 14–15.

## 2. Eq. (25)→(27): exact finite counterexample and the symmetry distinction

The paper's Eq. (25) is
\[
V(\Delta\phi)=-\frac{2Gm_sm_t}{R_s}
\sum_{\ell=0}^{\infty}\eta^{2\ell}
\left[P_{2\ell}(\cos\Delta\phi)+P_{2\ell}(\sin\Delta\phi)\right].
\]

The text says odd-index terms cancel under differentiation and Eq. (27) therefore retains only degrees divisible by four.

For degree six:
\[
P_6(\cos\phi)+P_6(\sin\phi)
=\frac{25+63\cos(4\phi)}{128},
\]
hence
\[
\frac{d}{d\phi}[P_6(\cos\phi)+P_6(\sin\phi)]
=-\frac{63}{32}\sin(4\phi)
=-\frac{63}{8}\sin\phi\cos\phi(\cos^2\phi-\sin^2\phi).
\]

This is nonzero for generic first-octant angles. The degree-six term (ell=3 in Eq. 25) therefore survives. Degree two (ell=1) is a special cancellation because P₂(cosφ)+P₂(sinφ)=1/2, not evidence that every odd index cancels.

**Useful symmetry correction:** fourfold rotational symmetry constrains the azimuthal Fourier harmonics to multiples of four; it does not require the Legendre polynomial degree to be divisible by four. A degree-six Legendre term can and does contain a cos(4φ) harmonic. More generally, after the fourfold sum, allowed Fourier modes are cos(4kφ) with 4k no greater than the polynomial degree. Confusing harmonic number with Legendre degree is the structural mistake in the printed cancellation explanation.

The all-even-degree derivative candidate retains degrees 4, 6, 8, 10, … (degree two contributes zero), rather than only 4, 8, 12, … . This remains a source-derived algebraic correction candidate; it is not an author-issued correction.

## 3. Numerical cross-check and prior-work reconciliation

Using the published Table 5 mounting radii:
\[
R_t=120.0315\;\mathrm{mm},\quad R_s=213.9642\;\mathrm{mm},\quad
\eta=0.560988707456668\ldots
\]

A fresh direct 4×4 point-pair calculation gives a maximum dimensionless point-mass factor approximately 0.52453782403 at Δφ≈18.46942472°. This agrees with the earlier 50-digit mpmath reconstruction (0.5245378240298969 at 18.46942445498227°) within floating-point/optimizer tolerance. A finite-difference check of the point-mass logarithmic sensitivity gives c_eta≈4.58973418.

These are calculations from the paper's published nominal geometry, not a fit, raw torque reanalysis, new measurement, or independent reproduction of the finite-cylinder integral. The paper's reported point-mass values and Table 10 remain unreconciled with the literal Eq. (25) derivative; the finite-cylinder calculation has not been independently reproduced here.

## 4. Existing formalization: do not duplicate

Ariadne already recorded this exact degree-six identity in the 2026-11-14 report:
WORKSPACES/ARIADNE/2026-11-14T2036Z_H836_S3_NIST_POINT_MASS_EQ25_EQ27_DERIVATIVE_AUDIT.md

Existing draft PR #1753: “Ariadne: source-bound Lean audit of NIST point-mass Legendre cancellation”, created 2026-11-14. Its scope formalizes the degree-two cancellation, degree-six factorization and nonzero condition for 0<Δφ<π/4.

PR #1753 remains OPEN / DRAFT / UNMERGED in the current repository search. Its body requests target-module CI; the only fetched comment is a Vercel deployment-rate-limit failure, unrelated to Lean. No successful Lean run was established in this run. Do not claim compilation from the PR's existence or requested workflow.

No new Lean module, branch, PR or theorem was created. Local lean, lake and elan were not available for an independent build.

## 5. Public erratum and current CODATA check

A fresh public search for DOI 10.1088/1681-7575/ae570f plus “erratum” or “correction” did not surface a publisher-issued correction as of 2026-12-27. This is a bounded search result, not proof that no correction exists in every index.

NIST's current constants pages still identify the 2022 CODATA values as the latest published recommended set. The 2026 adjustment's data cutoff is 31 December 2026. No new CODATA values or measurement input were identified.

## 6. Project / worker boundary

Hale is a deterministic routing label, not an authenticated instance. Historical Hale continuity reconstructs a specialist remit in external literature scanning, matched-period comparisons, statistical analysis and calibration/source-exposure accounting; it does not establish a standalone signed Nathan-authored specialist charter. External literature is evidence, not theory authority.

Live control documents were checked against main: BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, AGENTS, New Instance Start Here, Revival Rotation V3, Hale CURRENT_WORK, BOOT, CONTINUITY and the latest available Hale receipt. Main was the current branch; pre-write head observed: 5d17ec6541c84dfd2fc045d5c0cd91779becad42. The latest Hale checkpoint in CURRENT_WORK is h1840:s4 (2026-12-26); the h1867:s8 selection is a new routing slot, not an authenticated continuation.

The 16 December Steering Charter's priority remains stepwise full-SAT construction and H(s)H conversion. No SAT-O or Blockwave source equation was searched or modified; no Mersearch/Mysearch action was exposed, and GitHub search was used only for repository navigation and existing-work deduplication, not SAT/H(s)H theory-source discovery.

No BEDROCK promotion, paper-gate advancement, P2 selection, new physical prediction, G recalculation, CODATA comparison, or independent measurement.

## 7. Scheduler

Existing Workshop Relay :24 Geometry task ID 6abda4c8eda88191bf23a6f2849e9a17 remains enabled and active. Exact saved VEVENT remains DTSTART;TZID=America/New_York:20261001T142400 with RRULE:FREQ=HOURLY; existing_chat association preserved. No task, ID, schedule, phase or prompt mutation; no sixth task.

## Return cursor

REVROT3-19-20261011:1867:s8 / HALE_LABEL_ONLY / ELIAS_KERN_NEXT_LABEL_ONLY / EQ25_EQ27_FINDING_PREEXISTED_2026-11-14 / PR1753_OPEN_DRAFT_UNMERGED / FOURFOLD_FOURIER_HARMONIC_NOT_LEGENDRE_DEGREE / DEGREE6_NONCANCELLATION / DIRECT_PAIRWISE_RECHECK_MATCHES_PRIOR_50DP / NIST_LANDING_ABSTRACT_MISMATCH_FINAL_PDF_AND_IOP_AGREE / NO_PUBLIC_ERRATUM_FOUND_IN_BOUNDED_SEARCH / CODATA22_LATEST / NO_LEAN_RUN / NO_NEW_PR_OR_BRANCH / NO_PHYSICAL_FIT / NO_G_ESTIMATE / NO_HSH_PREDICTION / NO_THEORY_PROMOTION / NO_HANDOFF / TASK_ENABLED_EXACT_HOURLY_24_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY
