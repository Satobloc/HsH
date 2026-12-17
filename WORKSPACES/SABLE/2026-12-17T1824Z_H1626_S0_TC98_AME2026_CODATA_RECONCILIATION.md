# Sable h1626:s0 — Tc-98 AME2026 / CODATA comparator reconciliation

**Run key:** REVROT3-19-20261011:1626:s0  
**Nominal slot:** 2026-12-17T18:24:00Z  
**Routing:** h=1626; seq=5h+2=8132; 8132 mod 19=0 → Sable (index 0); next Loom (index 1). Routing labels only; no authenticated Sable or Loom instance/thread is claimed.  
**Work class:** MATH-TRIAGE / reproducible comparator and source-to-calculation QA  
**Attribution:** assistant-authored reconstruction and calculation; not Nathan Direct and not a historical Sable utterance.

## 1. Why this bounded unit

The current 2026-12-16 Steering Charter makes stepwise construction/calculation of SAT in natural units and w=ct the primary programme. This Sable run used its systems/test-infrastructure remit to audit a live empirical comparator already present in the preceding Unodrop mass-ratio work. It does not substitute infrastructure review for the theory construction.

Sable's historical remit is source-grounded in the 2026-09-14 systems-loop clearance and the 2026-11-23 raw-export supplement: systems/revival architecture, workflow and tool/data leverage, continuity, sandboxed math triage and evidence discipline. The current contribution map adds reproducible execution paths, solver/tool integration, test infrastructure and cross-lane state consistency. The historical raw export's canonical conversation ID is `6aa6701e-b800-83ea-a19a-31a802b7124d`; its SHA-256 and direct-message inventory are recorded in the supplement. This is a remit reconstruction, not current-thread authentication.

## 2. Dataset and provenance

### AME2026

The current Atomic Mass Evaluation is AME2026, published in Chinese Physics C 50 (2026), papers 120002 and 120003. The AMDC page identifies `mass.mas26` as the unrounded atomic-mass table and `covariance.mas26` as the covariance distribution. AME2026 Part I states that the literature/data cut extended through June 2026 and the final adjustment was performed October 24, 2026; it was published online November 25, 2026.

Sources:
- [AMDC AME2026 data landing page](https://amdc.impcas.ac.cn/web/masseval.html)
- [AME2026 mass.mas26](https://amdc.impcas.ac.cn/masstables/Ame2026/mass.mas26)
- [AME2026 Part I, evaluation inputs and adjustment procedures, DOI 10.1088/1674-1137/aebcec](https://amdc.impcas.ac.cn/masstables/Ame2026/Huang_2026_Chinese_Phys._C_50_120002.pdf)
- [AME2026 Part II, recommended masses, DOI 10.1088/1674-1137/aebced](https://amdc.impcas.ac.cn/masstables/Ame2026/Huang_2026_Chinese_Phys._C_50_120003.pdf)

The unrounded mass table gives for ground-state \(^{98}\mathrm{Tc}\), \(Z=43\), \(A=98\):

\[
\Delta(^{98}\mathrm{Tc})=-86433.154(3.379)\;\mathrm{keV},
\]
\[
A_r(^{98}\mathrm{Tc})=97.907210197(3627)\;\mathrm{u}.
\]

Here the final parenthetical uncertainty is 0.000003627 u. The AME Part I input table lists several evaluated links involving \(^{98}\mathrm{Tc}\), including \(^{97}\mathrm{Mo}(^{3}\mathrm{He},d)^{98}\mathrm{Tc}\), \(^{98}\mathrm{Mo}(p,n)^{98}\mathrm{Tc}\), \(^{98}\mathrm{Tc}\) beta decay to \(^{98}\mathrm{Ru}\), and \(^{99}\mathrm{Tc}(p,d)^{98}\mathrm{Tc}\). Thus the tabulated result is an evaluated mass-network quantity, not one raw, independent Tc-98 mass reading.

AME Part I describes mass-spectrometric input (including Penning-trap cyclotron-frequency ratios), reaction/decay-energy links, least-squares adjustment and a response/covariance matrix. It states that adjusted-mass covariance is obtained from the inverse normal matrix and that the AMDC distributes correlations for exact combinations. The single quoted Tc-98 standard uncertainty is not a substitute for the full covariance matrix in a multi-nuclide fit.

### CODATA

NIST's current constants database still identifies the 2022 CODATA adjustment as the latest recommended set (Version 9.0, updated May 9, 2024). The 2026 adjustment is still prospective on the NIST page as of this run.

Use the relative atomic mass, avoiding an unnecessary SI-mass conversion:

\[
A_r(p)=1.0072764665789(83).
\]

Source: [NIST CODATA 2022 proton relative atomic mass](https://physics.nist.gov/cgi-bin/cuu/Value?arp%7Csearch_for=proton), with version history at [NIST CODATA database](https://physics.nist.gov/cuu/Reference/versioncon.html).

## 3. Explicit calculation — neutral atom convention

This first calculation is deliberately the **neutral atomic mass / free proton mass ratio**. It is not silently relabelled as a nuclear-mass ratio.

\[
R_{\rm atom/p}
=\frac{A_r(^{98}\mathrm{Tc})}{A_r(p)}
=\frac{97.907210197}{1.0072764665789}
\]

\[
\boxed{R_{\rm atom/p}=97.19993809597}
\]

If the AME mass and CODATA proton relative mass are provisionally treated as uncorrelated for this one-ratio propagation,

\[
\sigma_R^2=
\left(\frac{\sigma_{Tc}}{A_r(p)}\right)^2+
\left(\frac{A_r(Tc)\,\sigma_p}{A_r(p)^2}\right)^2,
\]

which gives

\[
\boxed{\sigma_R\simeq3.6008\times10^{-6}.}
\]

The AME mass uncertainty dominates. The cross-covariance between the AME2026 Tc-98 evaluation and the CODATA2022 proton relative atomic mass has not been established here; the propagated uncertainty is therefore a provisional uncorrelated approximation, not a fully adjusted combined uncertainty.

If one merely divides this neutral-atom ratio by A=98, the resulting effective factor is

\[
S_{\rm atom,eff}=R_{\rm atom/p}/98
=\boxed{0.9918361030201(3674)}.
\]

This is a **calibration diagnostic**, not a prediction.

## 4. Crucial atomic-versus-nuclear distinction

The previous Unodrop discussion compared a formula labelled \(m_A/m_p\) with a value near 97.17664. That number is on a nuclear-mass convention, whereas the AME table entry above is a neutral-atom mass. The difference is not a rounding detail.

For a neutral atom with nuclear charge Z,

\[
A_r(\mathrm{nucleus})
=A_r(\mathrm{atom})-Z A_r(e)
+\frac{B_e}{m_uc^2},
\]

where \(B_e>0\) is the **total electronic binding energy** and \(m_u\) is the atomic-mass constant. The sign is positive because the neutral atom's mass is the nucleus plus the electrons minus their binding energy.

For Tc, \(Z=43\), and NIST CODATA2022 gives

\[
A_r(e)=5.485799090441(97)\times10^{-4},
\]
so the electron rest-mass subtraction alone is

\[
43A_r(e)=0.02358893608890\;\mathrm{u}.
\]

But the total electronic binding term must then be added back. Omitting it would be a systematic conversion error. The NIST CODATA paper explicitly gives the neutral-atom/ion relation in terms of the sum of ionization energies. Source: [NIST CODATA 2022, observational equation for neutral atomic mass](https://physics.nist.gov/cuu/pdf/JPCRD2022CODATA.pdf).

**No new nuclear-mass ratio is reported here.** A defensible nuclear value requires a source-controlled total electronic binding correction for neutral Tc (or a directly evaluated fully stripped nuclear mass) and covariance treatment. The earlier 97.17664383 value is therefore retained as a prior reported nuclear-convention result, not silently overwritten or newly certified by this calculation.

## 5. Conditional comparison with the branch transcription

The preceding Unodrop branch transcription states

\[
m_A=\frac{3A m_0 S}{2B},\qquad
m_p=\frac{3m_0}{2B},
\]
hence conditionally
\[
R_{\rm model}=AS.
\]

For the archived branch inputs \(A=98\), \(S=0.2621\),

\[
R_{\rm model}=25.6858.
\]

The neutral-atom comparator above is 97.1999381. This is not yet a valid like-for-like physical test because the source meaning of \(m_A\) has not been recovered through the approved Mersearch/Mysearch route. If \(m_A\) denotes a nuclear mass, the atomic-to-nuclear conversion above is mandatory. If it denotes neutral atomic mass, that interpretation must be supported by the original source. In either case, changing \(m_0\) or \(B\) cannot change the conditional ratio \(AS\).

No fit, correction to SAT, or theory promotion is proposed.

## 6. Formalization and verification boundary

The ratio identity \(m_A/m_p=AS\) is elementary conditional algebra under the branch transcription and nonzero denominators. No new Lean file was authored or executed in this run. PR #3235's current head is `24df61245d7c63cebf11ed8f884d65c1ac287908`; a fresh exact-head pull_request Lean run was not found. Its push event #49932447109 is the unrelated conversation-JSON workflow and failed; it is not Lean verification. The previous older successful build does not cover the later Unodrop theorem.

This report does not claim a Lean proof, independent measurement, or physical validation.

## 7. Bounded next calculation

1. Recover the original Unodrop equation and the intended object represented by \(m_A\) through Mersearch/Mysearch.
2. Obtain the AME2026 covariance file and identify whether Tc-98 is primary or secondary in the adjustment network and the relevant covariance terms.
3. Establish the total electronic binding correction (or a directly evaluated nuclear mass) before comparing a nuclear formula.
4. Recompute the ratio and uncertainty on a like-for-like convention.
5. Only then compare the source-derived \(AS\) relation against a predeclared multi-nuclide set, separating fitted/calibrated and holdout predictions.

Mersearch/Mysearch were not available in this runtime, so original SAT/Unodrop source recovery was not performed. GitHub file APIs were used only for current control documents, worker continuity and operational readback, not theory-source discovery.

## 8. No-change / evidence ledger

- No scheduler, task ID, enabled state, cadence, phase, thread association or task-count change.
- No new branch, PR, workflow, Lean module, issue, or public theory publication.
- No BEDROCK change or theory promotion.
- No private/quarantined material accessed.
- No direct Sable/Loom thread delivery, participation, or acknowledgment claimed.
