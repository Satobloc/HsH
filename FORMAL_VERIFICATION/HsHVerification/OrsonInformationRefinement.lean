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

/-!
## Hidden-profile decision decomposition audit (assistant reconstruction)

Comparator: Toxtli & Delaflor, "Hidden Profile Decision Making in Multi-Agent
LLM Groups" (CSCW Companion '26), §5. Their proposed two-step expression
P(correct) = P(surface) * P(integrate | surfaced) is not a general probability
identity for the paper's raw correct-decision outcome when a correct guess can
occur without sufficient evidence having been surfaced. The general partition
also contains P(not surfaced) * P(correct | not surfaced).

The following finite three-outcome witness has one correct surfaced outcome,
one surfaced incorrect outcome, and one correct unsurfaced outcome. It is a
mathematical counterexample to the unconditional product identity, not
experimental data and not a claim that the authors' intended conditional
estimand is invalid.
-/

namespace HsHVerification.OrsonTwoStageDecisionAudit

/-- In the three-outcome witness, outcomes 0 and 1 have sufficient evidence
    surfaced; outcome 2 does not. -/
def surfaced (x : Fin 3) : Prop := x.val ≠ 2

/-- Outcomes 0 and 2 are correct decisions; outcome 1 is incorrect. -/
def correct (x : Fin 3) : Prop := x.val ≠ 1

/-- Uniform probability of an event on the three-element sample space. -/
def eventProb (P : Fin 3 → Prop) [DecidablePred P] : ℚ :=
  ((Finset.univ.filter P).card : ℚ) / 3

/-- Conditional probability on a nonempty conditioning event. -/
def conditionalProb (P Q : Fin 3 → Prop)
    [DecidablePred P] [DecidablePred Q] : ℚ :=
  ((Finset.univ.filter (fun x => P x ∧ Q x)).card : ℚ) /
    ((Finset.univ.filter Q).card : ℚ)

/-- The paper's product omits a nonzero correct-decision contribution from
    outcomes where sufficient information was not surfaced. -/
theorem product_factorization_counterexample :
    eventProb correct ≠
      eventProb surfaced * conditionalProb correct surfaced := by
  norm_num [eventProb, conditionalProb, correct, surfaced]

/-- The full two-part partition restores the total correct-decision rate in
    this finite witness. -/
theorem total_probability_partition :
    eventProb correct =
      eventProb surfaced * conditionalProb correct surfaced +
      (1 - eventProb surfaced) *
        conditionalProb correct (fun x => ¬ surfaced x) := by
  norm_num [eventProb, conditionalProb, correct, surfaced]

#eval eventProb correct
#eval eventProb surfaced
#eval conditionalProb correct surfaced
#eval conditionalProb correct (fun x => ¬ surfaced x)

#print axioms product_factorization_counterexample
#print axioms total_probability_partition

end HsHVerification.OrsonTwoStageDecisionAudit
