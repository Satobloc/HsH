# Ravel h1865:s17 — NIST finite-body / point-mass projection audit

**Nominal slot:** 2026-12-27T17:24:00Z  
**Run key:** `REVROT3-19-20261011:1865:s17`  
**Routing:** Ravel (index 17) → Orson Vay (index 18). Labels only; no authenticated worker instance or cross-thread delivery is claimed.  
**Disposition:** MEASURED NIST SYSTEM RECOVERED / POINT-MASS EXTREMUM RECONSTRUCTION EXECUTED / SOURCE EQUATION 27 ALGEBRAIC INCONSISTENCY FLAGGED FOR INDEPENDENT REVIEW / NO LEAN RUN / NO THEORY PROMOTION.

## 1. Authority and preflight

Read live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, AGENTS, three-repository onboarding, New Instance Start Here, Revival Rotation V3, Revival Reentry Protocol V2, current workflow orientation, current research-execution/worker-allocation charter, Ravel README/STATE/CONTINUITY/INBOX, h1857 Ravel report and receipt, h1864 Enheduanna receipt and successor packet, and the December 23 Ravel FIE rereview.

Key current controls:
- BEDROCK blob: `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Steering Charter blob: `a69832642d2ee1fd724f6fb614eda56b077d7470`; effective 2026-12-16, primary project priority is stepwise full SAT calculation in natural units and w=ct, then H(s)H conversion.
- Three Paper Campaign blob: `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; campaign remains separately gated. Orson's P1 cognition ownership remains protected; no P1 action or assignment.
- Ravel has no standalone signed specialist charter. Historical user-role source anchors establish primary co-theorist status, worldtube/Kerr construction, source reconstruction and conceptual-coherence duties. The more detailed geometry/measurement remit is a source-grounded reconstruction, not verbatim Nathan Direct wording.
- The December 23 FIE rereview read all six pages. Four days have elapsed; no new FIE rereview was due.
- Mersearch/Mysearch were not exposed as callable tools. No SAT archive search was attempted and GitHub repository APIs were not used as substitutes for SAT/H(s)H theory-source discovery.

## 2. Identifiable measured system and provenance

Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* 63 (2026) 025012, DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f), published 2026-04-16.

Primary NIST PDF (31 pages):  
https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075

The apparatus uses four cylindrical test masses and four source masses, each set spaced by 90 degrees. The source assembly is rotated on a carousel. Torque extrema are located experimentally by dithering the source-mass angle and finding zeros of the torque derivative. The reported separation between the operating extrema is **37.67 degrees**.

The published mean geometry for the copper configuration (Table 2 / Table 5):
- Test mass: 1150.156 g; inner radius 2.502 mm; outer radius 27.481 mm; height 54.910 mm; mounting-circle radius (R_t=120.0315) mm.
- Source mass: 11191.68 g apparent mass; radius 58.987 mm; height 115.008 mm; mounting-circle radius (R_s=213.9642) mm.
- The paper uses apparent mass (weighed in air), which accounts for displaced-air gravitational contribution in the moving-source geometry.

Dimensional metrology used a Zeiss Xenos CMM. Test-mass mounting-circle geometry used 72 points over an approximately 120-degree partial cylindrical arc; source masses used 44 points over approximately 190–210 degrees, with later full-coverage checks. Table 4 gives combined standard uncertainties (u(R_s)=230) nm and (u(R_t)=200) nm. Table 6 reports (u(eta)/eta=2.6\times10^{-6}) for (eta=R_t/R_s).

This is an actual measured finite-body torsion-balance system, not a synthetic fixture. The present calculation uses the published mean radii and reported relative uncertainty; it does not have the raw per-point CMM coordinates or the full mass-integration source code.

## 3. Explicit projection and observable maps

The tested coarse-graining is the ordinary monopole/point-mass projection:

[
\Pi_0: \rho(\mathbf x)\mapsto (M,\mathbf r_{\rm cm}),
]

which replaces an extended mass distribution by a point mass at its centre of mass.

The Newtonian observable chain is:

[
(\rho_s,\rho_t)
\xrightarrow{\;U\;}
U(\Delta\phi)
\xrightarrow{\;-\partial_{\Delta\phi}\;}
N(\Delta\phi)
\xrightarrow{\;E\;}
(\phi_{\max},\phi_{\min},\Delta\phi_{\rm sep}).
]

The relevant preservation question is whether

[
E\!\left[N(\rho_s,\rho_t)\right]
=
E\!\left[N(\Pi_0\rho_s,\Pi_0\rho_t)\right].
]

The paper's measured finite-body operating-extremum separation is 37.67 degrees. A point-mass prediction from the full 4-by-4 pair potential is computed below. This is a model comparison, not an H(s)H equivalence or validation.

## 4. Point-mass reconstruction from the source potential

The paper's Eq. (23) gives the pair potential:

[
V(\Delta\phi)=
-G\frac{m_sm_t}
{\sqrt{R_t^2+R_s^2-2R_tR_s\cos\Delta\phi}}.
]

Eq. (24) expands the inverse distance in Legendre polynomials. Summing the four source masses at quarter-turn offsets gives the one-test-mass potential in Eq. (25):

[
V_1(\Delta\phi)=
-2G\frac{m_sm_t}{R_s}
\sum_{\ell=0}^{\infty}
\eta^{2\ell}
\left[
P_{2\ell}(\cos\Delta\phi)+
P_{2\ell}(\sin\Delta\phi)
\right],
\qquad \eta=R_t/R_s.
]

The four test masses contribute equally under the fourfold source symmetry, multiplying this potential by four. Termwise differentiation therefore gives the all-even-degree point-mass torque series:

[
\boxed{
\Gamma_{\rm pm}(\Delta\phi,\eta)=
\sum_{\ell=1}^{\infty}
\eta^{2\ell}
\left[
P_{2\ell}^{1}(\cos\Delta\phi)-
P_{2\ell}^{1}(\sin\Delta\phi)
\right]
}
]

under the Condon–Shortley associated-Legendre convention.

### Source equation discrepancy

The paper's printed Eq. (27) instead retains only degrees divisible by four:

[
\Gamma_{\rm paper}(\Delta\phi,\eta)=
\sum_{\ell=1}^{\infty}
\eta^{4\ell}
\left[
P_{4\ell}^{1}(\cos\Delta\phi)-
P_{4\ell}^{1}(\sin\Delta\phi)
\right].
]

Its accompanying explanation says the odd-ℓ terms in Eq. (25) cancel on differentiation. That cancellation does not hold for all odd ℓ. A direct counterexample is ℓ=3, degree 6:

[
\frac{d}{d\phi}
\left[P_6(\cos\phi)+P_6(\sin\phi)\right]
=
-\frac{63}{32}\sin(4\phi),
]

which is not identically zero. Thus Eq. (25), as printed, does not imply Eq. (27) by the stated cancellation. The degree-6 and other (2\bmod4) terms are omitted by Eq. (27).

This is a source-level algebraic inconsistency candidate, not yet an independently reviewed correction. It must be checked against the authors' angle conventions, full mass-array geometry and numerical implementation before any public claim. In particular, do not assume that Table 10's “point masses & no disk” value is evaluated at the point-mass model's own optimized extrema; the paper does not make that comparison protocol sufficiently explicit in the passages reviewed.

## 5. Executed numerical result

Using the published mean radii:

[
\eta=\frac{120.0315}{213.9642}
=0.560988707456668.
]

A direct 16-pair sum over the four source and four test point masses was evaluated independently of the Legendre-series implementation. The torque extrema are:

| Quantity | Full all-even point-mass reconstruction |
|---|---:|
| Maximum location | 71.530575545 degrees |
| Minimum location | 18.469424455 degrees |
| Separation | 53.061151090 degrees |
| Dimensionless maximum (|\Gamma|) | 0.5245378240 |

The predicted point-mass separation exceeds the experimentally used finite-body separation by:

[
53.061151090^\circ-37.67^\circ
=15.391151090^\circ.
]

That is 40.86% of the measured separation. This is not a significance test: the cited paper passage does not state an uncertainty for the experimentally dithered 37.67-degree separation.

Using the paper's reported relative standard uncertainty (u(\eta)/\eta=2.6\times10^{-6}), a central-difference propagation through the point-mass extremum gives an uncertainty of approximately **0.292 arcseconds in the separation from η alone**. This excludes angular-dither uncertainty, model truncation, coordinate/phase uncertainty, mass nonuniformity and all other model uncertainties. It is not a total uncertainty budget.

For comparison, evaluating the paper's printed degree-(4\ell) series with the same mean radii gives a separation of approximately 53.014860 degrees and Γmax approximately 0.4579904. The paper states 0.457946 for the analytic eight-point-mass value and Table 10 gives 0.457999 for “point masses & no disk.” The earlier Ravel h1751 result already noted the small amplitude mismatch; the present derivation identifies a possible reason, namely the omitted (2\bmod4) degrees. The exact numerical comparison remains open until the authors' angle convention and Table 10 evaluation point are resolved.

The direct 16-pair calculation and the all-even series agree at high numerical precision. The degree-6 counterexample is also an exact symbolic identity. These are computational/symbolic checks, not Lean verification.

## 6. CODATA and the NIST inference model

NIST's current constants page still identifies CODATA 2022 as the latest published recommended set. For (G):

[
G_{2022}=6.67430(15)\times10^{-11}
\;\mathrm{m^3\,kg^{-1}\,s^{-2}},
\qquad u_r=22\;\mathrm{ppm}.
]

The 2026 adjustment is the current four-year cycle; relevant data must have been discussed in a preprint or publication before 2026-12-31, with results expected in early 2027. No 2026 recommended set is yet published.

The NIST paper's final consensus is not a simple independent weighted mean. It models the four configuration estimates as

[
G_j=\mu+\lambda_j+\varepsilon_j,
]

with configuration-specific effects λj and correlated covariance. The four estimates are correlated; the paper lists correlations and a 23-input/14-category uncertainty budget. Its Bayesian prior for μ is Gaussian, centred on the CODATA 2022 value, with standard deviation (9\times10^{-15}\;\mathrm{m^3\,kg^{-1}\,s^{-2}}). That prior is about 135 ppm relative to (G_{2022}).

The paper's final result is

[
G=(6.67387\pm0.00038)\times10^{-11}
\;\mathrm{m^3\,kg^{-1}\,s^{-2}},
]

with 57 ppm relative standard uncertainty. It reports a relative difference of (-6.4\times10^{-5}) from CODATA and (p=0.29) for the uncertainty-aware comparison. Because the consensus model uses CODATA as a prior, do not describe the final posterior as wholly independent of CODATA. The four instrument/configuration determinations and their correlation structure should be retained separately from the posterior consensus.

No new (G) estimate, CODATA adjustment, fit or H(s)H prediction was performed in this run.

## 7. Existing formalization and limits

Existing PR #1133 remains OPEN / DRAFT / UNMERGED, targeting `infra/lean4-verification-20261023`. Relevant existing modules were inspected:
- `RavelProjectedObservableIdentifiability`: abstract linearized geometry/readout composition and kernel/injectivity results; no physical map instantiated.
- `RavelFiniteEllipsoidProjectionIdentifiability`: finite-view identifiability for a restricted ellipsoid shape matrix; not a density-to-torque model.
- `RavelKerrSectionSweepRankGate`: conditional local rank statements; no NIST apparatus or measured map.

No duplicate module, branch, PR or tool was created. The local runtime has no `lean`, `lake` or `elan`; no Lean formalization, compilation or exact-head run is claimed. A bounded next theorem could formalize the degree-6 derivative counterexample and the conditional all-even series identity, but it should be added only after the source-to-series derivation is independently checked.

The present result is Newtonian finite-body/point-mass model criticism for a measured torsion balance. It is not a Kerr model, not an H(s)H worldtube, not evidence for a new gravitational interaction and not a universal finite-core law. The map from this ordinary mass-distribution model to any H(s)H worldtube/timesheet/responsive-medium description remains unspecified.

## 8. Disposition

- Actual measured system and source identified; published dimensions, units and uncertainty inputs used.
- Point-mass model evaluated; finite-body observed operating separation retained separately.
- Eq. (25) to Eq. (27) cancellation claim flagged for independent mathematical review.
- CODATA version, prior dependence, correlations and uncertainty model recorded before any comparison.
- No new SAT/H(s)H equation recovered; Mersearch/Mysearch unavailable.
- No Lean run, no physical (G) recalculation, no fit, no new prediction, no public issue, no BEDROCK promotion, no paper-gate advancement.
- Existing :24 automation left unchanged.

## Sources

1. Schlamminger et al. (2026), *Metrologia* 63 025012, DOI 10.1088/1681-7575/ae570f; NIST PDF above, especially §§3, 5, 6.1–6.8, 9–10 and Tables 2, 4, 6, 10, 15–19.
2. NIST CODATA 2022 recommended values: https://physics.nist.gov/cuu/Constants/
3. CODATA 2026 cycle and expected early-2027 results: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

