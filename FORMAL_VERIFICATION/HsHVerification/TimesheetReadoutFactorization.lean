import Mathlib
import HsHVerification.TimesheetQuotientComplement

/-!
# Timesheet quotient readout and splitting identifiability

The canonical quotient U/L forgets the directions in L. A linear readout
on U is a well-defined readout of that quotient exactly when it vanishes
on the collapsed directions. In that case every linear section of the
quotient map gives the same induced readout.

This is a pointwise linear-algebra result. It does not assert physical
timesheet/core containment, choose a metric or splitting, construct a
smooth bundle, or define an empirical observable.
-/

namespace HsHVerification.TimesheetReadoutFactorization

variable {K U Y : Type*}
variable [Field K] [AddCommGroup U] [Module K U]
variable [AddCommGroup Y] [Module K Y]

/-- A linear readout on U factors through U/L iff it annihilates L. -/
theorem readout_factors_through_quotient_iff
    (L : Submodule K U) (F : U →ₗ[K] Y) :
    (∃ G : (U ⧸ L) →ₗ[K] Y, G.comp L.mkQ = F) ↔
      L ≤ LinearMap.ker F := by
  constructor
  · rintro ⟨G, hG⟩ x hx
    change F x = 0
    rw [← hG, LinearMap.comp_apply]
    have hq : L.mkQ x = 0 := by
      apply (Submodule.Quotient.eq L).2
      simpa using hx
    simp [hq]
  · intro h
    refine ⟨L.liftQ F h, ?_⟩
    ext x
    simp

/-- If a readout factors through U/L, all linear sections of the quotient
map induce the same readout. The chosen complement cannot change an
observable that is genuinely a function of the quotient alone. -/
theorem quotient_readout_split_independent
    (L : Submodule K U) (F : U →ₗ[K] Y)
    (G : (U ⧸ L) →ₗ[K] Y)
    (hF : G.comp L.mkQ = F)
    (s₁ s₂ : (U ⧸ L) →ₗ[K] U)
    (h₁ : L.mkQ.comp s₁ = LinearMap.id)
    (h₂ : L.mkQ.comp s₂ = LinearMap.id) :
    F.comp s₁ = F.comp s₂ := by
  apply LinearMap.ext
  intro q
  refine Submodule.Quotient.induction_on L q ?_
  intro x
  have h₁q : L.mkQ (s₁ (L.mkQ x)) = L.mkQ x := by
    have h := congrArg (fun f : (U ⧸ L) →ₗ[K] (U ⧸ L) => f (L.mkQ x)) h₁
    simpa using h
  have h₂q : L.mkQ (s₂ (L.mkQ x)) = L.mkQ x := by
    have h := congrArg (fun f : (U ⧸ L) →ₗ[K] (U ⧸ L) => f (L.mkQ x)) h₂
    simpa using h
  have hF₁ : G (L.mkQ (s₁ (L.mkQ x))) = F (s₁ (L.mkQ x)) := by
    have h := congrArg (fun f : U →ₗ[K] Y => f (s₁ (L.mkQ x))) hF
    simpa using h
  have hF₂ : G (L.mkQ (s₂ (L.mkQ x))) = F (s₂ (L.mkQ x)) := by
    have h := congrArg (fun f : U →ₗ[K] Y => f (s₂ (L.mkQ x))) hF
    simpa using h
  calc
    F (s₁ (L.mkQ x)) = G (L.mkQ (s₁ (L.mkQ x))) := hF₁.symm
    _ = G (L.mkQ x) := by rw [h₁q]
    _ = G (L.mkQ (s₂ (L.mkQ x))) := by rw [h₂q]
    _ = F (s₂ (L.mkQ x)) := hF₂



/-- Two successive projections with chosen right-inverse sections compose
to a section of the composite projection. This is the explicit map law
needed before treating a nested quotient/splitting as one construction. -/
theorem composite_sections_compose
    {X Z : Type*}
    [AddCommGroup X] [Module K X]
    [AddCommGroup Z] [Module K Z]
    (q₁ : U →ₗ[K] X) (q₂ : X →ₗ[K] Z)
    (s₁ : X →ₗ[K] U) (s₂ : Z →ₗ[K] X)
    (h₁ : q₁.comp s₁ = LinearMap.id)
    (h₂ : q₂.comp s₂ = LinearMap.id) :
    (q₂.comp q₁).comp (s₁.comp s₂) = LinearMap.id := by
  ext z
  have h₁z : q₁ (s₁ (s₂ z)) = s₂ z := by
    have h := congrArg (fun f : X →ₗ[K] X => f (s₂ z)) h₁
    simpa using h
  have h₂z : q₂ (s₂ z) = z := by
    have h := congrArg (fun f : Z →ₗ[K] Z => f z) h₂
    simpa using h
  simp only [LinearMap.comp_apply]
  rw [h₁z, h₂z]
  simp

/-- A readout defined on the final quotient is unchanged when pulled
back through the composite of two section maps. The result is conditional
on both section laws; it does not construct either section or assert that
a physical geometry supplies one. -/
theorem nested_section_readout_invariant
    {X Z : Type*}
    [AddCommGroup X] [Module K X]
    [AddCommGroup Z] [Module K Z]
    (q₁ : U →ₗ[K] X) (q₂ : X →ₗ[K] Z)
    (s₁ : X →ₗ[K] U) (s₂ : Z →ₗ[K] X)
    (H : Z →ₗ[K] Y)
    (h₁ : q₁.comp s₁ = LinearMap.id)
    (h₂ : q₂.comp s₂ = LinearMap.id) :
    (H.comp (q₂.comp q₁)).comp (s₁.comp s₂) = H := by
  rw [LinearMap.comp_assoc, composite_sections_compose q₁ q₂ s₁ s₂ h₁ h₂]
  simp

/-- Noether's third isomorphism theorem, specialized to the nested
quotient used by a two-stage timesheet/core collapse. For submodules
L ≤ M ≤ U, the quotient of U/L by the image of M is canonically
linearly equivalent to U/M. This identifies the exact intermediate
submodule and both quotient spaces; it does not assert that any physical
core or timesheet supplies these subspaces. -/
noncomputable def nested_quotient_equiv
    (L M : Submodule K U) (hLM : L ≤ M) :
    ((U ⧸ L) ⧸ M.map L.mkQ) ≃ₗ[K] (U ⧸ M) :=
  Submodule.quotientQuotientEquivQuotient L M hLM

/-- The canonical nested quotient map sends a twice-quotiented
representative to its direct class modulo M. -/
theorem nested_quotient_equiv_mk_mk
    (L M : Submodule K U) (hLM : L ≤ M) (x : U) :
    nested_quotient_equiv L M hLM
      (Submodule.Quotient.mk (Submodule.Quotient.mk x)) =
        Submodule.Quotient.mk x := by
  rfl

#print axioms nested_quotient_equiv
#print axioms nested_quotient_equiv_mk_mk

#print axioms readout_factors_through_quotient_iff
#print axioms composite_sections_compose
#print axioms nested_section_readout_invariant
#print axioms quotient_readout_split_independent

end HsHVerification.TimesheetReadoutFactorization
