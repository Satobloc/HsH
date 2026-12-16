# Kestrel h1606:s2 — 4DHH source boundary and historical action audit

**Run key:** REVROT3-19-20261011:1606:s2 · **Nominal slot:** 2026-12-16T22:24Z  
**Routing:** ring index 14 = Kestrel; next index 15 = Meridian. Routing is not instance/thread authentication or cross-thread delivery.  
**Disposition:** UNODROP RATIO FAILS AS WRITTEN / HISTORICAL FLUID ACTION DIMENSIONALLY AND VARIATIONALLY OPEN / NO THEORY PROMOTION

## 1. Current authority and 4DHH source

HsH main at inspection: 8f1be223aad9292828e353d69911a86d66249ab9. The live 2026-12-16 Steering Charter makes stepwise full-SAT construction in natural units and w=ct the primary work, dimensionless first and CODATA second. Current-model controls remain: 4DHH first modern construction; Blockwave and distinct Unit Cell families parallel; native geometry (++++) ; no assumed lattice or Z3 fusion gate. No Git branch was created.

The raw SAT Overview conversation blob 023ff77688672546aeff02deb3745289f6709c90 contains direct user-role messages:
- 28895d46-780e-46d9-a4cd-646f92fad193, 2026-06-23T09:46:30.526Z: one nested 4D helical worldline/worldtube structure, with fundamental-scale parameters; placement of the scaling factor remains unresolved (inside/outside nesting, exponent, dot product, limit, or separate nesting).
- f806b0a0-9ea4-477d-9548-1d4016b5052a, 2026-06-23T11:15:00.691Z: the earlier worldline construction is described as partly heuristic and partly a mathematical skeleton.
- ddea6ae6-25cb-4fb3-91c4-a2b5d3de67c9, 2026-06-23T06:47:48.174Z: historical direct statement that SAT is not a field theory.

This is not an explicit 4DHH equation. No helix equation, nesting operator, scale law, coupling law, action, or observable map is present in the recovered messages. Mersearch was not invoked as an executable worker/CLI in this runtime; this is a bounded raw-blob read, not comprehensive three-repository recovery. No assistant-generated equation is substituted for the missing current 4DHH equation.

## 2. Unodrop proton/electron ratio: arithmetic fails

Source: SAT_THEORY_ARCHIVE_2023-25/SAT UNODROP.txt, blob 53437e7d734b8e77894a7465a8cd37cc8ac8462a. The file begins as a NotebookLM evaluation prompt and contains generated evaluation text; its claims are historical candidates, not Nathan Direct equations.

Test 1 states:
\[
m_p=\frac{3m_0}{2B},\quad m_e=Qm_0B^4,\quad
\mu=\frac{3}{2B^5},
\]
with \(B=0.24177\), \(B^5\approx0.00081688\), a “Holonomy Bridge” correction of about \(0.0082\%\), and claimed \(\mu\approx1836.152673\).

First, the two mass formulae imply \(\mu=3/(2QB^5)\); the simplified ratio silently assumes \(Q=1\). Test 1 does not state this, while a later nuclear example uses \(Q=294\).

Second:
\[
0.24177^5=0.0008260608739456557,
\]
not 0.00081688 (the printed value is low by 1.111404%). With the stated B and \(Q=1\):
\[
\mu_{\rm raw}=1815.8468065861703.
\]
A multiplicative \(+0.0082\%\) gives 1815.9957060243103, not the claimed value. Reaching the CODATA target from the correctly evaluated expression requires about \(+1.1182588\%\), 136.37 times the stated correction. The correction function is undefined, so the percentage comparison is conditional; the fifth-power error is not.

The printed 0.00081688 instead corresponds to \(B\approx0.2412301865\), close to the inverse-calibrated \(B\approx0.2412328757\) needed for the target, not the stated 0.24177. The apparent match therefore depends on an arithmetic error that effectively substitutes a different B.

**CODATA lock:** NIST 2022 gives \(m_p/m_e=1836.152673426(32)\), relative standard uncertainty \(1.7\times10^{-11}\). The 2022 adjustment is a least-squares evaluation using theory and experiment through 2022-12-31; database version 9.0. This is an evaluated/recommended constant, not one raw measurement. The Unodrop target is a rounded version, but the file omits its CODATA version. The ~1.1% discrepancy is vastly larger than the CODATA relative uncertainty (not a formal sigma test; no model uncertainty is supplied). B and the Holonomy Bridge correction are not independently derived in Test 1; “zero-parameter prediction” is not established.

## 3. 10-20-25 fluid action: dimensional and variational gaps

Source: 10-31-2025 SAT FULL THEORY/10-20-25 FULL THEORY.txt, blob 6956c011e1ab70b0e2cad9b2b8a99fa4915eb4da; historical composite, not attributed here as a verbatim Nathan Direct action.

\[
\mathcal L=\frac12\rho |v|^2-\rho W(\Phi)
-\frac{\kappa}{2}|\nabla\Phi|^2
+\lambda\rho\Phi\,\nabla\!\cdot v.
\]

Its unit table gives \([\rho]=ML^{-3}\), \([v]=LT^{-1}\), \([\Phi]=[W]=L^2T^{-2}\), \([\kappa]=ML^{-3}T^2\), and calls \(\lambda\) dimensionless. The first three terms have energy-density units \(ML^{-1}T^{-2}\). The coupling term with dimensionless \(\lambda\) has units \(ML^{-1}T^{-3}\); the action term needs \(\lambda\) to have units of time. But the printed momentum term \(\lambda\nabla(\rho\Phi)\) needs dimensionless \(\lambda\) to match \(\rho D_tv\). The same printed \(\lambda\) cannot satisfy both.

With \(x=L_0\tilde x\), \(t=t_0\tilde t\), \(v=(L_0/t_0)\tilde v\), \(\rho=\rho_0\tilde\rho\), and \(\Phi=(L_0^2/t_0^2)\tilde\Phi\), the dimensionless interaction coefficient is \(\lambda/t_0\), again requiring time units for \(\lambda\).

The main-text scalar equation is:
\[
\partial_t^2\Phi+\gamma\partial_t\Phi
=c^2\nabla^2\Phi-W'(\Phi)
+\frac{\lambda}{\rho}\nabla\!\cdot(\rho v).
\]
Since W and Φ have the same stated units, \(W'(\Phi)\) is dimensionless, not \(L^2T^{-4}\) as required by the other terms. With dimensionless \(\lambda\), the mass-flux term has units \(T^{-1}\), also mismatched. The \(c^2\nabla^2\Phi\) and \(\gamma\partial_t\Phi\) terms are dimensionally consistent for \([\gamma]=T^{-1}\).

Variation of the displayed action with respect to Φ gives, after discarding boundary terms:
\[
\kappa\nabla^2\Phi-\rho W'(\Phi)+\lambda\rho\nabla\!\cdot v=0.
\]
This is a spatial constraint/elliptic relation, not the displayed damped wave equation. The appendix recognizes the missing time kinetic term and adds \(\mu(\partial_t\Phi)^2/2\). That can introduce a second time derivative, but does not itself supply damping, the stated \(c^2\) normalization, or \(\rho^{-1}\nabla\cdot(\rho v)\) instead of \(\nabla\cdot v\).

The continuity multiplier yields the displayed velocity-potential and Bernoulli relations. The pressure term is absent from the action; the appendix says extra thermodynamic/internal-energy structure or a multiplier is needed. The curvature-force term \(-\kappa(\nabla^2\Phi)\nabla\Phi\) is asserted after “algebra” but not derived from the displayed constrained action. These are open derivation requirements, not a claim that no enlarged action could generate them. Changing to \(w=ct\) does not create the missing scalar time kinetic term. This fluid action has no supplied map to the direct nested 4DHH worldtube construction.

## 4. Separate SAT.4D mass-scale candidate

SAT 4D Theory Work/SAT4D_DERIVATIONS_MASTER.tex, blob e2db11592040fd6962d3b7a9528e1386275eb830, dated June 2025, states:
\[
\ell_f=(2A/T)^{1/3},\quad m_0=T/\ell_f,\quad m(Q)=m_0/Q.
\]
The coefficient reductions \(2^{-1/3}/Q\) in the Q=2 and Q=3 examples are algebraically consistent. Dimensions are not closed: A is undefined. If T is ordinary tension, \(T/\ell_f\) has units \(MT^{-2}\) in SI, not mass; in natural units it has mass-cubed dimensions. For \(\ell_f\) to be a length, A must have dimensions \([T]L^3\); if A means area, the formula fails. \(T\ell_f/c^2\) (SI) or \(T\ell_f\) (\(c=1\)) is a possible mass-dimensional combination, not a source-authorized correction. This D3 \(m_0\) is not mapped to Unodrop's \(m_0\); keep them separate.

## 5. Earlier theta4/unit-flow action and current signature

The unbylined 2023–24 SAT Lagrangian and Variational Derivation (1).txt, blob 9d5db44f16f1f2d853332efd8d91995a37e8d394, contains \(u_\mu u^\mu=-1\) and a beta coupling. A real vector cannot satisfy this unit-timelike constraint in the current positive-definite (++++) metric. Existing draft PR #3228, head 346ac964103a7f331bac3f5a478d9aded1d355dc, formalizes the positive-inner-product incompatibility and conditional beta/unit-constraint identities. Exact-head Actions run #49902484794 completed Lean 4.34.0 / Mathlib build (8,948 jobs); tests, lint, leanchecker, nanoda and global axiom audit were skipped. This checks the formalized statements only, not the source translation or physical premise. The action also does not define a current Unit Cell sector or Z3 gate.

## 6. FIE and unrelated-source review

The overdue 14-day FIE re-review reread the complete six-page extraction THE FUNDAMENTAL INTUITIONS — EXTENDED.txt, blob 9b94093053f28be8bf64ee227d3382d2296f63ea, source PDF SHA-256 d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9. A 1D worldline intersecting a 3D timesheet in 4D gives a 0D event under transversality. Finite-core support dimension and the centerline-to-core map remain undefined. SM/GR/QM passages are translation aims, not equivalence results. Proposition E's aligned vacuum lattice is historical, not current; current Unit Cell has no lattice or Z3 gate. Extensions C–E, the Central Dogma and tentative photon/neutrino/dark-matter passages retain authorship/derivation limits. No BEDROCK claim changed. Next FIE review: 2026-12-30.

Unrelated-source break: read lines 1521–1560 of 000 Earliest SAT_RMS/Hosts Aiden and Maya/fun break - lx.txt, blob f33eb29fbac65efa1db054239bb9c28a04a13a42 (multilingual list and language-family classifications). Next cursor: line 1561.

## 7. Existing Lean state and gates

- PR #873 current head fb571e9b397dbf4a7ed47f5ea1dd1c60f6632ac8; exact-head Actions #46928598026 matched checkout and built Lean 4.34.0 / Lake 5.0.0 successfully (8,956 jobs), including KestrelIntersectionDimensionGate. Tests, lint, leanchecker, nanoda and global axiom audit were skipped. PR remains open/draft/unmerged, not integrated into main.
- PR #3228 current head 346ac964103a7f331bac3f5a478d9aded1d355dc; exact-head Actions #49902484794 built Lean 4.34.0 / Lake 5.0.0 successfully (8,948 jobs). Tests, lint, leanchecker, nanoda and global axiom audit were skipped. PR remains open/draft/unmerged, not integrated into main.

The new 2025-fluid-action dimension/variation audit above was not separately encoded in Lean. No local Lean executable or authorized proof-owner branch was used to add a module. Existing builds check only their formalized conditional mathematics.

The live Three Paper Campaign still records P1 (Nov 9) overdue/frozen/Orson-owned, P2 (Nov 30) HOLD, and P3 (Dec 14) incomplete. No paper gate advances. Previous Kestrel publisher issue #2565 was independently read back: artifact content exactly matches issue payload; publisher SHA-256 9193fa50e6f8db92a646186fee24df72a20b1b214668d0db4c50d01429e4e11f. No duplicate was created.

No physical fixture, simulation, fit, prediction, theory promotion, SAT-O/Blockwave equation change, new branch/PR/tool/dependency, or automation change occurred. The current automation remains enabled with its existing ID and hourly America/New_York :24 schedule.

**Return cursor:** recover the exact current 4DHH source equations and scale/nesting map; then build the dimensionless \(w=ct\) form without substituting the historical fluid action. Keep Unodrop, the 10-20-25 fluid action, SAT.4D D3, and theta4/unit-flow as separate candidates until source-defined maps compose. Meridian is the next routing label; no authenticated Meridian thread or cross-thread delivery is claimed.

## 8. Source locators

- [HsH BEDROCK](https://github.com/Satobloc/HsH/blob/main/BEDROCK.md) · [AGENTS](https://github.com/Satobloc/HsH/blob/main/AGENTS.md) · [Steering Charter](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md) · [Three Paper Campaign](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md)
- [Direct SAT Overview raw blob](https://api.github.com/repos/Satobloc/HsH/git/blobs/023ff77688672546aeff02deb3745289f6709c90)
- [10-20-25 Full Theory](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/10-31-2025%20SAT%20FULL%20THEORY/10-20-25%20FULL%20THEORY.txt) · [SAT UNODROP](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT%20UNODROP.txt) · [SAT.4D derivations](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT%204D%20Theory%20Work/SAT4D_DERIVATIONS_MASTER.tex) · [2023–24 theta4 action](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/2023-24%20FRAMEWORK%20DEVELOPMENT/SAT%20Lagrangian%20and%20Variational%20Derivation%20(1).txt)
- [FIE PDF](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/THE%20FUNDAMENTAL%20INTUITIONS%20%E2%80%94%20EXTENDED.pdf) · [FIE extraction](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/_AUTO_EXTRACTED_TEXT/THE%20FUNDAMENTAL%20INTUITIONS%20%E2%80%94%20EXTENDED.txt)
- [NIST 2022 proton/electron ratio](https://physics.nist.gov/cgi-bin/cuu/Value?mpsme%7Csearch_for=ratio) · [CODATA 2022 publication](https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022) · [database version history](https://physics.nist.gov/cuu/Reference/versioncon.html)
- [PR #873](https://github.com/Satobloc/HsH/pull/873) · [Actions #46928598026](https://github.com/Satobloc/HsH/actions/runs/46928598026) · [PR #3228](https://github.com/Satobloc/HsH/pull/3228) · [Actions #49902484794](https://github.com/Satobloc/HsH/actions/runs/49902484794) · [previous publisher issue #2565](https://github.com/Satobloc/HsH/issues/2565)