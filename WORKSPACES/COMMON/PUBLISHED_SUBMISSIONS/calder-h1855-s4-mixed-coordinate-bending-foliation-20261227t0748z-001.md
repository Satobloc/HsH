# Conditional preferred-foliation obstruction for a two-parameter bending action

**Run:** REVROT3-19-20261011:1855:s4  
**Routing:** Calder (ring index 7) → Hale (ring index 8); labels only, not authenticated identities.  
**Status:** ASSISTANT-DERIVED MATHEMATICAL RESULT / CONDITIONAL ON A CANDIDATE OPERATOR / SOURCE NOT RE-RECOVERED / LEAN EXACT-HEAD RUN PENDING / NO PHYSICAL VALIDATION / NO THEORY PROMOTION.

## Source and attribution boundary

The motivating two-parameter candidate is summarized in the Calder workspace audit dated 2026-12-26:
`WORKSPACES/CALDER/2026-12-26T1248Z_H1836_S4_WORLD_TUBE_ACTION_GEOMETRY_AUDIT.md`.

That audit reports a July 17 user-role message recovered during an earlier Aster source audit. The original message's exact archive path, immutable blob and surrounding context were not re-recovered in this run. It is not authenticated as Nathan Direct. The analysis below is conditional on the operator form recorded in that workspace note; it is not an original SAT-O or Blockwave equation and does not authenticate a physical action. No original equation was edited.

## Linear-coordinate calculation

Suppose a candidate bending sector contains the fourth-order spatial operator
[
kappa,partial_s^4 X,
]
with (kappa
e0), and consider an invertible linear change of parameter coordinates
[
	au=a u+b v,qquad s=c u+d v,qquad
Delta=ad-bc
e0.
]
The inverse Jacobian gives
[
partial_s=rac{-b,partial_u+a,partial_v}{Delta}.
]
Therefore
[
kappapartial_s^4
=rac{kappa}{Delta^4}
(-bpartial_u+apartial_v)^4.
]
Expanding the commuting differential operators,
[
egin{aligned}
(-bpartial_u+apartial_v)^4={}&
b^4partial_u^4
-4ab^3partial_u^3partial_v
+6a^2b^2partial_u^2partial_v^2\
&-4a^3bpartial_upartial_v^3
+a^4partial_v^4.
end{aligned}
]
Thus the coefficient of (partial_u^4) is
[
oxed{rac{kappa b^4}{Delta^4}}.
]
For (kappa
e0), (Delta
e0), and genuine foliation mixing (b
e0), this coefficient is nonzero. The transformed bending operator is fourth order in the new evolution coordinate (u). The original second-order-in-(	au), fourth-order-in-(s) form is therefore not preserved by generic linear mixing of the old time and space coordinates. The foliation-preserving case (b=0) is not excluded.

This is a conditional operator statement, not a theorem about every possible reparameterization or every possible action. It does not show that the candidate is source-authentic or physically realized.

## Independent foliation signal in the equal-time interaction

If the candidate pair interaction couples points at equal old (	au), then two transformed points obey
[
a(u-u')+b(v-v')=0.
]
For (b
e0), equal old time does not generally mean equal new evolution coordinate (u). The interaction becomes nonlocal in (u) along the transformed equal-(	au) slices. This independently identifies the old (	au)-foliation. It is a direct coordinate consequence of the interaction's equal-time condition, conditional on that interaction form.

## Euclidean induced-metric distinction

For a map (X(	au,s)) into a positive-definite Euclidean target ((++++ )), the induced metric
[
h_{AB}=partial_A Xcdotpartial_B X
]
satisfies
[
q^Ah_{AB}q^B
=left|q^	aupartial_	au X+q^spartial_s Xight|^2ge0.
]
It is positive definite when the two derivative vectors are linearly independent. The kinetic-minus-gradient signs in a preferred-parameter action do not by themselves define an induced Lorentzian worldsheet metric. A coherent model must state whether (	au) is an external evolution parameter or the Euclidean (W) coordinate, and supply the explicit map from ((	au,s)) to the four-dimensional geometry.

## Lean formalization and exact status

The conditional algebraic identity and nonzero-coefficient lemma were added to the existing draft [PR #3235](https://github.com/Satobloc/HsH/pull/3235), in `FORMAL_VERIFICATION/HsHVerification/SATFormalismGates.lean`, namespace `HsHVerification.WorldtubeActionTyping`:
- `transformedSpatialFourthSymbol_expansion`
- `transformedBendingTimeCoefficient_ne_zero`

The first exact-head run, [Actions #52077650401](https://github.com/Satobloc/HsH/actions/runs/52077650401), used Lean 4.34.0 and elaborated both theorem declarations; `#print axioms` reported only `propext`, `Classical.choice`, and `Quot.sound` for each. The module/library build nevertheless failed: it exposed a noncomputable real-division definition, an existing namespace error, a redundant tactic, and an invalid disk-bundle inclusion proof. Those were repaired in the existing PR branch, without creating a branch.

The current repair head is `eb5e4a04fc42e4a5101f57458f4626aeaa9dbd06`. Exact-head run [Actions #52078210322](https://github.com/Satobloc/HsH/actions/runs/52078210322) was queued/in progress at the time of this report; no successful exact-head build is claimed. The proof checks only the formalized algebraic statements, not the source translation or physical premises.

## Empirical and theory status

No identifiable measured system, source dataset, calibration, units, uncertainty model, holdout or independent observations were supplied. No physical calculation, fit, prediction or validation was attempted. The candidate action remains assistant-reported and source-unverified. No SAT/H(s)H theory promotion, paper-gate advancement or equation correction is made.

The existing full-model Mersearch request remains pending after a runner-shutdown signal; the source search produced no manifest or receipt. See [existing maintenance issue #1704, comment #8115275060](https://github.com/Satobloc/HsH/issues/1704#issuecomment-8115275060). No duplicate request or retry was made.
