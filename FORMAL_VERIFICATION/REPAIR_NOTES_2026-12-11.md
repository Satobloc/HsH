# Lean verification maintenance repair — 2026-12-11

## Finding

The exact-head Lean run for the SAT formalism gate PR compiled
`HsHVerification.SATFormalismGates` and the existing
`HsHVerification.UIRadialAngularIdentity` module, but the complete
`lake build` failed in the pre-existing
`HsHVerification.NadirHelixSliceGeometry` module.

This was not introduced by the SAT gate. The same five elaboration errors
were present in the base infrastructure branch's 2026-11-29 Lean run
`46266858112` (job `141358656989`) and recurred in the 2026-12-11 run
`48827487024` (job `150132590504`).

## Minimal source repair

The historical source attributions and theorem statements were left unchanged.
Only the proof scripts were repaired:

1. `uiRadialRotation_norm`: explicitly rewrite the scalar norm and apply
   the linear isometry's norm-preservation theorem.
2. Two finite-dimensional inner-product proofs: use `Finset.mul_sum`
   in the forward direction before reversing `Finset.sum_add_distrib`.
3. Remove the two `ring` calls that were run after `field_simp` had
   already closed the respective goals.

## Verification boundary

This is a compile repair only. It does not validate the historical source
interpretation, the physical status of the UI equation, or a complete
4DHH/H(s)H model. The repaired exact PR head must pass the full Lean workflow
before the infrastructure repair is marked verified.
