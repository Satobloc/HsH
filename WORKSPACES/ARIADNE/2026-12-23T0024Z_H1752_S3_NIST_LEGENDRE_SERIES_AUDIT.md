# h1752:s3 — NIST point-mass Legendre-series audit and correction

**Nominal occurrence:** 2026-12-23T00:24:00Z  
**Routing label:** Ariadne (ring index 3) → Alberr (ring index 4)  
**Status:** INTERNAL DERIVATION AUDIT / SOURCE INCONSISTENCY FLAGGED / NO PUBLICATION OR THEORY PROMOTION

## Executive result

A direct differentiation of the NIST paper's own point-mass potential expansion, Eq. (25), does not yield the restricted series printed as Eq. (27). The prose immediately below Eq. (27)—that odd values of the index in Eq. (25) cancel on differentiation—is false for degree six and, generally, for even degrees not divisible by four.

For the measured mean radii in Table 5,
\[
R_t=120.0315\;\mathrm{mm},\qquad R_s=213.9642\;\mathrm{mm},
\qquad \eta=R_t/R_s=0.560988707456668.
\]
An exact direct sum over the four test-mass and four source-mass point positions gives:
\[
\Delta\phi_{\rm extrema}=53.06115109003546^\circ,
\qquad |\Gamma_{\max}|=0.524537824029897.
\]
The restricted Eq. (27) series instead gives an extremum separation near 53.0148° and a maximum near 0.45799, consistent with the paper's stated 0.457946. These are not numerically equivalent.

This is a source-critical mathematical inconsistency between the published potential expansion and its subsequent torque series, subject to independent review. It is not an H(s)H result and does not validate a new physical model.

## Source and physical system

Primary source: Schlamminger et al., *Metrologia* 63 (2026) 025012, DOI 10.1088/1681-7575/ae570f, published 16 April 2026:
https://iopscience.iop.org/article/10.1088/1681-7575/ae570f

- Section 3.1: four cylindrical test masses (TMs) on radius \(R_t\), four source masses (SMs) on radius \(R_s\), each assembly fourfold symmetric.
- Section 6.1, Eqs. (23)–(27): point-pair potential, four-source expansion, four-test-mass factor, and claimed torque series.
- Table 5: mean radii and cylinder dimensions.
- Section 6.2: full finite-cylinder integration, reported \(\Gamma_{\max}=0.485099\).
- Section 5.1–5.3: CMM procedure and uncertainty.
- Table 3: partial-arc/full-coverage radius corrections.
- Table 4: standard uncertainty components for \(R_s,R_t\).

The paper describes 72 partial-arc CMM points per TM over about 120° and 40 mm axially; 44 partial-arc points per SM over typically 190°–210°. Full-coverage checks use 72 points around each SM. Table 4 gives combined standard uncertainties (k=1) of 230 nm for \(R_s\) and 200 nm for \(R_t\). The paper does not provide the raw point-coordinate arrays in the article text. Its published per-mass integration inputs and source geometry file are therefore still needed for an independent full finite-cylinder reintegration. No raw coordinates or covariance have been fabricated here.

## Algebraic audit

The paper's Eq. (25), apart from its common prefactor, is
\[
S(\phi)=\sum_{l=0}^{\infty}\eta^{2l}
\left[P_{2l}(\cos\phi)+P_{2l}(\sin\phi)\right].
\]
Using the standard Condon–Shortley convention
\[
P_n^1(x)=-\sqrt{1-x^2}\,P_n'(x),
\]
termwise differentiation gives
\[
S'(\phi)=\sum_{l=0}^{\infty}\eta^{2l}
\left[P_{2l}^1(\cos\phi)-P_{2l}^1(\sin\phi)\right].
\]
The degree-two term (l=1) is zero, but the degree-six term (l=3) is not. Explicitly,
\[
P_6(\cos\phi)+P_6(\sin\phi)
=\frac{11}{16}-\frac{63}{64}\sin^2(2\phi),
\]
so
\[
\frac{d}{d\phi}[P_6(\cos\phi)+P_6(\sin\phi)]
=-\frac{63}{32}\sin(4\phi),
\]
which is nonzero at generic \(\phi\). Thus the odd-l cancellation asserted in the paper does not hold. Eq. (27), which retains only degrees \(4,8,12,\ldots\), omits surviving degree-six, degree-ten, degree-fourteen, … contributions from Eq. (25).

At the direct-sum positive extremum, the magnitude of the omitted degree-six contribution alone is approximately 0.05895090 in the paper's dimensionless \(\Gamma\) normalization. All omitted degrees not divisible by four contribute a net approximately 0.06654806. This is not a rounding effect.

The corrected differentiated series implied by Eq. (25) must retain every even degree, excluding the zero degree-two contribution:
\[
\Gamma_{\rm from\;Eq25}(\phi,\eta)
\propto
\sum_{l=2}^{\infty}\eta^{2l}
\left[P_{2l}^1(\cos\phi)-P_{2l}^1(\sin\phi)\right],
\]
with the overall sign fixed by the paper's torque convention. The proportionality/sign convention does not affect the extremum locations or the magnitude comparison above.

## Independent numerical cross-check

Two independently expressed numerical routes were evaluated with the Table 5 mean radii:

1. Direct 4×4 point-pair interaction sum, using \(r_{ij}^2=R_t^2+R_s^2-2R_tR_s\cos(\phi+(j-i)\pi/2)\), and analytic differentiation to locate torque extrema.
2. The all-even-degree Legendre derivative of Eq. (25), summed to convergence.

The two routes agree to the displayed precision:
- lower extremum: 18.46942445498227°;
- upper extremum: 71.53057554501773°;
- separation: 53.06115109003546°;
- \(|\Gamma_{\max}|=0.524537824029897\).

The restricted Eq. (27) series is a third, distinct calculation, not a confirmation of the first two.

## Consequences for prior relay claims

The h1751 report's 53.01486001° point-mass separation was derived from the restricted Eq. (27) series and must be relabeled as **the Eq. (27)-restricted result**, not as the independently reconstructed full point-mass potential. The corrected direct four-by-four point-mass calculation is 53.06115109°. Both remain far from the apparatus's stated 37.67° modulation separation, but the point-mass comparison must not be used to infer finite-body behavior until the source equation discrepancy is reviewed.

The paper's stated point-mass \(\Gamma_{\max}=0.457946\) and finite-cylinder \(0.485099\) comparison also depends on the restricted series. Using the full derivative implied by Eq. (25) yields a point-mass magnitude larger than 0.485099, reversing the direction of the paper's stated 5.9% comparison. This makes author/source clarification especially important.

## Epistemic and formal status

- **STD/source:** published NIST/IOP article and its displayed equations/tables.
- **DERIVED:** symbolic degree-six counterexample to the stated odd-index cancellation.
- **NUMERICALLY RECONSTRUCTED:** direct point-pair sum and all-even Legendre derivative using the article's mean radii.
- **NOT independently measured:** no new apparatus observation.
- **NOT reproduced:** authors' full finite-cylinder mass integration.
- **NOT Lean-checked:** Lean 4/Mathlib is not installed in this execution environment. The symbolic calculation is not a Lean result.
- **Not established:** whether Eq. (25), Eq. (27), or the accompanying prose contains the intended source error; whether a convention or omitted qualification exists outside the inspected text; or whether the published finite-body integration is affected.
- **No H(s)H prediction, no SAT-O/Blockwave equation change, no BEDROCK promotion.**

## Required next discriminators

1. Obtain an independent mathematical review of the Eq. (25) → Eq. (27) differentiation.
2. Check the published PDF, HTML, accepted manuscript and any erratum/corrigendum for a transcription or typesetting difference.
3. Recover the actual CMM point arrays, per-mass geometry, mass-density data, and their covariance/adjustment model from an authorized public source or directly supplied data.
4. Reconstruct the full finite-cylinder integral only after the actual input geometry and uncertainty provenance are available.
5. Keep the 37.67° measured apparatus modulation and every model-derived extremum separate.

No public issue was opened. This report is an internal, review-pending source-critical calculation record.
