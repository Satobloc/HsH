# Scalar-sector first-variation audit: sign discrepancy in archived SAT Lagrangian

**Date:** 2026-12-16  
**Classification:** assistant-derived symbolic calculation from a historical source; not a Nathan Direct equation, not a source correction, not a current H(s)H premise, and not physical validation.

## 1. Source identity and transcription

Historical source: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`, path `2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`, Git blob `9d5db44f16f1f2d853332efd8d91995a37e8d394`.

The source prints the scalar and beta sectors as

\[
L_\theta=\frac12(\nabla\theta_4)^2-\mu^2\cos(3\theta_4),
\qquad
L_\beta=\beta(\nabla_\mu\theta_4)(\nabla^\mu U^\nu)U_\nu,
\]

and gives the summary equation

\[
\Box\theta_4+3\mu^2\sin(3\theta_4)
-\beta\nabla_\mu\big((\nabla^\mu U^\nu)U_\nu\big)=0.
\]

The source file is a summary-form note, does not identify its author, and does not contain the full symbolic derivation it says is available. The source does not define its \(\Box\) convention.

## 2. Conditional first variation of the printed action

Assume:
- a fixed metric and fixed metric-compatible connection;
- constant \(\beta\);
- \(\Box:=\nabla_\mu\nabla^\mu\);
- compactly supported \(\delta\theta_4\), or boundary conditions that remove the displayed surface term.

Metric compatibility gives

\[
(\nabla^\mu U^\nu)U_\nu
=\frac12\nabla^\mu(U_\nu U^\nu).
\]

Set \(Q:=U_\nu U^\nu\). Then

\[
L_\beta=\frac{\beta}{2}(\nabla_\mu\theta_4)\nabla^\mu Q.
\]

Varying \(\theta_4\) while holding \(U\), the metric, and the connection fixed,

\[
\begin{aligned}
\delta_{\theta_4}S
&=\int\left[
\nabla^\mu\theta_4\,\nabla_\mu\delta\theta_4
+3\mu^2\sin(3\theta_4)\delta\theta_4
+\frac{\beta}{2}(\nabla_\mu\delta\theta_4)\nabla^\mu Q
\right]dV\\
&=\int\left[
-\Box\theta_4
+3\mu^2\sin(3\theta_4)
-\frac{\beta}{2}\Box Q
\right]\delta\theta_4\,dV
+\text{boundary}.
\end{aligned}
\]

Thus the coefficient equation is

\[
-\Box\theta_4+3\mu^2\sin(3\theta_4)
-\frac{\beta}{2}\Box(U_\nu U^\nu)=0,
\]

or, after multiplying the whole equation by \(-1\),

\[
\boxed{
\Box\theta_4-3\mu^2\sin(3\theta_4)
+\frac{\beta}{2}\Box(U_\nu U^\nu)=0.
}
\]

## 3. Discrepancy

Under the stated convention and assumptions, the source's displayed summary equation has the opposite signs on the potential and beta terms relative to the kinetic term. Multiplying the whole equation by \(-1\) does not reconcile it. This is a source-versus-derived-first-variation discrepancy, not a correction to the archived source. The undefined \(\Box\) convention and absent promised derivation leave room for a source-side convention or transcription explanation; the issue should remain open pending that evidence.

For a smooth field satisfying the current positive-definite Euclidean unit constraint \(U_\nu U^\nu=1\) pointwise, \(\Box(U_\nu U^\nu)=0\), so this beta contribution vanishes on the constraint surface. The conditional scalar equation then reduces to

\[
\Box\theta_4-3\mu^2\sin(3\theta_4)=0.
\]

That reduction does not resolve the off-shell source discrepancy and does not establish that the historical scalar potential is a current H(s)H premise. The historical \(U_\nu U^\nu=-1\) constraint is a separate signature issue and is not imported into positive-definite (++++) geometry.

## 4. Verification boundary and next step

This is a symbolic first variation only. It uses no measured system or physical dataset. It has **not** been formalized or compiled in Lean in this run. The existing exact-head Lean build for PR #3228 checks only the declarations already present in that PR; it does not check this new variation or the historical-to-Lean translation.

The derivation is recorded as an additive note on the existing dependent review thread: [HsH PR #3228, comment #7783547042](https://github.com/Satobloc/HsH/pull/3228#issuecomment-7783547042). The next mathematical step is to encode the scalar-sector variation with explicit assumptions in the existing Lean branch, compile at the exact head, and compare the formalized statement with the source transcription. No branch, source equation, BEDROCK premise, paper status, or theory status was changed.
