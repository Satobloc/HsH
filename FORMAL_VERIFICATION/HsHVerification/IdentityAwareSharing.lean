import Mathlib

/-!
External-methods formalization prompted by:

Di Zhu, Zihan Chen, and Lei Nico Zheng,
"Learning to Share, Not to Reason: What Recursive Collective Intelligence
Teaches LLM Agent Groups", arXiv:2612.15369v1 (2026-12-09),
especially Section 3, Equations (4)-(8), and Appendix B.

The paper decomposes accuracy by the number M of private facts available.
This module formalizes a general factorization criterion and a small
counterexample showing that equal summary values need not determine equal
outcomes.

This is pure mathematics over abstract functions. It does not formalize
the paper's model, establish that its empirical measures are wrong, infer
causation, or establish any claim about H(s)H. A Lean result checks only
the statements below and their formal definitions.
-/

namespace HsHVerification.IdentityAwareSharing

/-- A map factors through a summary exactly when it is constant on each
    fiber of that summary, provided the summary is surjective. -/
theorem factors_through_surjective_summary_iff_fiber_constant
    {Ω Z Y : Type*} (summary : Ω → Z) (outcome : Ω → Y)
    (hSurj : Function.Surjective summary) :
    (∃ f : Z → Y, outcome = f ∘ summary) ↔
      ∀ x y, summary x = summary y → outcome x = outcome y := by
  constructor
  · rintro ⟨f, hf⟩ x y hxy
    simpa [hf, Function.comp_apply] using congrArg f hxy
  · intro hFiber
    classical
    refine ⟨fun z => outcome (Classical.choose (hSurj z)), ?_⟩
    funext x
    change outcome x = outcome (Classical.choose (hSurj (summary x)))
    exact hFiber x (Classical.choose (hSurj (summary x)))
      (Classical.choose_spec (hSurj (summary x))).symm

/-- For a possibly non-surjective summary, factorization through its
    actual range is equivalent to fiber constancy. Unattained values in the
    original codomain receive no arbitrary extension. -/
theorem factors_through_range_summary_iff_fiber_constant
    {Ω Z Y : Type*} (summary : Ω → Z) (outcome : Ω → Y) :
    (∃ f : Set.range summary → Y,
      outcome = f ∘ (fun x => (⟨summary x, ⟨x, rfl⟩⟩ : Set.range summary))) ↔
      ∀ x y, summary x = summary y → outcome x = outcome y := by
  let rangeSummary : Ω → Set.range summary :=
    fun x => ⟨summary x, ⟨x, rfl⟩⟩
  have hSurj : Function.Surjective rangeSummary := by
    intro z
    rcases z.property with ⟨x, hx⟩
    refine ⟨x, ?_⟩
    apply Subtype.ext
    exact hx
  simpa [rangeSummary] using
    (factors_through_surjective_summary_iff_fiber_constant
      rangeSummary outcome hSurj)

/-- Two distinct states can have the same coarse summary but different
    outcomes. Interpret the two Bool states as distinct singleton fact-sets:
    both have cardinality one, while their receiver outcomes differ. -/
theorem same_count_can_hide_distinct_subset_outcomes :
    ¬ ∃ f : Nat → Bool,
      (fun b : Bool => b) = f ∘ (fun _ : Bool => 1) := by
  rintro ⟨f, hf⟩
  have hTrue : true = f 1 := by
    have h := congrFun hf true
    simpa [Function.comp_apply] using h
  have hFalse : false = f 1 := by
    have h := congrFun hf false
    simpa [Function.comp_apply] using h
  have hImpossible : true = false := hTrue.trans hFalse.symm
  cases hImpossible

#eval (fun b : Bool => b) true

#print axioms factors_through_surjective_summary_iff_fiber_constant
#print axioms same_count_can_hide_distinct_subset_outcomes

end HsHVerification.IdentityAwareSharing
