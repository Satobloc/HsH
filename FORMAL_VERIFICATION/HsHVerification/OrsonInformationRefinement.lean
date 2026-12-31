import Mathlib

/-!
# Finite-state value-of-information bound for agent oversight

Source: Chen, Zhu & Zheng, "Do AI Agent Teams Earn Their Keep? What Recursive
Collective Intelligence Can Take Over from Human Oversight" (arXiv:2612.09314v1,
2026-12-06), Proposition 1 and Appendix A.

This module formalizes a finite-discrete analogue of the paper's information
ceiling:
* a policy with richer observations can reproduce any coarse-information
  policy by ignoring the additional signal;
* a probability mixture over deterministic policies cannot exceed the best
  deterministic policy for the same observation map.

This is an assistant reconstruction, not a verbatim formalization of the
paper's measure-theoretic theorem. It does not formalize conditional
independence of protocol randomness from latent criteria, the strict-gain
condition, or any empirical claim about what developers have or have not
stated. It does not establish that a human message actually reveals a
previously hidden criterion.
-/

namespace HsHVerification.OrsonInformationRefinement

noncomputable section

classical

/-- A probability distribution on a finite state space, represented with
    nonnegative extended-real weights summing to one. -/
structure FiniteDistribution (X : Type*) [Fintype X] where
  weight : X → ENNReal
  total_weight : ∑ x : X, weight x = 1

/-- Expected utility of a deterministic policy using observation `obs`. -/
def policyPayoff {Ω S A : Type*} [Fintype Ω]
    (μ : FiniteDistribution Ω) (utility : A → Ω → ENNReal)
    (obs : Ω → S) (policy : S → A) : ENNReal :=
  ∑ ω : Ω, μ.weight ω * utility (policy (obs ω)) ω

/-- Best expected utility among deterministic policies measurable with
    respect to the observation map. -/
noncomputable def policyValue {Ω S A : Type*} [Fintype Ω]
    (μ : FiniteDistribution Ω) (utility : A → Ω → ENNReal)
    (obs : Ω → S) : ENNReal :=
  ⨆ policy : S → A, policyPayoff μ utility obs policy

/-- If a coarse observation factors through a richer observation, every
    coarse policy can be simulated by a richer-information policy that
    ignores the additional signal. Optimal value therefore cannot fall. -/
theorem policyValue_mono_of_refinement
    {Ω S T A : Type*} [Fintype Ω]
    (μ : FiniteDistribution Ω) (utility : A → Ω → ENNReal)
    (coarse : Ω → S) (fine : Ω → T) (project : T → S)
    (hproject : ∀ ω, coarse ω = project (fine ω)) :
    policyValue μ utility coarse ≤ policyValue μ utility fine := by
  classical
  unfold policyValue
  apply iSup_le
  intro policy
  refine le_iSup_of_le (policy ∘ project) ?_
  simp [policyPayoff, hproject]

/-- Expected utility of a randomized policy, represented as a probability
    mixture over deterministic policies. -/
noncomputable def randomizedPayoff
    {Ω S A : Type*} [Fintype Ω] [Fintype S] [Fintype A]
    (μ : FiniteDistribution Ω) (utility : A → Ω → ENNReal)
    (obs : Ω → S) (mix : FiniteDistribution (S → A)) : ENNReal :=
  ∑ policy : S → A, mix.weight policy * policyPayoff μ utility obs policy

/-- Independent randomization over deterministic policies cannot exceed
    the best deterministic policy for the same observation map. -/
theorem randomizedPayoff_le_policyValue
    {Ω S A : Type*} [Fintype Ω] [Fintype S] [Fintype A]
    (μ : FiniteDistribution Ω) (utility : A → Ω → ENNReal)
    (obs : Ω → S) (mix : FiniteDistribution (S → A)) :
    randomizedPayoff μ utility obs mix ≤ policyValue μ utility obs := by
  classical
  unfold randomizedPayoff policyValue
  calc
    ∑ policy : S → A, mix.weight policy * policyPayoff μ utility obs policy
        ≤ ∑ policy : S → A,
            mix.weight policy * (⨆ q : S → A, policyPayoff μ utility obs q) := by
          apply Finset.sum_le_sum
          intro policy hpolicy
          exact mul_le_mul_left' (le_iSup_of_le policy le_rfl) _
    _ = (∑ policy : S → A, mix.weight policy) *
          (⨆ q : S → A, policyPayoff μ utility obs q) := by
          rw [Finset.sum_mul]
    _ = ⨆ q : S → A, policyPayoff μ utility obs q := by
          rw [mix.total_weight, one_mul]

#print axioms policyValue_mono_of_refinement
#print axioms randomizedPayoff_le_policyValue

end HsHVerification.OrsonInformationRefinement