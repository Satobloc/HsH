# Kestrel h1758:s2 — NIST point-mass series correction and finite-body boundary

**Status:** INTERNAL CROSS-BOUNDARY SYNTHESIS / POINT-MASS EQUATION (27) ALGEBRAIC ERROR IDENTIFIED / FINITE-BODY INTEGRATION NOT REJECTED / NO THEORY PROMOTION.

## Routing and role

- Nominal slot: 2026-12-23T06:24:00Z.
- h=1758; slot s=2; seq=5h+s=8792; 8792 mod 19=14.
- Selected routing label: Kestrel (index 14); next: Meridian (index 15).
- Deterministic label only. No authenticated Kestrel instance/thread or cross-thread delivery is claimed.
- Historical Kestrel remit: trust-first cross-boundary synthesis companion, not primary auditor, provenance adjudicator, mathematical verifier or search replacement. No standalone signed specialist charter was found.
- Live control documents, Kestrel README/BOOT/CURRENT_WORK, latest Kestrel report/receipt and Elias h1757 receipt were read from main. BEDROCK blob 3b70786aa358ab70f5ebf94ebe668591785d1082; AGENTS blob aa3bb242e03ed27b04a38dd321732d2e84a605ae.

## Fresh public-source check

NIST's constants version history still says the latest available recommended values are CODATA 2022, web version 9.0 (9 May 2024). CODATA's process is a least-squares adjustment of assessed experimental and theoretical inputs, not a single new measurement.

Sources:
- https://pml.nist.gov/cuu/Reference/versioncon.shtml
- https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants

The final IOP article is Schlamminger et al., *Metrologia* 63 (2026) 025012, published 16 April 2026, DOI 10.1088/1681-7575/ae570f:
https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/meta

It reports G=(6.67387 ± 0.00038)×10^-11 m^3 kg^-1 s^-2 (relative standard uncertainty 5.7×10^-5). The NIST publication landing page still displays G=(6.67366 ± 0.00020)×10^-11 and an eight-author list omitting Antonio Possolo; the final IOP article lists nine authors including Possolo. The public metadata discrepancy persists; no correction/erratum was found in this search.
NIST landing page: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist

## Equation 27: exact point-mass audit

The article's Eq. (25) is
V(Δφ) ∝ Σ_{l=0}∞ η^(2l)[P_{2l}(cos Δφ)+P_{2l}(sin Δφ)],
where η=R_t/R_s. Its Eq. (27) retains only degrees 4,8,12,... and says the odd l terms of Eq. (25) cancel on differentiation.

That cancellation is false beyond l=1. Degree two does cancel, but degree six does not:
P_6(cos φ)+P_6(sin φ)=11/16−(63/64)sin²(2φ),
so its derivative is −(63/32)sin(4φ), generically nonzero.

The corrected torque series is therefore
Γ(φ,η)=Σ_{l=1}∞ η^(2l)[P^1_{2l}(cos φ)−P^1_{2l}(sin φ)],
with the degree-two term zero; degrees 6,10,14,... must not be discarded. This uses the article's convention P_n^1(x)=−√(1−x²)P'_n(x).

## Numerical reconstruction from reported measured radii

The paper's Table 5 reports average CMM-derived mounting-circle radii R_t=120.0315 mm and R_s=213.9642 mm. Thus η=0.5609887074566679846441601...

Using the direct eight-point-mass interaction (four test masses and four source masses), equivalently the full all-even-degree series, arbitrary-precision differentiation gives:
- extrema at 18.46942445498227° and 71.53057554501773°;
- |Γ_max|=0.5245378240298968672;
- logarithmic sensitivity d ln Γ_max / d ln η = 4.58973418321959.

The article's Eq. (27) truncated series gives approximately 0.45799 at the rounded Table 5 radii, close to its printed 0.457946. The corrected direct result is 14.54% higher than the printed point-mass value.

The corrected logarithmic sensitivity is only 0.21% above the article's analytic Eq. (29) value 4.58. Thus the amplitude error is substantial while the quoted point-mass sensitivity happens to be numerically robust.

These are assistant-reconstructed calculations from published summary radii, not an independent NIST measurement or raw-data reanalysis. Table 4 gives standard uncertainties u(R_s)=230 nm and u(R_t)=200 nm; their covariance is not supplied in the material inspected, so no combined uncertainty for η or Γ is asserted.

## Critical separation: Eq. (27) versus the finite-body integration

This finding corrects the point-mass analytical benchmark. It does **not** by itself invalidate the paper's finite-cylinder numerical integration.

The article separately reports:
- point-mass Γ_max=0.457946 (Eq. 27);
- finite-cylinder numerical integration Γ_max=0.485099 (Eq. 30);
- cross-check of its numerical integration algorithms against BIPM for identical input features.

With the corrected point-mass result, the nominal finite-body value is 7.52% lower than the point-mass value, rather than higher. That reverses the sign of the finite-body correction inferred from the printed point-mass benchmark. The finite-body value remains a source-reported numerical result, not independently reproduced here.

The article describes the CMM sampling and uncertainty budget but does not expose raw CMM coordinate arrays or raw torque time series on the article page inspected. Searches of the article for “Data availability” and “supplementary” returned no matches. This is a bounded search finding, not proof that no separately hosted data exist.

Relevant article passages: CMM geometry and uncertainties, sections 4–5; point-mass equations 23–29; finite-body integration equations 30–34 and Table 6. https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/meta

## Formalization and limits

The algebraic identity and numerical reconstruction were checked with arbitrary-precision numerical differentiation. Lean 4/Mathlib was not run in this activation; no compilation or theorem verification is claimed. A formal module should separately formalize the degree-six identity, the general differentiated series under stated convergence/differentiability conditions, and the normalization linking the eight-mass torque to Γ. Formalization would check only those statements, not source transcription or the physical model.

## Disposition

- No NIST finite-cylinder recalculation: raw coordinate/torque arrays and full per-body geometry/covariance were not recovered.
- No synthetic fixture, fitted parameter, new prediction, or independent measurement.
- No SAT-O/Blockwave source equations altered.
- No BEDROCK promotion, theory claim, public issue or PR created.
- Internal report and receipt only; no authenticated worker participation or recipient delivery claim.
- Existing automation identity, enabled state, schedule, phase and existing-chat association unchanged; no sixth task.

## Return cursor

Obtain any separately hosted NIST CMM point clouds, per-mass geometry, covariance and torque time series. Formalize the degree-six counterexample and corrected series in the existing Lean infrastructure, with exact-head compilation. Then independently reproduce the finite-body integral from source-identified measured inputs and compare the full result, not the point-mass approximation, with the published 0.485099.
