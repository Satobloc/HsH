# Meridian h1944:s15 — conditional Euler–Lagrange audit of the 2025 Blockwave source

**Publication amendment:** supersedes only the malformed LaTeX line break in the (T)-equation display in the initial publication at [issue #3557](https://github.com/Satobloc/HsH/issues/3557). Mathematical content and source classification are unchanged.

**Status:** assistant-derived symbolic reconstruction from a recovered historical source transcription. This is not Nathan Direct, not a corrected historical equation, not a Lean result, and not physical validation.

## Source custody

The source-fidelity record is [Hale h1943:s8](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-30T2324Z_s8_hale.md).

The 2025 Blockwave source is embedded in `HsH/ROOT_ARCHIVE/Blockwave Theory overview - raw.json`, with source closing date 2025-09-12. Raw conversation JSON SHA-256:

`576b4d4b2923fd983ab6f9f8fdabd3714a2f321443cc000c2bd0abbfa02a60e5`

Embedded source-text snapshot SHA-256:

`8b0b16ae4ed46f272b97e2269be96187a4a6a6c102c0b89b646c9597654b6c93`

The hash identifies the recovered text snapshot, not original standalone upload bytes. The separate 2026-10-08 assistant/NLM Blockwave compilation is not used here.

## Historical source equations used

The source transcription gives

\[
\mathcal L_T=\lambda(x)\left(\partial_\mu T\,\partial^\mu T+1\right),
\]

\[
\begin{aligned}
\mathcal L_{\psi,\theta}={}&
\frac{f_\psi^2}{2}(\partial_\mu\psi)(\partial^\mu\psi)
+\frac{f_\theta^2}{2}(\partial_\mu\theta)(\partial^\mu\theta)\\
&-\Lambda_\psi^4(1-\cos\psi)-V_\theta(\theta)
-g\Lambda_g^4\sin\theta\cos\psi ,
\end{aligned}
\]

\[
\mathcal L_{\rm coupling}
=\eta\,\partial_\mu T\,J^\mu_\psi
+\xi\,\partial_\mu T\,J^\mu_\theta,
\]

\[
J^\mu_\psi=f_\psi^2\partial^\mu\psi,\qquad
J^\mu_\theta=f_\theta^2\partial^\mu\theta.
\]

It also states the proposed/imposed relation

\[
\Box T\simeq\alpha(\partial\theta)^2.
\]

The source-fidelity record correctly classifies that last relation as not derived from the displayed action.

## Conditional variation

Assumptions for this calculation:
- fixed metric and its compatible covariant derivative;
- \(f_\psi,f_\theta,\eta,\xi,g,\Lambda_\psi,\Lambda_g\) are constants;
- \(J_\psi,J_\theta\) have the displayed definitions and no additional \(T\)-dependence;
- variations vanish at the boundary, so the integrated boundary term is zero.

Variation with respect to the multiplier gives the original constraint:

\[
(\partial T)^2=-1.
\]

Variation with respect to \(T\), integrating by parts, gives

\[
\boxed{
\nabla_\mu\left(2\lambda\nabla^\mu T
+\eta J^\mu_\psi
+\xi J^\mu_\theta
\right)=0.
}
\]

Using the source definitions of the currents, this is

\[
2\nabla_\mu(\lambda\nabla^\mu T)
+\eta f_\psi^2\Box\psi
+\xi f_\theta^2\Box\theta=0.
\]

The scalar-field Euler–Lagrange equations are

\[
\boxed{
f_\psi^2\Box\psi+\eta f_\psi^2\Box T
+\Lambda_\psi^4\sin\psi
-g\Lambda_g^4\sin\theta\sin\psi=0,
}
\]

\[
\boxed{
f_\theta^2\Box\theta+\xi f_\theta^2\Box T
+V_\theta'(\theta)
+g\Lambda_g^4\cos\theta\cos\psi=0.
}
\]

These equations follow from the displayed Lagrangian under the listed assumptions and source sign convention. They are an assistant reconstruction, not verbatim equations recovered from a separately preserved original Blockwave file.

## Consequence for the proposed \(\Box T\) relation

The \(T\)-equation contains the multiplier term \(\nabla_\mu(\lambda\nabla^\mu T)\) and divergences of both source currents. The displayed action therefore does not, by itself, yield the stated \(\Box T\simeq\alpha(\partial\theta)^2\) relation.

Obtaining that relation would require additional constitutive assumptions, a further field equation, or a separately justified reduction. None is supplied by the displayed action excerpt. Coefficient dimensions and normalization are also not sufficiently specified here to solve for \(\Box T\) or compare the terms dimensionally.

This is a finding about what follows from the displayed action, not a claim that no possible extension could produce the proposed relation.

## Signature boundary

The historical source constraint is Lorentzian in character. Under the current BEDROCK positive-definite Euclidean (++++) direction, if \(T\) is a real scalar,

\[
g^{\mu\nu}\partial_\mu T\partial_\nu T
=\lVert dT\rVert_g^2\geq0.
\]

Thus the historical condition \((\partial T)^2=-1\) has no real solution in that positive-definite geometry.

This does not invalidate the historical Lorentzian source. It prevents silently importing its unit-timelike constraint into the current Euclidean construction. Replacing \(-1\) by \(+1\) would be a new candidate constraint requiring its own derivation, not a transcription correction.

## Formalization and evidence limits

- No Lean 4/Mathlib execution is claimed. `lean` and `lake` were not present in the execution environment.
- Existing PR #2951 concerns a local exact-one-form identity from the separate 2026-10-08 assistant/NLM compilation; it does not formalize this 2025 source variation.
- No physical fixture, dataset, fit, prediction, CODATA calculation, or independent measurement was used.
- The historical source's original standalone bytes were not recovered; the equations above derive from the embedded text snapshot and its recorded provenance.
- No theory-status change or BEDROCK promotion is proposed.

## Next discriminating work

Recover the original Blockwave source context and its metric/sign conventions; type every coefficient and field dimension; then decide whether the historical Lorentzian model is retained as a separate family or admits an explicitly defined projection into the current Euclidean geometry. Any proposed projection must specify domain, codomain, metric/signature, field reality conditions, and composition behavior.
