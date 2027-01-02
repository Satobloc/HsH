# NIST/AME2020 reference-data addendum — Unodrop Tc-98 benchmark

**Date:** 2027-01-02  
**Relationship:** Supplemental to [HsH issue #3459 — Unodrop arithmetic and Universal Indicatrix audit](https://github.com/Satobloc/HsH/issues/3459); this is a new reference-data comparison, not a replacement or duplicate of that arithmetic audit.  
**Status:** REFERENCE-DATA CROSS-CHECK / B-TYPING ISSUE IDENTIFIED / NO THEORY PROMOTION

## 1. Provenance

The historical candidate remains SAT UNODROP.txt in Satobloc/SAT_THEORY_ARCHIVE_2023-25, fetched at archive commit 5456f494f9828d8b8d3f97702fce831b8e636867, blob SHA-1 53437e7d734b8e77894a7465a8cd37cc8ac8462a. The document body labels its evaluation prompt March 20, 2026. The exact file was located through the existing Mersearch request workshop-relay-24-standalone-sat-unodrop-20261219t013636z-001; its run manifest records the source commit. No new Mersearch query was run, and no raw source authorship beyond the file itself is inferred.

The current HsH rebuild seed, [SAT_DIMENSIONLESS_REBUILD_2026-12-11.md](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/SAT_DIMENSIONLESS_REBUILD_2026-12-11.md), keeps \(B_0=3/(4\pi)\) distinct from a calibrated proton/bundle response \(B_p\). This addendum tests whether the Unodrop Tc-98 arithmetic is consistent with that distinction.

## 2. Reference data

NIST lists the neutral-atom relative mass of technetium-98 as

\[
M_A(^{98}\mathrm{Tc})=97.9072124(36)\ {\rm u}.
\]

Source: [NIST Atomic Weights and Isotopic Compositions — Tc](https://physics.nist.gov/cgi-bin/Compositions/stand_alone.pl?ascii=ascii&ele=Tc). The proton/electron reference used below is NIST's 2022 CODATA value [1836.152673426(32)](https://physics.nist.gov/cgi-bin/cuu/Value?mpsme%7Csearch_for=ratio).

Using the 2022 CODATA atomic mass constant,

\[
1\ {\rm u}=1.66053906892(52)\times10^{-27}\ {\rm kg},
\]

gives

\[
M_A=1.6257875131925\times10^{-25}\ {\rm kg}.
\]

Source: [NIST 2022 CODATA recommended values](https://physics.nist.gov/cuu/pdf/JPCRD2022CODATA.pdf), which also supplies the electron mass used in the approximate bare-nucleus conversion.

The quoted atomic-mass standard uncertainty is \(0.0000036\ {\rm u}\), corresponding to approximately \(5.98\times10^{-33}\ {\rm kg}\) after conversion. The model-input uncertainties are not supplied, so this experimental uncertainty cannot be used as a complete model-comparison uncertainty.

## 3. Re-evaluation of the displayed Unodrop equation

The historical source gives

\[
Q=3A=294,\quad
m_0\simeq1.0073\times10^{-27}\ {\rm kg},\quad
S\simeq0.2621,
\]

\[
m_{\rm eff}=\frac{Qm_0}{2B}S.
\]

Direct substitution yields:

| \(B\) | \(m_{\rm eff}\) (kg) | Residual against NIST neutral-atom mass |
|---|---:|---:|
| \(B_0=3/(4\pi)=0.238732414638\) | \(1.6256677824364\times10^{-25}\) | \(-0.0073645\%\) |
| \(B_{\rm stable}=0.24177\) | \(1.6052429792778\times10^{-25}\) | \(-1.2636666\%\) |

The source's quoted \(1.6257\times10^{-25}\ {\rm kg}\) is numerically reproduced by \(B_0\), not by the explicitly stated \(B_{\rm stable}=0.24177\) used in its proton/electron benchmark. The document does not say whether the change of \(B\) is intentional or an inconsistent substitution.

With the stated \(m_0,Q,S\), the \(B\) required to match the neutral-atom mass is \(0.238714833\), close to \(B_0\). The \(S\) required at \(B_0\) is \(0.2621193\), close to the supplied \(0.2621\). These are inverse/calibration values unless the source independently derives \(B_0\), \(m_0\), and \(S\) without using the Tc-98 target.

## 4. Atomic mass is not bare nuclear mass

The Unodrop section calls the example a “heavy nucleus mass” but does not specify whether its output is an atomic mass or a bare nuclear mass.

AME2020 gives the conversion

\[
M_N=M_A-Zm_e+B_e(Z),
\]

where the approximate total electron binding energy is

\[
B_e(Z)=14.4381Z^{2.39}
+1.55468\times10^{-6}Z^{5.35}\ {\rm eV}.
\]

For \(Z=43\), this approximation gives \(B_e\simeq116.597\ {\rm keV}\). Using the CODATA electron mass and the stated conversion gives an approximate bare-nuclear mass of

\[
M_N\simeq1.6253978882\times10^{-25}\ {\rm kg}.
\]

On this readout, the \(B_0\) result is \(+0.0166048\%\) high, while the \(B_{\rm stable}\) result is about \(1.24\%\) low. AME2020 notes that the precision of calculated total electron-binding corrections is not well established; this bare-nucleus value is therefore an approximate comparator, not a new high-precision measurement.

Source: [AME2020 Part II, DOI 10.1088/1674-1137/abddaf](https://doi.org/10.1088/1674-1137/abddaf).

## 5. Cross-sector interpretation

The proton/electron relation in the same Unodrop prompt is

\[
\frac{m_p}{m_e}=\frac{3}{2B^5}.
\]

Against the NIST 2022 CODATA value \(1836.152673426(32)\), this relation requires \(B_p=0.241232875657\) when inverted. The displayed \(B_{\rm stable}=0.24177\) gives \(1815.846806586\) before the source's \(0.0082\%\) correction; that correction is far too small to close the gap. The separate \(B_0\) gives \(1934.346649507\).

The two Unodrop benchmarks therefore do not support treating \(B\) as one untyped scalar. Their arithmetic is compatible with distinct roles—\(B_0\) for the Tc-98 baseline and a proton/bundle response near \(B_p\)—but the source does not provide the map between them. The current rebuild's response-functional proposal is a useful type distinction, not yet a derived constitutive law.

## 6. Epistemic limits

- The NIST/CODATA and NIST isotope values are standard reference data, not new measurements made here.
- The model's \(m_0\), \(S\), and \(B\) uncertainties and independent geometric derivations are absent from the tested Unodrop passage.
- The source does not define the atomic-versus-nuclear readout.
- The numerical agreement using \(B_0\) is a retrodictive arithmetic match, not a blind prediction or independent validation.
- No physical dataset was fitted, no measured system was newly observed, and no CODATA value was used as a model input except when explicitly calculating the inverse \(B_p\).
- Lean 4/Mathlib was **not run** for this calculation: lean, lake, and elan are absent from this runtime. Existing PR #3228 CI concerns a separate historical Lagrangian and does not verify these equations.
- No BEDROCK equation, branch, PR, paper gate, or theory status was changed.

**Disposition:** preserve the Unodrop equations verbatim; keep \(B_0\), \(B_{\rm stable}\), and \(B_p\) separately typed; recover the independent derivation of \(S\) and \(m_0\); and specify whether the Tc-98 observable is atomic or nuclear before claiming a mass prediction.