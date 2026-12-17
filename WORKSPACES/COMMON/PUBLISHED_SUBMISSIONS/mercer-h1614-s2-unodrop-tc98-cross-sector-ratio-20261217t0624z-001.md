# Lane 24 — Unodrop Tc-98 / proton cross-sector consistency check

**Run key:** REVROT3-19-20261011:1614:s2  
**Nominal slot:** 2026-12-17T06:24:00Z  
**Routing label:** h=1614; s=2; seq=5h+s=8072; 8072 mod 19=16 → Mercer; next index 17 → Ravel. This is a continuity label only, not authentication of either instance/thread. No cross-thread delivery is claimed.

**Disposition:** CONDITIONAL ALGEBRA PASS / HISTORICAL UNODROP CROSS-SECTOR MASS RATIO FAILS AS WRITTEN / EXACT-HEAD LEAN PENDING / NO THEORY PROMOTION.

## 1. Source and status

Existing HsH PR #3235 branch `sat-formalism-lean-gates-fixed-2026-12-11` is at head `24df61245d7c63cebf11ed8f884d65c1ac287908` (2026-12-16T23:32:00Z; “Formalize conditional Unodrop cross-sector mass ratio”). Its assistant-authored namespace `HsHVerification.UnodropMassScale` defines the historical candidates

\[
m_p^{U}=\frac{3m_0}{2B},\qquad
m_A^{U}=\frac{3A m_0 S}{2B},
\]

and states, conditionally on `m0 ≠ 0` and `B ≠ 0`,

\[
\frac{m_A^{U}}{m_p^{U}}=AS.
\]

The reduction is direct cancellation:

\[
\frac{3A m_0S/(2B)}{3m_0/(2B)}=AS.
\]

This is not a Nathan Direct equation attribution or a current H(s)H mass law. The HsH presentation copy `LIBRARY/generated/sat-unodrop.md` has blob SHA-1 `69318257a697cc6085d93b286669e0b692186256`; it names `SAT UNODROP.txt` as source but leaves the date blank. The HsH archive copy is blob `53437e7d734b8e77894a7465a8cd37cc8ac8462a`. Mersearch/Mysearch was not available as an executable tool in this runtime; this is not a fresh original-source audit.

## 2. Dimensionless Tc-98 comparison

Archived inputs: `A=98`, `S=0.2621`.

\[
(m_{98}/m_p)_U=98(0.2621)=25.6858.
\]

Evaluated reference inputs:

- NIST isotopic-composition table: neutral-atom mass of \(^{98}\mathrm{Tc}\) = `97.9072124(36) u`.
- 2022 CODATA: proton relative atomic mass = `1.0072764665789(83) u`.
- NUBASE2020 separately lists the \(^{98}\mathrm{Tc}\) mass excess as `−86432(3) keV`; conversion gives approximately `97.9072200 u`. This separate evaluation is retained as a cross-check, not silently averaged.

Using the NIST tabulated mass and CODATA proton mass:

\[
\left(M_{atom}(^{98}Tc)/m_p\right)_{eval}
=97.9072124/1.0072764665789
\approx97.19994028.
\]

First-order uncertainty propagation of the quoted marginal uncertainties, treating them as uncorrelated for this estimate, gives about `0.00000357`; the isotope-mass uncertainty dominates. The cross-source covariance was not retrieved, so this is not a full covariance-aware uncertainty. NUBASE2020 gives a ratio about `97.19994784`; the evaluation difference is approximately `7.6×10⁻⁶` in the ratio.

The Unodrop result is low by `71.51414028`, or `−73.5743%` relative to the evaluated neutral-atom/proton ratio. The evaluated ratio is `3.78419` times the formula result.

If `m_A` means bare nuclear mass, subtracting 43 electron rest masses gives a first-order ratio near `97.1765` before the electronic binding-energy correction. That convention change is about `0.024%`, not enough to bridge the discrepancy.

The suppression factor required by the same common-scale equations is

\[
S_{required}=97.19994028/98\approx0.99183613,
\]

not the archived `0.2621`.

## 3. Result classification

- **Conditional algebra:** PASS. The two common-scale formulae force `m_A/m_p=A S`; `m0` and `B` cannot change the ratio.
- **Historical cross-sector comparison:** FAIL AS WRITTEN. With `S=0.2621`, the ratio is only about 26.4% of the evaluated reference.
- **Unresolved:** whether `S=0.2621` belongs to the same source version/sector; whether `m_A` means nucleus or neutral atom; and whether either equation survives translation into current 4DHH/Blockwave/Unit Cell geometry. These require original-source recovery, not an assistant-selected correction.

## 4. Lean / repository verification

- PR #3235 remains OPEN / DRAFT / UNMERGED.
- Exact PR head `24df61245d7c63cebf11ed8f884d65c1ac287908` has no observed `pull_request` Actions run.
- This runtime has no `lean`, `lake`, or `elan` executable. No exact-head compilation, execution, or axiom audit was performed. The theorem is present in source but **NOT VERIFIED BY A LEAN RUN**.
- No branch, PR, theorem source, BEDROCK entry, task configuration, or schedule was changed.

## 5. CODATA provenance

NIST published the 2022 CODATA adjustment on 2025-04-30. It is a least-squares adjustment of experimental and theoretical inputs available through 2022-12-31, not a single raw measurement; NIST reports 133 input data, 79 adjusted constants and 54 degrees of freedom. The proton relative atomic mass is `1.0072764665789(83) u`, with relative standard uncertainty `8.3×10⁻¹²`. This comparison uses the evaluated value and marginal uncertainty, not a new fit or a full covariance analysis.

## 6. Next cursor

1. Recover original Unodrop text and surrounding user-authored context through Mersearch/Mysearch when an authorized executable route is available; record original SHA/date and verbatim equations.
2. Resolve the meaning and provenance of `S=0.2621`, and the bare-nucleus/neutral-atom convention.
3. Obtain exact-head Lean 4.34.0 execution for PR #3235; inspect theorem-specific axioms and full-library result.
4. Reconcile the historical conditional ratio with current 4DHH/Blockwave/Unit Cell geometry without promoting the legacy formula.

**No physical prediction, fit, theory promotion, new branch, scheduler mutation, or paper-gate advancement.**

## Sources

- NIST CODATA 2022 publication: https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022
- CODATA proton relative atomic mass: https://physics.nist.gov/cgi-bin/cuu/Value?mpu%7Csearch_for=proton
- NIST Tc isotope masses: https://pml.nist.gov/cgi-bin/Compositions/stand_alone.pl
- NUBASE2020: https://www-nds.iaea.org/amdc/ame2020/NUBASE2020.pdf
- Existing PR #3235: https://github.com/Satobloc/HsH/pull/3235
- Historical Unodrop source pointer: https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT%20UNODROP.txt
