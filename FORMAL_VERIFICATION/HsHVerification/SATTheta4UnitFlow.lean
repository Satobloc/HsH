import Mathlib

/-!
SAT scalar / unit-flow Lagrangian audit.

Historical source:
  Satobloc/SAT_THEORY_ARCHIVE_2023-25/
  2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt
  Git blob: 9d5db44f16f1f2d853332efd8d91995a37e8d394

The source writes the interaction
  beta * (partial_mu Theta4) * (nabla^mu U^nu) * U_nu
alongside the unit-timelike constraint U_mu U^mu = -1.

In a metric-compatible connection this contraction is
  (beta/2) * partial_mu Theta4 * nabla^mu (U_nu U^nu).
Thus it vanishes on fields satisfying the differentiated unit constraint.
After integration by parts it is a boundary term minus
  (beta/2) * (U_nu U^nu + 1) * box(Theta4),
which can be absorbed into a freely varying local multiplier field,
provided that multiplier is genuinely local and the boundary conditions
justify discarding the divergence. The divergence current is field-dependent
off shell because it contains (U_nu U^nu + 1).

This module formalizes only the finite-dimensional, pointwise algebraic
consequence and the multiplier-coefficient rearrangement. It does not
formalize covariant differentiation, boundary conditions, the full
Euler-Lagrange system, a 4D worldtube geometry, or physical validity.
-/

namespace HsHVerification.SATTheta4UnitFlow

variable {ι : Type*} [Fintype ι]

/-- Derivative of the diagonal-metric norm of a vector field in one
    coordinate direction, in an orthonormal diagonal frame. The product
    order matches the beta contraction below; commutativity of ℝ identifies
    this with the usual differentiated quadratic norm. -/
def normDerivative (eps U : ι → ℝ) (dU : ι → ι → ℝ) (mu : ι) : ℝ :=
  2 * ∑ nu, eps nu * dU mu nu * U nu

/-- The archived beta interaction, represented in an orthonormal
    diagonal frame with metric signs eps. -/
def betaCoupling (eps dTheta U : ι → ℝ)
    (dU : ι → ι → ℝ) (beta : ℝ) : ℝ :=
  beta * ∑ mu, eps mu * dTheta mu *
    (∑ nu, eps nu * dU mu nu * U nu)

/-- If the differentiated unit-norm constraint vanishes in every
    coordinate direction, the archived beta coupling vanishes. -/
theorem beta_coupling_vanishes_on_unit_constraint
    (eps dTheta U : ι → ℝ) (dU : ι → ι → ℝ) (beta : ℝ)
    (hUnitDerivative : ∀ mu, normDerivative eps U dU mu = 0) :
    betaCoupling eps dTheta U dU beta = 0 := by
  have hProjection : ∀ mu, (∑ nu, eps nu * dU mu nu * U nu) = 0 := by
    intro mu
    have h := hUnitDerivative mu
    have h' : (2 : ℝ) * (∑ nu, eps nu * dU mu nu * U nu) = 0 := by
      simpa [normDerivative] using h
    rcases mul_eq_zero.mp h' with htwo | hsum
    · norm_num at htwo
    · exact hsum
  simp [betaCoupling, hProjection]

/-- The bulk multiplier coefficient after integration by parts can
    be rewritten by redefining the local constraint multiplier.
    The boundary-term step itself is not formalized here. -/
theorem beta_multiplier_redefinition
    (lambda beta boxTheta constraint : ℝ) :
    lambda * constraint - (beta / 2) * boxTheta * constraint =
      (lambda - (beta / 2) * boxTheta) * constraint := by
  ring


/-- A positive diagonal metric in four real dimensions assigns a
    nonnegative squared norm to every vector. -/
def positiveDiagonalNormSq4 (w u : Fin 4 → ℝ) : ℝ :=
  ∑ i, w i * (u i) ^ 2

/-- No real four-vector has squared norm -1 under strictly positive
    diagonal metric weights. This checks the Euclidean signature
    incompatibility of the archived unit-timelike constraint in this
    explicitly represented diagonal-frame case. -/
theorem positiveDiagonalNormSq4_ne_neg_one
    (w u : Fin 4 → ℝ) (hw : ∀ i, 0 < w i) :
    positiveDiagonalNormSq4 w u ≠ -1 := by
  have hnonneg : 0 ≤ positiveDiagonalNormSq4 w u := by
    unfold positiveDiagonalNormSq4
    exact Finset.sum_nonneg fun i hi =>
      mul_nonneg (le_of_lt (hw i)) (sq_nonneg (u i))
  intro h
  rw [h] at hnonneg
  norm_num at hnonneg

/-- The signature obstruction is not an artifact of diagonal coordinates:
    in any real inner-product space, no vector has squared norm -1. -/
theorem real_inner_self_ne_neg_one
    {E : Type*} [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u : E) : inner ℝ u u ≠ -1 := by
  have hnonneg : 0 ≤ inner ℝ u u := real_inner_self_nonneg
  intro h
  rw [h] at hnonneg
  norm_num at hnonneg


/-- A single aggregate (global) constraint does not imply its pointwise
    counterpart. This finite counterexample models the logical gap between
    varying one global multiplier and independently varying a local multiplier;
    it is a pure mathematical witness, not a physical dataset or spacetime
    discretization. -/
theorem global_sum_zero_does_not_imply_pointwise_zero :
    ∃ f : Fin 2 → ℝ, (∑ i, f i) = 0 ∧ f 0 ≠ 0 := by
  let f : Fin 2 → ℝ := fun i => if i.val = 0 then 1 else -1
  refine ⟨f, ?_, ?_⟩
  · norm_num [f, Fin.sum_univ_succ]
  · norm_num [f]



/-- After integrating the beta interaction by parts, its contribution
    to the u-field variation is proportional to u and can be absorbed
    into the local multiplier coefficient. This is only the algebraic
    coefficient rewrite; the covariant variation and boundary argument
    are not formalized by this theorem. -/
theorem u_variation_beta_multiplier_shift
    (alpha lambda beta boxTheta boxU u : ℝ) :
    -2 * alpha * boxU + 2 * lambda * u - beta * boxTheta * u =
      -2 * alpha * boxU + 2 * (lambda - (beta / 2) * boxTheta) * u := by
  ring

#print axioms HsHVerification.SATTheta4UnitFlow.u_variation_beta_multiplier_shift


/-- Algebraic residual at the exact test point for the archived tanh profile.
    The analytic evaluations theta'' = -(pi/4) * mu^2 and
    3*mu^2*sin(3*theta) = -3*mu^2 are derived outside Lean.
    This theorem checks only that their difference is nonzero for mu != 0;
    it does not formalize the differentiation or source-to-model translation. -/
noncomputable def tanhProfileResidual (mu : ℝ) : ℝ :=
  (Real.pi / 4 - 3) * mu ^ 2

theorem tanh_profile_residual_ne_zero (mu : ℝ) (hmu : mu ≠ 0) :
    tanhProfileResidual mu ≠ 0 := by
  unfold tanhProfileResidual
  apply mul_ne_zero
  · have hpi : Real.pi < 4 := Real.pi_lt_four
    have hquarter : Real.pi / 4 < 1 := by nlinarith
    linarith
  · exact pow_ne_zero 2 hmu

#print axioms HsHVerification.SATTheta4UnitFlow.tanh_profile_residual_ne_zero

end HsHVerification.SATTheta4UnitFlow

/-!
These kernel axiom reports are emitted during this module's compilation,
even if an unrelated required target later fails and skips the workflow's
repository-wide axiom-audit stage. They report dependencies of the two
formalized declarations only; they do not audit the correctness of the
historical-to-Lean translation or the physical premises.
-/
#print axioms HsHVerification.SATTheta4UnitFlow.beta_coupling_vanishes_on_unit_constraint
#print axioms HsHVerification.SATTheta4UnitFlow.beta_multiplier_redefinition
#print axioms HsHVerification.SATTheta4UnitFlow.positiveDiagonalNormSq4_ne_neg_one
#print axioms HsHVerification.SATTheta4UnitFlow.real_inner_self_ne_neg_one


/-!
## Separate Euclidean unit-flow projection candidate

The archived Blockwave attachment (HsH blob
`ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d`) prints the Lorentzian pair

`u^μ u_μ = -1`, `P^μ{}_ν = δ^μ{}_ν + u^μ u_ν`.

The following is **not** a correction to that original and does not supply
a Wick rotation or a physical signature map. It defines a separate candidate
for a real positive-definite (++++) model: choose a Euclidean unit vector u
and project onto its orthogonal hyperplane. The theorem conditions are
mathematical assumptions, not a physical identification of u.
-/ 

namespace HsHVerification.EuclideanUnitFlowProjector

/-- Euclidean inner product on four real coordinates. -/
def euclideanDot4 (x y : Fin 4 → ℝ) : ℝ :=
  ∑ i : Fin 4, x i * y i

/-- Candidate orthogonal projection onto the hyperplane perpendicular to
a separately specified Euclidean unit flow u. -/
def euclideanProjector (u x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  fun i => x i - euclideanDot4 u x * u i

/-- The projected vector is orthogonal to a unit flow. -/
theorem euclideanProjector_orthogonal
    (u x : Fin 4 → ℝ)
    (hu : euclideanDot4 u u = 1) :
    euclideanDot4 u (euclideanProjector u x) = 0 := by
  let d : ℝ := euclideanDot4 u x
  have hnorm : (∑ i : Fin 4, u i * u i) = 1 := by
    simpa [euclideanDot4] using hu
  have hsum : (∑ i : Fin 4, u i * (d * u i)) = d := by
    calc
      (∑ i : Fin 4, u i * (d * u i))
          = ∑ i : Fin 4, d * (u i * u i) := by
              apply Finset.sum_congr rfl
              intro i hi
              ring
      _ = d * (∑ i : Fin 4, u i * u i) := by
              rw [← Finset.mul_sum]
      _ = d := by
              rw [hnorm]
              ring
  change (∑ i : Fin 4, u i * (x i - d * u i)) = 0
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib, hsum]
  dsimp [d, euclideanDot4]
  ring

/-- The Euclidean unit-flow projector is idempotent: P ∘ P = P. -/
theorem euclideanProjector_idempotent
    (u x : Fin 4 → ℝ)
    (hu : euclideanDot4 u u = 1) :
    euclideanProjector u (euclideanProjector u x) =
      euclideanProjector u x := by
  have horth := euclideanProjector_orthogonal u x hu
  funext i
  change euclideanProjector u x i -
    euclideanDot4 u (euclideanProjector u x) * u i =
    euclideanProjector u x i
  rw [horth]
  ring

/-- The projector annihilates its unit-flow direction. -/
theorem euclideanProjector_unit_zero
    (u : Fin 4 → ℝ)
    (hu : euclideanDot4 u u = 1) :
    euclideanProjector u u = 0 := by
  funext i
  change u i - euclideanDot4 u u * u i = 0
  rw [hu]
  ring

/-- Vectors already perpendicular to u are fixed by the projector. -/
theorem euclideanProjector_fixes_orthogonal
    (u x : Fin 4 → ℝ)
    (hux : euclideanDot4 u x = 0) :
    euclideanProjector u x = x := by
  funext i
  change x i - euclideanDot4 u x * u i = x i
  rw [hux]
  ring


/-- The range of the Euclidean unit-flow projector is exactly the
orthogonal hyperplane perpendicular to the chosen unit vector.
This identifies the image of the explicit projection map; it does not
identify the vector with a physical flow or worldtube direction. -/
theorem euclideanProjector_range_iff
    (u y : Fin 4 → ℝ)
    (hu : euclideanDot4 u u = 1) :
    (∃ x, euclideanProjector u x = y) ↔ euclideanDot4 u y = 0 := by
  constructor
  · rintro ⟨x, rfl⟩
    exact euclideanProjector_orthogonal u x hu
  · intro hy
    refine ⟨y, ?_⟩
    exact euclideanProjector_fixes_orthogonal u y hy

#print axioms euclideanProjector_range_iff

#print axioms euclideanProjector_orthogonal
#print axioms euclideanProjector_idempotent
#print axioms euclideanProjector_unit_zero
#print axioms euclideanProjector_fixes_orthogonal

end HsHVerification.EuclideanUnitFlowProjector


/-!
## Signature-parametric diagonal orthogonal projector

This separates the common linear-algebraic projection from the choice of
ambient signature. sigma = 1 gives the Euclidean unit-vector case;
sigma = -1 gives the unit-timelike Lorentzian control. The diagonal
weights eps specify the ambient bilinear form. This is a mathematical
comparison lemma only: it supplies no physical map between the two
geometries and does not change the native (++++) model.
-/

namespace HsHVerification.SignatureParametricUnitProjector

/-- Diagonal symmetric bilinear form on four real coordinates. -/
def diagonalDot4 (eps x y : Fin 4 → ℝ) : ℝ :=
  ∑ i : Fin 4, eps i * x i * y i

/-- Projection along a normalized non-null vector of squared norm sigma.
The condition sigma^2 = 1 specializes the coefficient 1/sigma to
sigma, covering the two unit-normalizations ±1. -/
def diagonalUnitProjector
    (eps : Fin 4 → ℝ) (sigma : ℝ) (u x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  fun i => x i - sigma * diagonalDot4 eps u x * u i

/-- Bilinearity in the second argument for subtraction of a multiple
of the distinguished vector. -/
theorem diagonalDot4_sub_multiple
    (eps u x : Fin 4 → ℝ) (a : ℝ) :
    diagonalDot4 eps u (fun i => x i - a * u i) =
      diagonalDot4 eps u x - a * diagonalDot4 eps u u := by
  unfold diagonalDot4
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib]
  congr 1
  calc
    (∑ i : Fin 4, eps i * u i * (a * u i)) =
        ∑ i : Fin 4, a * (eps i * u i * u i) := by
          apply Finset.sum_congr rfl
          intro i hi
          ring
    _ = a * (∑ i : Fin 4, eps i * u i * u i) := by
          rw [Finset.mul_sum]

/-- The projected vector is orthogonal to the normalized direction. -/
theorem diagonalUnitProjector_orthogonal
    (eps : Fin 4 → ℝ) (sigma : ℝ) (u x : Fin 4 → ℝ)
    (hsigma : sigma ^ 2 = 1)
    (hu : diagonalDot4 eps u u = sigma) :
    diagonalDot4 eps u (diagonalUnitProjector eps sigma u x) = 0 := by
  unfold diagonalUnitProjector
  rw [diagonalDot4_sub_multiple]
  calc
    diagonalDot4 eps u x -
        (sigma * diagonalDot4 eps u x) * diagonalDot4 eps u u =
      diagonalDot4 eps u x -
        sigma ^ 2 * diagonalDot4 eps u x := by
          rw [hu]
          ring
    _ = 0 := by
          rw [hsigma]
          ring

/-- Idempotence: projecting twice is the same as projecting once. -/
theorem diagonalUnitProjector_idempotent
    (eps : Fin 4 → ℝ) (sigma : ℝ) (u x : Fin 4 → ℝ)
    (hsigma : sigma ^ 2 = 1)
    (hu : diagonalDot4 eps u u = sigma) :
    diagonalUnitProjector eps sigma u
      (diagonalUnitProjector eps sigma u x) =
        diagonalUnitProjector eps sigma u x := by
  have horth := diagonalUnitProjector_orthogonal
    eps sigma u x hsigma hu
  funext i
  simp [diagonalUnitProjector, horth]

/-- The image of the signature-parametric projector is exactly the
orthogonal hyperplane to the normalized direction. -/
theorem diagonalUnitProjector_range_iff
    (eps : Fin 4 → ℝ) (sigma : ℝ) (u y : Fin 4 → ℝ)
    (hsigma : sigma ^ 2 = 1)
    (hu : diagonalDot4 eps u u = sigma) :
    (∃ x, diagonalUnitProjector eps sigma u x = y) ↔
      diagonalDot4 eps u y = 0 := by
  constructor
  · rintro ⟨x, rfl⟩
    exact diagonalUnitProjector_orthogonal eps sigma u x hsigma hu
  · intro hy
    refine ⟨y, ?_⟩
    funext i
    simp [diagonalUnitProjector, hy]

#print axioms diagonalUnitProjector_orthogonal
#print axioms diagonalUnitProjector_idempotent
#print axioms diagonalUnitProjector_range_iff

end HsHVerification.SignatureParametricUnitProjector


/-!
## Source-level beta-variation audit

The archived action contains
  beta * (partial_mu theta) * (nabla^mu u^nu) * u_nu.
For a metric-compatible connection, varying u^mu gives
  partial L / partial u^mu = beta * (nabla^nu theta) * (nabla_nu u_mu),
  partial L / partial (nabla_nu u^mu) = beta * (nabla^nu theta) * u_mu.
After covariant integration by parts, the two first-derivative terms cancel,
leaving -beta * (box theta) * u_mu, up to the overall Euler-Lagrange sign
convention. The boundary term and covariant-calculus steps are not formalized
here; the following checks their finite-dimensional coefficient algebra.

The archived source's printed u-equation instead contains
  beta * partial^nu theta * (nabla_mu u_nu + nabla_nu u_mu).
The pointwise witness below satisfies the Lorentzian unit constraint and its
differentiated constraint in one direction, while the printed term is nonzero
and the variational coefficient is zero. This is a mathematical source-audit
counterexample, not a physical fixture or an empirical result.
-/

namespace HsHVerification.SATTheta4UnitFlow.BetaVariationAudit

/-- The beta term printed in the archived u Euler-Lagrange summary,
represented in a diagonal metric with signs eps. dU mu nu is nabla_mu u^nu. -/
def sourceBetaVariationSummary
    (eps gradTheta : Fin 4 → ℝ)
    (dU : Fin 4 → Fin 4 → ℝ)
    (beta : ℝ) (mu : Fin 4) : ℝ :=
  beta * ∑ nu : Fin 4,
    gradTheta nu * (dU mu nu + eps nu * eps mu * dU nu mu)

/-- The coefficient obtained from the Euler-Lagrange formula for the
displayed beta interaction, after the product rule and covariant integration
by parts. This definition records the cancellation; it does not formalize
the divergence theorem or boundary conditions. -/
def betaVariationFromLagrangian
    (eps gradTheta : Fin 4 → ℝ)
    (dU : Fin 4 → Fin 4 → ℝ)
    (u : Fin 4 → ℝ)
    (beta boxTheta : ℝ) (mu : Fin 4) : ℝ :=
  beta * ∑ nu : Fin 4,
    eps nu * gradTheta nu * eps mu * dU nu mu
    - beta * (boxTheta * eps mu * u mu
      + ∑ nu : Fin 4,
        eps nu * gradTheta nu * eps mu * dU nu mu)

/-- The first-derivative terms cancel, leaving the multiplier-direction term. -/
theorem beta_variation_from_lagrangian_cancels
    (eps gradTheta : Fin 4 → ℝ)
    (dU : Fin 4 → Fin 4 → ℝ)
    (u : Fin 4 → ℝ)
    (beta boxTheta : ℝ) (mu : Fin 4) :
    betaVariationFromLagrangian eps gradTheta dU u beta boxTheta mu =
      -beta * boxTheta * eps mu * u mu := by
  unfold betaVariationFromLagrangian
  ring

private def witnessEps : Fin 4 → ℝ :=
  fun i => if i.val = 0 then -1 else 1

private noncomputable def witnessU : Fin 4 → ℝ :=
  fun i =>
    if i.val = 0 then (5 : ℝ) / 4
    else if i.val = 1 then (3 : ℝ) / 4
    else 0

private noncomputable def witnessDU : Fin 4 → Fin 4 → ℝ :=
  fun mu nu =>
    if mu.val = 1 ∧ nu.val = 0 then 1
    else if mu.val = 1 ∧ nu.val = 1 then (5 : ℝ) / 3
    else 0

private def witnessGradTheta : Fin 4 → ℝ :=
  fun nu => if nu.val = 1 then 1 else 0

/-- The witness is a unit timelike vector for diagonal signature (-+++). -/
theorem witness_unit_constraint :
    HsHVerification.SignatureParametricUnitProjector.diagonalDot4
      witnessEps witnessU witnessU = -1 := by
  norm_num [HsHVerification.SignatureParametricUnitProjector.diagonalDot4,
    witnessEps, witnessU, Fin.sum_univ_succ]

/-- Its specified first derivative is tangent to the unit hyperboloid. -/
theorem witness_differentiated_unit_constraint :
    HsHVerification.SATTheta4UnitFlow.normDerivative
      witnessEps witnessU witnessDU (⟨1, by decide⟩ : Fin 4) = 0 := by
  norm_num [HsHVerification.SATTheta4UnitFlow.normDerivative,
    witnessEps, witnessU, witnessDU, Fin.sum_univ_succ]

/-- The beta term printed in the archived u-equation is nonzero at the witness. -/
theorem source_summary_witness :
    sourceBetaVariationSummary witnessEps witnessGradTheta witnessDU
      1 (⟨0, by decide⟩ : Fin 4) = -1 := by
  norm_num [sourceBetaVariationSummary, witnessEps,
    witnessGradTheta, witnessDU, Fin.sum_univ_succ]

/-- For a linear theta profile, box theta is zero, so the variational
coefficient is zero at the same witness. -/
theorem correct_variation_witness :
    betaVariationFromLagrangian witnessEps witnessGradTheta witnessDU
      witnessU 1 0 (⟨0, by decide⟩ : Fin 4) = 0 := by
  norm_num [betaVariationFromLagrangian, witnessEps,
    witnessGradTheta, witnessDU, witnessU, Fin.sum_univ_succ]

/-- The printed beta term is not the Euler-Lagrange coefficient of the
displayed interaction, even on a jet satisfying the differentiated unit
constraint. -/
theorem source_summary_not_general_variational_identity :
    sourceBetaVariationSummary witnessEps witnessGradTheta witnessDU
      1 (⟨0, by decide⟩ : Fin 4) ≠
    betaVariationFromLagrangian witnessEps witnessGradTheta witnessDU
      witnessU 1 0 (⟨0, by decide⟩ : Fin 4) := by
  rw [source_summary_witness, correct_variation_witness]
  norm_num

#print axioms beta_variation_from_lagrangian_cancels
#print axioms witness_unit_constraint
#print axioms witness_differentiated_unit_constraint
#print axioms source_summary_witness
#print axioms correct_variation_witness
#print axioms source_summary_not_general_variational_identity

end HsHVerification.SATTheta4UnitFlow.BetaVariationAudit


/-!
## Static energy of the assistant-proposed arctan kink

For q = exp(3 * mu * (x - x0)), the candidate profile
theta = (4/3) * arctan(q) has theta' = 4 * mu * q / (1 + q^2).
The standard rational identities are
sech^2 = 4*q^2/(1+q^2)^2 and
cos(4*arctan(q)) = (1 - 6*q^2 + q^4)/(1+q^2)^2.

The archived source prints T00 = (1/2)*(theta')^2 + mu^2*cos(3*theta)
for a static scalar. The following theorems formalize only the algebraic
consequence of the supplied rational identities. They do not formalize
the differentiation or trigonometric identities, and do not assert a
physical energy or a full SAT solution.
-/
namespace HsHVerification.SATTheta4UnitFlow.ScalarProfileEnergyAudit

noncomputable def rationalSechSq (q : ℝ) : ℝ :=
  4 * q ^ 2 / (1 + q ^ 2) ^ 2

noncomputable def rationalCosFourArctan (q : ℝ) : ℝ :=
  (1 - 6 * q ^ 2 + q ^ 4) / (1 + q ^ 2) ^ 2

/-- Source-form static T00 after substituting the candidate profile's
    rational derivative and cosine expressions. -/
noncomputable def sourceStaticT00 (mu q : ℝ) : ℝ :=
  2 * mu ^ 2 * rationalSechSq q +
    mu ^ 2 * rationalCosFourArctan q

/-- Under the supplied rational profile identities, source-form T00 is
    exactly the asymptotic vacuum value mu^2, not a localized bump. -/
theorem sourceStaticT00_eq_vacuum (mu q : ℝ) :
    sourceStaticT00 mu q = mu ^ 2 := by
  unfold sourceStaticT00 rationalSechSq rationalCosFourArctan
  have hden : 1 + q ^ 2 ≠ 0 := by positivity
  field_simp [hden]
  ring

/-- The vacuum-subtracted density is identically zero under the same
    substitutions. This is an algebraic result, not an energy claim
    about a physical SAT configuration. -/
theorem sourceStaticT00_vacuum_subtracted_zero (mu q : ℝ) :
    sourceStaticT00 mu q - mu ^ 2 = 0 := by
  rw [sourceStaticT00_eq_vacuum]
  ring

#print axioms sourceStaticT00_eq_vacuum
#print axioms sourceStaticT00_vacuum_subtracted_zero

end HsHVerification.SATTheta4UnitFlow.ScalarProfileEnergyAudit
