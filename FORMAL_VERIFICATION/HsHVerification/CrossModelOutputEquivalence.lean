import Mathlib

/-!
# Cross-model output-trace equivalence from a state correspondence

This module formalizes a sufficient witness for structural
indistinguishability on a declared discrete-time input/readout interface.

The two models may have different state types. A relation pairs their states,
preserves the shared readout for every input, and is preserved by the
transition functions. If that relation covers both declared initial-state
domains, the models realize exactly the same finite output traces for every
finite input sequence.

This is a generic mathematical contract, not a physical model. It does not
show that such a relation exists for any SAT/H(s)H model, validate a
continuous-time sampling/flow representation, or establish that two real
instruments share the declared input/output interface. Failure to find such
a relation does not prove distinguishability.
-/

namespace HsHVerification.CrossModelOutputEquivalence

/--
Two coefficient maps into one already-aligned coefficient space are
indistinguishable when each model's coefficient image is covered by the
other. The common codomain must already encode the same input/output
differential-monomial basis and normalization. This definition does not
derive or authenticate that alignment.
-/
def CoefficientImageEquivalence {P Q C : Type}
    (standardCoefficients : P → C)
    (candidateCoefficients : Q → C) : Prop :=
  (∀ p, ∃ q, standardCoefficients p = candidateCoefficients q) ∧
  (∀ q, ∃ p, standardCoefficients p = candidateCoefficients q)

/-- Two-sided coefficient coverage is exactly equality of the coefficient-map images. -/
theorem coefficientImageEquivalence_iff_range_eq
    {P Q C : Type}
    (standardCoefficients : P → C)
    (candidateCoefficients : Q → C) :
    CoefficientImageEquivalence standardCoefficients candidateCoefficients ↔
      Set.range standardCoefficients = Set.range candidateCoefficients := by
  constructor
  · intro h
    apply Set.ext
    intro value
    constructor
    · rintro ⟨p, hp⟩
      obtain ⟨q, hq⟩ := h.1 p
      exact ⟨q, hq.symm.trans hp⟩
    · rintro ⟨q, hq⟩
      obtain ⟨p, hp⟩ := h.2 q
      exact ⟨p, hp.trans hq⟩
  · intro h
    constructor
    · intro p
      have hp : standardCoefficients p ∈ Set.range candidateCoefficients := by
        rw [← h]
        exact ⟨p, rfl⟩
      obtain ⟨q, hq⟩ := hp
      exact ⟨q, hq.symm⟩
    · intro q
      have hq : candidateCoefficients q ∈ Set.range standardCoefficients := by
        rw [h]
        exact ⟨q, rfl⟩
      obtain ⟨p, hp⟩ := hq
      exact ⟨p, hp⟩

/-- A discrete-time model with an explicitly shared input and output type. -/
structure DiscreteObservationSystem (State Input Output : Type) where
  step : State → Input → State
  observe : State → Input → Output

/-- The finite readout trace produced by a predeclared finite input sequence. -/
def outputTrace {State Input Output : Type}
    (system : DiscreteObservationSystem State Input Output) :
    State → List Input → List Output
  | _, [] => []
  | state, input :: rest =>
      system.observe state input ::
        outputTrace system (system.step state input) rest

/--
A relation between two possibly different state spaces that preserves the
common readout and remains valid after every common input step.
-/
def OutputPreservingStepRelation
    {X Y Input Output : Type}
    (standard : DiscreteObservationSystem X Input Output)
    (candidate : DiscreteObservationSystem Y Input Output)
    (relates : X → Y → Prop) : Prop :=
  (∀ x y, relates x y → ∀ input,
    standard.observe x input = candidate.observe y input) ∧
  (∀ x y, relates x y → ∀ input,
    relates (standard.step x input) (candidate.step y input))

/-- Paired initial states have exactly equal finite output traces. -/
theorem outputTrace_eq_of_outputPreservingStepRelation
    {X Y Input Output : Type}
    (standard : DiscreteObservationSystem X Input Output)
    (candidate : DiscreteObservationSystem Y Input Output)
    (relates : X → Y → Prop)
    (h : OutputPreservingStepRelation standard candidate relates) :
    ∀ x y, relates x y → ∀ inputs,
      outputTrace standard x inputs = outputTrace candidate y inputs := by
  intro x y hxy inputs
  induction inputs generalizing x y with
  | nil => rfl
  | cons input rest ih =>
      simp [outputTrace, h.1 x y hxy input,
        ih (standard.step x input) (candidate.step y input)
          (h.2 x y hxy input)]

/--
Two-sided coverage of the declared initial-state domains. The relation need
not be a bijection and the two state spaces need not have equal dimension.
-/
def InitialStateCoverage
    {X Y : Type}
    (relates : X → Y → Prop)
    (standardInitial : X → Prop)
    (candidateInitial : Y → Prop) : Prop :=
  (∀ x, standardInitial x → ∃ y, candidateInitial y ∧ relates x y) ∧
  (∀ y, candidateInitial y → ∃ x, standardInitial x ∧ relates x y)

/-- An output sequence is realizable if some admissible initial state produces it. -/
def TraceRealizable
    {State Input Output : Type}
    (system : DiscreteObservationSystem State Input Output)
    (initial : State → Prop)
    (inputs : List Input)
    (outputs : List Output) : Prop :=
  ∃ state, initial state ∧ outputTrace system state inputs = outputs

/--
If a readout/step-preserving relation covers both admissible initial-state
domains, the two models realize exactly the same output traces for every
finite common input sequence.
-/
theorem traceRealizable_iff_of_outputPreservingStepRelation
    {X Y Input Output : Type}
    (standard : DiscreteObservationSystem X Input Output)
    (candidate : DiscreteObservationSystem Y Input Output)
    (relates : X → Y → Prop)
    (standardInitial : X → Prop)
    (candidateInitial : Y → Prop)
    (h : OutputPreservingStepRelation standard candidate relates)
    (coverage : InitialStateCoverage relates standardInitial candidateInitial) :
    ∀ inputs outputs,
      TraceRealizable standard standardInitial inputs outputs ↔
      TraceRealizable candidate candidateInitial inputs outputs := by
  intro inputs outputs
  constructor
  · rintro ⟨x, hx, htrace⟩
    obtain ⟨y, hy, hxy⟩ := coverage.1 x hx
    refine ⟨y, hy, ?_⟩
    calc
      outputTrace candidate y inputs =
          outputTrace standard x inputs :=
        (outputTrace_eq_of_outputPreservingStepRelation
          standard candidate relates h x y hxy inputs).symm
      _ = outputs := htrace
  · rintro ⟨y, hy, htrace⟩
    obtain ⟨x, hx, hxy⟩ := coverage.2 y hy
    refine ⟨x, hx, ?_⟩
    calc
      outputTrace standard x inputs =
          outputTrace candidate y inputs :=
        outputTrace_eq_of_outputPreservingStepRelation
          standard candidate relates h x y hxy inputs
      _ = outputs := htrace

end HsHVerification.CrossModelOutputEquivalence
