import Mathlib.Analysis.Calculus.DifferentialForm.Basic

/-!
# Blockwave exact-one-form field-strength check

Historical source:
- HsH \`DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt\`
- Git blob \`ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d\`
- Repository commit dated 2026-10-08T02:42:49Z.
- The source is an assistant/NLM compilation, not a Nathan Direct equation.

The source writes a compact phase connection as
\`A_μ = α_* ∇_μ θ\` and its field strength as an antisymmetrized
derivative of \`A\`. On a smooth coordinate patch, with constant \`α_*\`,
this is the differential-form statement \`F = d(α_* dθ)\`.

The theorem below formalizes only that local smooth exact-one-form case.
It does not formalize a global circle-valued phase, nontrivial bundle,
singular/distributional defects, the current \`J\`, or any physical
interpretation of the coupling. A nonzero global winding/holonomy is not
ruled out by the local identity \`d² = 0\`.
-/

namespace HsHVerification

variable {𝕜 E : Type*}
  [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {r : WithTop ℕ∞}

/-- A constant multiple of an exact one-form has zero exterior derivative
under the smoothness assumptions required by Mathlib's \`d² = 0\` theorem. -/
theorem blockwave_exact_one_form_has_zero_field_strength
    (θ : E → E [⋀^Fin 0]→L[𝕜] 𝕜)
    (hθ : ContDiff 𝕜 r θ)
    (hr : minSmoothness 𝕜 2 ≤ r)
    (α : 𝕜) :
    extDeriv (α • extDeriv θ) = 0 := by
  funext x
  rw [extDeriv_smul]
  rw [extDeriv_extDeriv_apply hθ.contDiffAt hr]
  simp

#print axioms blockwave_exact_one_form_has_zero_field_strength

end HsHVerification
