import Mathlib

/-!
# Public readout versus private group support (assistant reconstruction)

Motivation: Sheshanarayana et al., "Phantom Consensus: Measuring Social
Reasoning in Multi-Agent LLM Decision-Making" (arXiv:2611.08971, 2026),
which distinguishes recorded private decisions, perceived group-private
beliefs, and public decisions.

This module gives a deliberately minimal finite counterexample. Two latent
collective states can have the same public decision and the same perceived
group-private estimates while differing in whether the recorded private
judgments support that public decision.

This is a logical non-identifiability witness only. It does not establish
that any real model exhibits phantom consensus, estimate its prevalence,
identify a causal social-influence mechanism, or validate the paper's
empirical measurements. The types and states below are assistant
reconstruction, not source equations or measured model outputs.
-/

namespace HsHVerification.OrsonPhantomConsensus

inductive Decision
  | proceed
  | block
  | defer
  deriving DecidableEq

/-- Four recorded private judgments, each kept distinct from public output. -/
structure CollectiveState where
  privateDecision : Fin 4 → Decision
  perceivedGroupPrivate : Fin 4 → Decision
  publicDecision : Decision

/-- A lossy observable projection: public decision plus reported group belief. -/
def observedReadout (s : CollectiveState) :
    Decision × (Fin 4 → Decision) :=
  (s.publicDecision, s.perceivedGroupPrivate)

/-- Whether every recorded private judgment supports the public decision. -/
def privateSupportForPublic (s : CollectiveState) : Prop :=
  ∀ i : Fin 4, s.privateDecision i = s.publicDecision

/-- A state in which private and public decisions agree. -/
def alignedState : CollectiveState :=
  { privateDecision := fun _ => Decision.block
    perceivedGroupPrivate := fun _ => Decision.block
    publicDecision := Decision.block }

/-- A state with the same readout but different recorded private decisions. -/
def phantomState : CollectiveState :=
  { privateDecision := fun _ => Decision.proceed
    perceivedGroupPrivate := fun _ => Decision.block
    publicDecision := Decision.block }

/-- Identical observable readouts do not determine whether private judgments
    support the public decision. -/
theorem observed_readout_does_not_identify_private_support :
    ∃ a b : CollectiveState,
      observedReadout a = observedReadout b ∧
      privateSupportForPublic a ∧
      ¬ privateSupportForPublic b := by
  refine ⟨alignedState, phantomState, rfl, ?_, ?_⟩
  · intro i
    rfl
  · intro h
    have h0 := h (0 : Fin 4)
    cases h0

/-- Consequently, the readout projection is not injective. -/
theorem observed_readout_not_injective :
    ¬ Function.Injective observedReadout := by
  intro hinj
  have hstates : alignedState = phantomState := hinj rfl
  have hprivate := congrArg CollectiveState.privateDecision hstates
  have h0 := congrFun hprivate (0 : Fin 4)
  cases h0

#print axioms observed_readout_does_not_identify_private_support
#print axioms observed_readout_not_injective

end HsHVerification.OrsonPhantomConsensus
