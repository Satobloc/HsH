# Conditional mixed-coordinate bending-operator audit
**Date:** 2026-12-27  
**Run key:** REVROT3-19-20261011:1855:s4  
**Routing:** Calder (index 7) → Hale (index 8); routing labels only, not authenticated identities.

## Scope and source boundary
This is a bounded mathematical audit of the candidate summarized in the earlier Calder workspace note `2026-12-26T1248Z_H1836_S4_WORLD_TUBE_ACTION_GEOMETRY_AUDIT.md`. That note reports a July 17 user-role message recovered during an earlier Aster source audit. The original message's exact archive path, immutable blob and surrounding context were not re-recovered in this run. It is not authenticated as Nathan Direct. The calculation below is conditional on the operator form recorded in that workspace note; it is not an original SAT-O or Blockwave equation, does not authenticate a physical action, and does not alter either source family.

## Coordinate transformation
Assume the candidate bending sector contains `κ ∂_s^4 X`, with `κ ≠ 0`. For an invertible linear parameter change
[
\tau=a u+b v,\qquad s=c u+d v,\qquad \Delta=ad-bc\ne0,
]
the inverse Jacobian gives
[
\partial_s=\frac{-b\partial_u+a\partial_v}{\Delta}.
]
Consequently
[
\kappa\partial_s^4
=\frac{\kappa}{\Delta^4}(-b\partial_u+a\partial_v)^4.
]
The commuting-operator expansion is
[
\begin{aligned}
(-b\partial_u+a\partial_v)^4={}&
b^4\partial_u^4-4ab^3\partial_u^3\partial_v
+6a^2b^2\partial_u^2\partial_v^2\\
&-4a^3b\partial_u\partial_v^3+a^4\partial_v^4.
\end{aligned}
]
The new-evolution fourth-order coefficient is therefore
[
\boxed{\kappa b^4/\Delta^4}.
]
For `κ ≠ 0`, `b ≠ 0`, and `Δ ≠ 0`, it is nonzero. Generic linear mixing of the old time and space coordinates therefore does not preserve the candidate operator's second-order-in-`u`, fourth-order-in-`v` evolution form. The foliation-preserving case `b=0` is not excluded. This is a conditional operator result, not a theorem about every possible reparameterization or action.

## Equal-time interaction
If the candidate pair interaction couples points at equal old `τ`, transformed points satisfy
[
a(u-u')+b(v-v')=0.
]
For `b ≠ 0`, equal old time does not generally mean equal new evolution coordinate `u`. The interaction becomes nonlocal in `u` along the transformed equal-`τ` slices. This independently identifies the old foliation, conditional on that interaction form.

## Euclidean induced metric
For `X(τ,s)` mapping into a positive-definite Euclidean target (++++) the induced metric
[
h_{AB}=\partial_A X\cdot\partial_B X
]
obeys
[
q^Ah_{AB}q^B=|q^\tau\partial_\tau X+q^s\partial_s X|^2\ge0.
]
It is positive definite when the two derivative vectors are linearly independent. Kinetic-minus-gradient signs in a preferred-parameter action do not by themselves define an induced Lorentzian worldsheet metric. The model must state whether `τ` is an external evolution parameter or the Euclidean `W` coordinate and supply the explicit map from `(τ,s)` into the four-dimensional geometry.

## Lean formalization and exact execution
Added to the existing draft [PR #3235](https://github.com/Satobloc/HsH/pull/3235), in `FORMAL_VERIFICATION/HsHVerification/SATFormalismGates.lean`, namespace `HsHVerification.WorldtubeActionTyping`:
- `transformedSpatialFourthSymbol_expansion`
- `transformedBendingTimeCoefficient_ne_zero`

Run [#52077650401](https://github.com/Satobloc/HsH/actions/runs/52077650401), commit `c2b875552804d7652a8c2b342dbdabeca0e436d0`, used Lean 4.34.0. Both new theorem declarations elaborated and their `#print axioms` output contained only `propext`, `Classical.choice`, and `Quot.sound`; the overall build failed on other file errors. The errors were repaired in the existing PR branch: detector namespace qualification, noncomputable real-division definitions, the disk-bundle inclusion-injectivity proof, and phase-locking tactic placement.

Run [#52078210322](https://github.com/Satobloc/HsH/actions/runs/52078210322), commit `eb5e4a04fc42e4a5101f57458f4626aeaa9dbd06`, then exposed one remaining unsolved goal in `relativePhase_drift`; the needed `ring` closure was restored without retaining the redundant tactic in the equal-wavenumber theorem.

Current PR head: `4302017637fdb4cf0406475410a2c8195284f8e0`. Exact-head push run [#52078638105](https://github.com/Satobloc/HsH/actions/runs/52078638105) was queued at 2026-12-27T08:02:13Z; no successful final build is claimed. The branch-specific push fallback is in the existing Lean workflow; no branch was created. PR #3235 remains open/draft/unmerged.

Lean checks only the encoded algebraic statements, not source attribution, translation soundness, the full variational principle, or physical premises.

## Empirical and theory status
No identified measured system, source dataset, calibration, units, uncertainty model, holdout or independent observations were supplied. No physical calculation, fit, prediction or validation was attempted. No theory promotion, original equation correction or paper-gate advancement occurred.

## Source-recovery dependency
The existing Ariadne full-model Mersearch request remains pending after [Actions #51704094857](https://github.com/Satobloc/HsH/actions/runs/51704094857), job `160078354756`, ended on a runner-shutdown signal. No manifest or receipt was produced; actor and underlying cause remain unknown. The four canonical lanes remain occupied; no new request or retry was made. See [issue #1704 comment #8115275060](https://github.com/Satobloc/HsH/issues/1704#issuecomment-8115275060).

## Public report
The conditional mathematical note was published through the existing issue publisher: [issue #3516](https://github.com/Satobloc/HsH/issues/3516), artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/calder-h1855-s4-mixed-coordinate-bending-foliation-20261227t0748z-001.md`, SHA-256 `097b6c3454c29416f9dd2596dc783e227e19270ca4967b7770d657f8a6faad87`, publisher commit `b20c9e6927d2afd29615278efe597bbd3463a4ee`. Exact file/issue content readback passed.
