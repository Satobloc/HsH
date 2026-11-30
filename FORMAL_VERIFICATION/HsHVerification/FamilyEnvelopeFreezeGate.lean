import HsHVerification.FitStateFreezeGate

open HsHVerification.FitStateFreezeGate

/-!
# Family-level predictive-envelope freeze gate

The existing fitted-state gate binds the candidate-family and selection-rule
identifiers, fitted parameter states, joint uncertainty, calibration state,
and measurement covariance. The map-family workflow separately requires a
predeclared family-level predictive envelope, built by a frozen union or
predeclared mixture rule.

This module binds that *derived predictive envelope* to the same fit snapshot
and requires the exact envelope specification to be reused at holdout
evaluation. It closes an identity gap: a candidate-family/selection digest
does not, by itself, state which observable space, envelope construction,
coverage calibration, coverage target, multiplicity policy, comparator
family, or falsification rule was actually evaluated.

All digest values and the source-to-field translation remain external
evidence. This module does not calculate or validate statistical coverage,
authenticate digests, establish model completeness, select a measured system,
or prove a physical prediction. It is a workflow/type contract only.
-/

namespace HsHVerification.FamilyEnvelopeFreezeGate

/-- The two family-envelope constructions already allowed by the map-family
    freeze workflow. Any other construction needs an explicit later extension. -/
inductive EnvelopeConstruction where
  | conservativeUnion
  | predeclaredMixture
  deriving Repr, DecidableEq

/-- A separately identified family-level predictive envelope.

    The coverage procedure, target, multiplicity policy and falsification
    rule are distinct commitments. A single opaque selection-rule digest
    must not silently stand in for all of them. -/
structure FamilyEnvelopeSpec where
  candidateFamilyDigest : String
  comparatorFamilyDigest : String
  selectionRuleDigest : String
  observableReadoutDigest : String
  outcomeSpaceDigest : String
  construction : EnvelopeConstruction
  constructionDigest : String
  coverageProcedureDigest : String
  coverageTargetDigest : String
  multiplicityPolicyDigest : String
  calibrationStateDigest : String
  measurementCovarianceDigest : String
  falsificationRuleDigest : String
  deriving Repr, DecidableEq

/-- Every field needed to identify and interpret the envelope must be present.
    An explicit no-adjustment multiplicity policy is still a nonempty policy
    record; absence is not interpreted as "none". -/
def FamilyEnvelopeSpec.complete (e : FamilyEnvelopeSpec) : Prop :=
  e.candidateFamilyDigest ≠ "" ∧
  e.comparatorFamilyDigest ≠ "" ∧
  e.selectionRuleDigest ≠ "" ∧
  e.observableReadoutDigest ≠ "" ∧
  e.outcomeSpaceDigest ≠ "" ∧
  e.constructionDigest ≠ "" ∧
  e.coverageProcedureDigest ≠ "" ∧
  e.coverageTargetDigest ≠ "" ∧
  e.multiplicityPolicyDigest ≠ "" ∧
  e.calibrationStateDigest ≠ "" ∧
  e.measurementCovarianceDigest ≠ "" ∧
  e.falsificationRuleDigest ≠ ""

/-- Bind the envelope to the same candidate family, selection rule,
    calibration state and measurement covariance as the frozen fit snapshot. -/
def FamilyEnvelopeSpec.matchesFitSnapshot
    (e : FamilyEnvelopeSpec) (s : FitSnapshot) : Prop :=
  e.candidateFamilyDigest = s.candidateFamilyDigest ∧
  e.selectionRuleDigest = s.selectionRuleDigest ∧
  e.calibrationStateDigest = s.calibrationStateDigest ∧
  e.measurementCovarianceDigest = s.measurementCovarianceDigest

/-- The fit snapshot and the predictive envelope have separate freeze times.
    Both must precede first holdout access; neither timestamp substitutes for
    the other. -/
structure FamilyEnvelopeCommitment where
  fit : FitCommitment
  envelope : FamilyEnvelopeSpec
  envelopeFrozenAt : Nat
  deriving Repr, DecidableEq

/-- The holdout evaluation repeats the exact envelope specification used. -/
structure FamilyEnvelopeEvaluation where
  fitEvaluation : EvaluationRecord
  envelope : FamilyEnvelopeSpec
  deriving Repr, DecidableEq

/-- Confirmatory family-envelope admission.

    The existing fit-state gate remains necessary. The added conditions require
    a complete envelope, identity agreement with the fitted candidate family
    and uncertainty state, a pre-holdout envelope freeze, and exact reuse at
    evaluation. -/
def familyEnvelopeGate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation) : Prop :=
  fitStateGate c.fit h e.fitEvaluation = true ∧
  c.envelope.complete ∧
  c.envelope.matchesFitSnapshot c.fit.snapshot ∧
  c.envelopeFrozenAt < h.firstAccessAt ∧
  e.envelope = c.envelope

/-- Executable wrapper used by the software-state smoke checks below. -/
def familyEnvelopeGateBool
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation) : Bool :=
  decide (familyEnvelopeGate c h e)

theorem familyEnvelopeGate_implies_fitStateGate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hg : familyEnvelopeGate c h e) :
    fitStateGate c.fit h e.fitEvaluation = true :=
  hg.1

theorem familyEnvelopeGate_requires_complete_envelope
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hg : familyEnvelopeGate c h e) :
    c.envelope.complete :=
  hg.2.1

theorem familyEnvelopeGate_requires_fit_snapshot_binding
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hg : familyEnvelopeGate c h e) :
    c.envelope.matchesFitSnapshot c.fit.snapshot :=
  hg.2.2.1

theorem familyEnvelopeGate_requires_preholdout_envelope_freeze
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hg : familyEnvelopeGate c h e) :
    c.envelopeFrozenAt < h.firstAccessAt :=
  hg.2.2.2.1

theorem familyEnvelopeGate_requires_exact_envelope_reuse
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hg : familyEnvelopeGate c h e) :
    e.envelope = c.envelope :=
  hg.2.2.2.2

theorem changed_envelope_construction_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.constructionDigest ≠ c.envelope.constructionDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.constructionDigest heq)

theorem changed_coverage_procedure_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.coverageProcedureDigest ≠
        c.envelope.coverageProcedureDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.coverageProcedureDigest heq)

theorem changed_coverage_target_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.coverageTargetDigest ≠ c.envelope.coverageTargetDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.coverageTargetDigest heq)

theorem changed_multiplicity_policy_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.multiplicityPolicyDigest ≠
        c.envelope.multiplicityPolicyDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.multiplicityPolicyDigest heq)

theorem changed_comparator_family_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.comparatorFamilyDigest ≠
        c.envelope.comparatorFamilyDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.comparatorFamilyDigest heq)

theorem changed_observable_readout_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.observableReadoutDigest ≠
        c.envelope.observableReadoutDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.observableReadoutDigest heq)

theorem changed_outcome_space_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.outcomeSpaceDigest ≠ c.envelope.outcomeSpaceDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, _, _, heq⟩
  exact hdiff (congrArg FamilyEnvelopeSpec.outcomeSpaceDigest heq)

theorem changed_envelope_calibration_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.calibrationStateDigest ≠
        c.fit.snapshot.calibrationStateDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, hmatch, _, heq⟩
  have heval :
      e.envelope.calibrationStateDigest =
        c.envelope.calibrationStateDigest :=
    congrArg FamilyEnvelopeSpec.calibrationStateDigest heq
  exact hdiff (heval.trans hmatch.2.2.1)

theorem changed_envelope_covariance_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hdiff :
      e.envelope.measurementCovarianceDigest ≠
        c.fit.snapshot.measurementCovarianceDigest) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  rcases hg with ⟨_, _, hmatch, _, heq⟩
  have heval :
      e.envelope.measurementCovarianceDigest =
        c.envelope.measurementCovarianceDigest :=
    congrArg FamilyEnvelopeSpec.measurementCovarianceDigest heq
  exact hdiff (heval.trans hmatch.2.2.2)

theorem envelope_frozen_at_or_after_holdout_blocks_gate
    (c : FamilyEnvelopeCommitment)
    (h : HoldoutSpec)
    (e : FamilyEnvelopeEvaluation)
    (hlate : h.firstAccessAt ≤ c.envelopeFrozenAt) :
    ¬ familyEnvelopeGate c h e := by
  intro hg
  omega

/-! The following records are software-state smoke values only. They are not
    physical fixtures, measurements, fitted parameters or predictive data. -/

def demoEnvelope : FamilyEnvelopeSpec where
  candidateFamilyDigest := "candidate-family-v1"
  comparatorFamilyDigest := "standard-family-v1"
  selectionRuleDigest := "selection-rule-v1"
  observableReadoutDigest := "observable-readout-v1"
  outcomeSpaceDigest := "outcome-space-v1"
  construction := .conservativeUnion
  constructionDigest := "union-rule-v1"
  coverageProcedureDigest := "family-coverage-procedure-v1"
  coverageTargetDigest := "coverage-target-v1"
  multiplicityPolicyDigest := "multiplicity-policy-v1"
  calibrationStateDigest := "calibration-state-v1"
  measurementCovarianceDigest := "measurement-covariance-v1"
  falsificationRuleDigest := "falsification-rule-v1"

def demoEnvelopeCommitment : FamilyEnvelopeCommitment where
  fit := demoFit
  envelope := demoEnvelope
  envelopeFrozenAt := 13

def demoEnvelopeEvaluation : FamilyEnvelopeEvaluation where
  fitEvaluation := demoEvaluation
  envelope := demoEnvelope

def demoChangedCoverageEvaluation : FamilyEnvelopeEvaluation :=
  { demoEnvelopeEvaluation with
    envelope := { demoEnvelope with
      coverageProcedureDigest := "family-coverage-procedure-v2" } }

def demoLateEnvelopeCommitment : FamilyEnvelopeCommitment :=
  { demoEnvelopeCommitment with envelopeFrozenAt := 20 }

#eval familyEnvelopeGateBool demoEnvelopeCommitment demoHoldout demoEnvelopeEvaluation
#eval familyEnvelopeGateBool demoEnvelopeCommitment demoHoldout demoChangedCoverageEvaluation
#eval familyEnvelopeGateBool demoLateEnvelopeCommitment demoHoldout demoEnvelopeEvaluation

#print axioms familyEnvelopeGate_implies_fitStateGate
#print axioms familyEnvelopeGate_requires_complete_envelope
#print axioms familyEnvelopeGate_requires_fit_snapshot_binding
#print axioms familyEnvelopeGate_requires_preholdout_envelope_freeze
#print axioms familyEnvelopeGate_requires_exact_envelope_reuse
#print axioms changed_envelope_construction_blocks_gate
#print axioms changed_coverage_procedure_blocks_gate
#print axioms changed_coverage_target_blocks_gate
#print axioms changed_multiplicity_policy_blocks_gate
#print axioms changed_comparator_family_blocks_gate
#print axioms changed_observable_readout_blocks_gate
#print axioms changed_outcome_space_blocks_gate
#print axioms changed_envelope_calibration_blocks_gate
#print axioms changed_envelope_covariance_blocks_gate
#print axioms envelope_frozen_at_or_after_holdout_blocks_gate

end HsHVerification.FamilyEnvelopeFreezeGate
