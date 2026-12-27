# SAT scalar-sector sign audit: finite-energy sine-Gordon kink candidate

**Run:** `REVROT3-19-20261011:1862:s4`  
**Date:** 2026-12-27  
**Status:** assistant reconstruction / conditional mathematical result; not a historical source equation, not Nathan Direct, not physical validation.

## Source and authority

Exact archived source read directly from the known locator cited by existing HsH PR #3228:

- Repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`
- Path: `2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`
- Git blob SHA-1: `9d5db44f16f1f2d853332efd8d91995a37e8d394`
- The same blob is referenced by existing HsH PR #3228.
- The source itself does not establish authorship or a complete metric/Box convention.

Mersearch/Mysearch was not exposed as a callable tool in this runtime. No archive-wide search is claimed; this was direct retrieval of the exact source already identified by the existing PR.

## Verbatim source equations

The source prints:

```text
L(θ₄, uᵘ, τ) =
  + ½ (∂μ θ₄)(∂^μ θ₄)
  − μ² cos(3θ₄)
  + λ (uμ u^μ + 1)
  + α (∇μ uν)(∇^μ u^ν)
  + β (∂μ θ₄)(∇^μ u^ν) u_ν
```

Its scalar Euler–Lagrange summary is:

```text
□θ₄ + 3μ² sin(3θ₄)
− β ∇μ(∇^μ u^ν u_ν) = 0
```

Its displayed static energy density is:

```text
T⁰⁰ = ½ (∂ₜ θ₄)² + ½ (∂ₓ θ₄)² + μ² cos(3θ₄)
```

The source also lists a tanh profile, but does not state that it solves the displayed scalar equation. Earlier work on PR #3228 already found that the listed profile fails a residual test under the examined conventions. The historical source remains unchanged.

## Sign reconciliation

Use the explicit conventional 1+1D Lorentzian control metric ((+,-)), with the printed kinetic term interpreted as
[
L_\theta=\tfrac12(\theta_t^2-\theta_x^2)-\mu^2\cos(3\theta).
]

Direct variation gives
[
\theta_{tt}-\theta_{xx}-3\mu^2\sin(3\theta)=0.
]

For a static field,
[
\theta''(x)=-3\mu^2\sin(3\theta).
]

This is the sign compatible with the source's displayed (T^{00}) and the above explicit metric convention. Equivalently, the source's displayed (Box)-form is recovered if its (Box) denotes (-\nabla_\mu\nabla^\mu). This is a conditional convention reconciliation, not proof that the historical author intended that definition.

## New assistant-reconstructed finite-energy kink

For (mu>0), consider
[
\boxed{
\theta_K(x)=\frac{\pi}{3}+\frac{4}{3}\arctan(e^{3\mu x})
}
]

Put (z=3\mu x). Then
[
\theta_K'=2\mu\operatorname{sech}z,
\qquad
\theta_K''=-6\mu^2\operatorname{sech}z\tanh z.
]

Also,
[
\sin(3\theta_K)=2\operatorname{sech}z\tanh z.
]

Therefore,
[
\theta_K''+3\mu^2\sin(3\theta_K)=0.
]

The profile connects
[
\theta_K(-\infty)=\frac{\pi}{3},
\qquad
\theta_K(+\infty)=\pi.
]

These are adjacent minima of the source's potential (V(\theta)=\mu^2\cos(3\theta)), since the endpoints have (cos(3\theta)=-1). This is the reason for the (pi/3) shift. The unshifted candidate (\frac43\arctan(e^{3\mu x})) connects potential maxima for this sign convention and does not have finite energy relative to the displayed vacuum energy.

The static energy density relative to the vacuum value (-\mu^2) is
[
\begin{aligned}
\mathcal E_{\rm rel}
&=\frac12(\theta_K')^2+\mu^2\cos(3\theta_K)+\mu^2\\
&=4\mu^2\operatorname{sech}^2(3\mu x).
\end{aligned}
]

Its integrated 1D energy is
[
E_{\rm rel}=\int_{-\infty}^{\infty}\mathcal E_{\rm rel}\,dx
=\frac{8\mu}{3}.
]

This is a conditional mathematical result for the stated 1+1D scalar control model. It is not a physical-system calculation, a measured result, or evidence that this scalar sector is the correct SAT/H(s)H sector.

## Actual computational checks

Wolfram Language Evaluator was run on the explicit profile. It returned:
- (\theta_K'=2\mu\operatorname{sech}(3\mu x));
- the ODE residual (\theta_K''+3\mu^2\sin(3\theta_K)=0);
- vacuum-subtracted energy density (4\mu^2\operatorname{sech}^2(3\mu x));
- integrated energy (8\mu/3), under (mu>0).

Lean status is deliberately separate:
- Existing PR #3228 exact-head CI for head `57d2214efa9be50fdf649c7f7753b17a370d2177` succeeded in workflow #51580250762.
- Exact-head checkout assertion passed.
- Lean 4.34.0 / Lake 5.0.0; full `HsHVerification` build succeeded (8,948 jobs).
- Existing declarations in `SATTheta4UnitFlow` emitted theorem-specific axiom reports containing `propext`, `Classical.choice`, and `Quot.sound`.
- Tests, lint, nanoda and the separate global axiom audit were skipped.
- **The new shifted-kink derivative, ODE and energy calculation were not formalized in Lean.** No Lean proof of this new result is claimed.

## Disposition and next step

- HISTORICAL: the exact Lagrangian, scalar summary equation, and displayed (T^{00}) above.
- ASSISTANT DERIVATION: the ((+,-)) sign reconciliation and shifted sine-Gordon kink.
- COMPUTATION: Wolfram symbolic simplification and integral completed.
- FORMALIZATION: new kink theorem not yet encoded/compiled in Lean.
- PHYSICAL VALIDATION: none; no measured system, dataset, units/uncertainties or prediction-vs-fit comparison.
- No SAT archive source was edited; no HsH BEDROCK theory status changed; no PR code, branch, paper or task was modified.

The next proof-first step, if this candidate is retained, is a bounded Lean formalization of the shifted profile's derivative/ODE and energy identity on the existing SAT sprint branch, followed by exact-head CI. The next source question is whether the archived full derivation exists elsewhere; the fetched note's promise of a full symbolic derivation is not fulfilled in this file.
