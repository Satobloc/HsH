# Hale h1726:s8 — Unodrop arithmetic and Universal Indicatrix audit

**Date:** 2026-12-21  
**Status:** assistant-derived source audit and mathematical analysis; not a Nathan Direct theory statement, physical measurement, independent review, or BEDROCK promotion.

## Source and provenance

Primary source inspected directly at `Satobloc/SAT_THEORY_ARCHIVE_2023-25`, `SAT UNODROP.txt`.

- Source blob SHA-1: `53437e7d734b8e77894a7465a8cd37cc8ac8462a`
- Archive `main` commit at inspection: `3ea3bc2fcc1e3dcdf635c74829b84358cf16a149`
- HsH presentation copy: `LIBRARY/generated/sat-unodrop.md`, blob SHA-1 `69318257a697cc6085d93b286669e0b692186256`.

The archive file is a long evaluation prompt plus an embedded assistant-generated sequence of benchmark narratives. Its “Master Lagrangian” transcription is malformed/ambiguous (`κ F_b raid` and damaged summation/indices); it is not presently an executable action from which field equations can be derived. The HsH presentation copy explicitly labels Unodrop a Tier III trial candidate and says the historical archive is the source of truth.

No callable Mersearch action was exposed in this runtime. The known original file was fetched by exact repository/path, not discovered through GitHub code search. No claim of a Mersearch search is made.

## Arithmetic check 1 — proton/electron ratio

The source's embedded Test 1 gives:

\[
\mu=\frac{3}{2B^5},\qquad B\approx0.24177
\]

Direct evaluation:

\[
B^5=0.0008260608739456557
\]

\[
\mu=1815.8468065861703.
\]

The same source quotes a target of `1836.152673` and says a “Holonomy Bridge” correction of approximately `0.0082%` supplies the match. A multiplicative correction of either sign and that magnitude gives:

\[
1815.6979071\quad\text{or}\quad1815.9957060,
\]

not `1836.152673`.

The correction required to reach the quoted target from the displayed formula is approximately `+1.1182588%`, not `0.0082%`. Equivalently, with no correction the required value of \(B\) is approximately `0.2412328757`, not `0.24177`.

This is a dimensionless arithmetic consistency check of the source's own formula and numbers. It does not use a physical dataset or independently validate a mass prediction. The source does not provide a derivation of \(B\) from the stated \(S^3/\Gamma\) geometry or a derivation of the Holonomy Bridge correction in the inspected passage.

## Arithmetic check 2 — technetium-98 example

The source supplies \(Q=294\), \(m_0=1.0073\times10^{-27}\,\mathrm{kg}\), \(B=0.24177\), \(S=0.2621\), and:

\[
m_{\rm linear}=\frac{Qm_0}{2B},\qquad
m_{\rm eff}=S\,m_{\rm linear}.
\]

Substitution gives:

\[
m_{\rm linear}=6.1245439881\times10^{-25}\,\mathrm{kg}
\]

\[
m_{\rm eff}=1.6052429793\times10^{-25}\,\mathrm{kg}.
\]

The source's quoted result is \(1.6257\times10^{-25}\,\mathrm{kg}\), about `1.2744%` above the value obtained from its displayed inputs. The suppression factor needed for that quoted result, holding the other displayed inputs fixed, is approximately `0.26544017`, not `0.2621`.

Again, this is arithmetic on supplied historical inputs, not a fresh nuclear-mass calculation or comparison against an independently retrieved measured dataset. No experimental validation is claimed.

## Universal Indicatrix — exact geometric underdetermination

The source defines:

\[
y(\lambda)=r(\lambda)R(\lambda)x_0,\qquad R(\lambda)\in SO(4),
\]

with \(x_0\) a fixed unit vector, and suggests that observed trajectories may be inverted to recover both \(r\) and \(R\).

The radius is recoverable for \(r\geq0\):

\[
r(\lambda)=\|y(\lambda)\|.
\]

But \(R\) is not uniquely recoverable from a single generated point. Choose coordinates with \(x_0=e_4\). For every \(Q\in SO(3)\), define:

\[
S_Q=\begin{pmatrix}Q&0\\0&1\end{pmatrix}\in SO(4).
\]

Then \(S_Qx_0=x_0\), so:

\[
r(RS_Q)x_0=rRx_0=y.
\]

Thus all rotations in the right coset \(R\,\mathrm{Stab}(x_0)\) produce the same \(y\). The stabilizer is isomorphic to \(SO(3)\), of dimension three. Since \(\dim SO(4)=6\) and \(\dim S^3=3\), the point map has a three-dimensional rotational fibre. At \(r=0\), every \(R\in SO(4)\) maps to the origin.

The same ambiguity persists for a smooth path: a smooth \(\lambda\)-dependent stabilizer rotation can change \(R(\lambda)\) without changing \(y(\lambda)\).

The velocity makes the invisible directions explicit. Let \(\Omega=R^TR'\in\mathfrak{so}(4)\). For unit \(x_0\):

\[
y'=R\big(r'x_0+r\Omega x_0\big),
\]

and because \(x_0\cdot\Omega x_0=0\),

\[
\|y'\|^2=(r')^2+r^2\|\Omega x_0\|^2.
\]

Only \(\Omega x_0\) is visible in the point trajectory. Components of \(\Omega\) in the stabilizer algebra, satisfying \(\Omega x_0=0\), are invisible. The point path therefore does not determine all six instantaneous rotation components.

**Consequence:** the inversion claim needs an additional frame/readout, multiple independent vectors, or an explicit gauge-fixing/dynamical condition. These are alternatives, not assumptions already supplied by the generator equation. A single trajectory determines a curve in \(\mathbb R^4\), not a unique \(SO(4)\) orientation history.

This is a mathematical/geometric analysis, not a physical identification of the UI with a measured system.

## Formalization and execution status

- Lean 4/Mathlib compilation: **not run**. `lean`, `lake`, and `elan` were not installed in the available runtime.
- No claim of formal verification.
- The stabilizer/coset argument is an ordinary mathematical derivation from the stated \(SO(4)\) generator and unit-vector assumption.
- Translation to a physical model, the meaning of \(r\), and the proposed interpretation of the six rotations remain separate open questions.

## Bounded conclusion

The Unodrop source is useful historical material and contains a concrete geometric generator, but it is not yet a well-formed, source-complete SAT action. Its embedded proton/electron arithmetic does not reproduce its own quoted target from the displayed \(B\) and correction. Its Universal Indicatrix inversion statement is underdetermined by a three-dimensional \(SO(3)\) stabilizer.

No physical calculation, external measurement, independent review, Lean run, theory promotion, or manuscript advancement occurred. The next calculation-first step is to recover a current 4DHH source-defined action with exact source provenance, then derive its Euclidean (++++) equations and distinguish it from this historical Unodrop evaluation prompt.
