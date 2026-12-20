# Multi-mode 4DHH curvature bound: phase-orbit sharpness and domain dependence

**Status:** ASSISTANT-DERIVED MATHEMATICAL RESULT / CURRENT EUCLIDEAN 4DHH CANDIDATE ONLY. Not a Nathan Direct equation, physical calculation, measurement, or theory promotion.

## Source construction

The current positive-definite 4DHH geometry candidate uses
\[
\gamma(s)=\bigl(s,A_1\sin(k_1s+\phi_1),A_2\sin(k_2s+\phi_2),A_3\sin(k_3s+\phi_3)\bigr),
\]
with length parameter \(s\), amplitudes \(A_i\) in length units, wavenumbers \(k_i\) in inverse-length units, and phases \(\phi_i\). The source artifact explicitly distinguishes this Euclidean re-embedding from the historical Lorentzian SAT-O1 action.

Source: https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/SANDBOXED_PAPERS/POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md
Current source blob: 8f4b7ad3036d288edcb9e05baddbf233de4a5c16

## Exact curvature identity

Set
\[
p_i=A_i k_i\cos\psi_i,\quad q_i=-A_i k_i^2\sin\psi_i,\quad
P=\sum_i p_i^2,\quad Q=\sum_i q_i^2,\quad R=\sum_i p_iq_i,
\]
where \(\psi_i=k_is+\phi_i\). Then \(v=(1,p_1,p_2,p_3)\), \(a=(0,q_1,q_2,q_3)\), and the Euclidean Gram formula gives
\[
\kappa(s)^2=\frac{(1+P)Q-R^2}{(1+P)^3}
=\frac{Q-R^2/(1+P)}{(1+P)^2}.
\]
Since \(P,Q\geq0\) and \(R^2\geq0\),
\[
\boxed{\kappa(s)^2\leq Q\leq
K^2:=\sum_{i=1}^3 A_i^2k_i^4.}
\]
Thus \(K\) is a valid global curvature upper bound on any parameter domain.

## Sharpness is a phase-orbit question

For \(K>0\), equality \(\kappa(s)=K\) occurs exactly when every active mode (\(A_i k_i^2\ne0\)) is at quadrature:
\[
k_is+\phi_i\equiv\frac{\pi}{2}\pmod\pi.
\]
Define the phase orbit on the active-mode torus
\[
\Theta(s)=(k_1s+\phi_1,\ldots,k_ms+\phi_m)\pmod\pi
\]
and its closure \(C_I=\overline{\{\Theta(s):s\in I\}}\). The supremum of curvature is \(K\) iff the quadrature point \((\pi/2,\ldots,\pi/2)\) lies in \(C_I\). It is an attained maximum only if the orbit itself reaches that point.

For \(I=\mathbb R\), if the active wavenumbers are rationally independent (no nonzero integer relation \(\sum_i n_i k_i=0\)), the phase orbit is dense on the torus, so \(\sup_s\kappa(s)=K\). The supremum need not be attained. If the wavenumbers are rationally dependent, the orbit closure is a proper subtorus coset; the quadrature point may or may not lie in it, and the supremum can be strictly below \(K\).

This rational independence is an arithmetic property of wavenumbers, not statistical independence of observations or random phases.

## Correction to the single-mode statement

For one mode,
\[
\kappa(s)=\frac{|A|k^2|\sin(ks+\phi)|}
{(1+A^2k^2\cos^2(ks+\phi))^{3/2}}
\leq |A|k^2.
\]
The bound is attained on \(I=\mathbb R\) when \(k\ne0\), but not necessarily on an arbitrary bounded interval \(I\). The earlier unqualified phrase “global maximum” therefore needs the domain condition; without it, \(|A|k^2\) is an upper bound.

## Finite-core consequence

For the existing Bishop-frame tube, \(J=1-\boldsymbol\kappa\cdot y\). Hence \(rK<1\) is a sufficient local condition for \(J>0\) throughout \(\|y\|<r\), regardless of phase-orbit sharpness. This remains local and does not establish global injectivity or exclude nonlocal self-intersections.

## Relation to continuous phase locking

If all active modes have equal wavenumber, the phase orbit is a one-dimensional periodic orbit. Simultaneous quadrature then requires the active phase offsets to agree modulo \(\pi\). Thus a continuous phase-locking condition alone does not guarantee that the multi-mode bound \(K\) is attained; the actual offset condition matters. This is a conditional mathematical consequence, not a new interpretation of the historical SAT-O1 wording.

## Verification and epistemic limits

- Analytic derivation: completed in the accompanying Workshop Relay report.
- Lean 4/Mathlib: not compiled. The existing PR #3235 contains related SAT algebra and phase-locking modules, but no exact-head workflow run is presently associated with its head.
- Numerical/empirical validation: none; no physical parameter values or dataset were used.
- Global tube embedding: unresolved.
- Source translation: the Euclidean curve is an assistant-derived re-embedding of the historical sinusoidal shape, not the original Lorentzian SAT-O1 action.
- No BEDROCK or manuscript status is changed by this result.
