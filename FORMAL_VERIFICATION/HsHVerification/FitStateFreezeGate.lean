import Mathlib

/-!
Pre-holdout fitted-state commitment gate for confirmatory model comparison.

This complements source-support, partial-map, calibration-domain, and
holdout-unit gates. It binds the fitted state that an identifier-only
comparison can leave mutable: the shared parameter vector and joint
uncertainty, each model arm's specific parameter vector and joint uncertainty,
calibration state, measurement covariance, fit inputs, objective, estimator,
candidate family, and selection rule.

The fit for both arms must be complete and the full snapshot frozen before
first holdout access. The evaluation must reuse that exact snapshot.

This is a workflow/identity contract, not a physical theorem. String digests
are externally supplied witnesses; this module does not prove their
canonical serialization, provenance, or cryptographic integrity. Nat fields
are abstract audit-order ticks, not physical time. The gate does not prove
fit/holdout unit disjointness, truthful access logs, model correctness, or
that an external system prevented retuning. Those require separate evidence
and gates. Synthetic IDs/ticks below are software-state smoke values only,
not physical fixtures or observations.
-/

namespace HsHVerification.FitStateFreezeGate

/-- A parameter vector and its joint uncertainty/profile are committed
    together. Marginal intervals alone are not an adequate substitute. -/
structure ParameterState where
  vectorDigest : String
  jointUncertaintyDigest : String
deriving Repr, DecidableEq

/-- Model-specific fit state. Different arms may use different objectives and
    estimators, but each is frozen and identified independently. -/
structure ModelArmFit where
  fitRunId : String
  modelVersion : String
  objectiveDigest : String
  estimatorDigest : String
  specificState : ParameterState
deriving Repr, DecidableEq

/-- One comparison snapshot. The shared state, calibration, measurement
    covariance, fit inputs, candidate family, and selection rule are common
    to both arms; H(s)H-specific and standard-specific fit states remain
    separately visible. -/
structure FitSnapshot where
  sourceSnapshotId : String
  fitInputManifestDigest : String
  calibrationStateDigest : String
  measurementCovarianceDigest : String
  candidateFamilyDigest : String
  selectionRuleDigest : String
  sharedState : ParameterState
  hshArm : ModelArmFit
  standardArm : ModelArmFit
deriving Repr, DecidableEq

/-- Required fit-state identifiers and digests must be present, not merely
    equal to the same empty string on both sides. -/
def ParameterState.complete (p : ParameterState) : Bool :=
  decide (p.vectorDigest ≠ "") &&
  decide (p.jointUncertaintyDigest ≠ "")

def ModelArmFit.complete (a : ModelArmFit) : Bool :=
  decide (a.fitRunId ≠ "") &&
  decide (a.modelVersion ≠ "") &&
  decide (a.objectiveDigest ≠ "") &&
  decide (a.estimatorDigest ≠ "") &&
  a.specificState.complete

def FitSnapshot.complete (s : FitSnapshot) : Bool :=
  decide (s.sourceSnapshotId ≠ "") &&
  decide (s.fitInputManifestDigest ≠ "") &&
  decide (s.calibrationStateDigest ≠ "") &&
  decide (s.measurementCovarianceDigest ≠ "") &&
  decide (s.candidateFamilyDigest ≠ "") &&
  decide (s.selectionRuleDigest ≠ "") &&
  s.sharedState.complete &&
  s.hshArm.complete &&
  s.standardArm.complete

/-- Both model fits must finish before the complete snapshot is frozen. -/
structure FitCommitment where
  snapshot : FitSnapshot
  hshFitCompletedAt : Nat
  standardFitCompletedAt : Nat
  frozenAt : Nat
deriving Repr, DecidableEq

structure HoldoutSpec where
  id : String
  firstAccessAt : Nat
deriving Repr, DecidableEq

/-- The evaluation record repeats the exact fit snapshot used for the
    confirmatory holdout result. -/
structure EvaluationRecord where
  snapshot : FitSnapshot
  holdoutId : String
  evaluatedAt : Nat
deriving Repr, DecidableEq

/-- Executable pre-holdout fit-state gate. Equality of the complete snapshot
    binds parameter values, joint uncertainty, calibration, measurement
    covariance, fitting procedures, candidate family, and selection rule. -/
def fitStateGate (f : FitCommitment) (h : HoldoutSpec)
    (e : EvaluationRecord) : Bool :=
  decide (f.hshFitCompletedAt ≤ f.frozenAt) &&
  decide (f.standardFitCompletedAt ≤ f.frozenAt) &&
  f.snapshot.complete &&
  decide (h.id ≠ "") &&
  decide (f.frozenAt < h.firstAccessAt) &&
  decide (f.snapshot.hshArm.modelVersion ≠ f.snapshot.standardArm.modelVersion) &&
  decide (e.snapshot = f.snapshot) &&
  decide (e.holdoutId = h.id) &&
  decide (h.firstAccessAt ≤ e.evaluatedAt)

/-- Logical witness for a valid confirmatory fit-state comparison. -/
structure ConfirmatoryFitWitness
    (f : FitCommitment) (h : HoldoutSpec) (e : EvaluationRecord) : Prop where
  hshFitCompletedBeforeFreeze : f.hshFitCompletedAt ≤ f.frozenAt
  standardFitCompletedBeforeFreeze : f.standardFitCompletedAt ≤ f.frozenAt
  snapshotComplete : f.snapshot.complete = true
  holdoutIdentityNonempty : h.id ≠ ""
  freezeBeforeFirstHoldoutAccess : f.frozenAt < h.firstAccessAt
  distinctModelVersions :
    f.snapshot.hshArm.modelVersion ≠ f.snapshot.standardArm.modelVersion
  exactFitSnapshotReused : e.snapshot = f.snapshot
  holdoutIdentityMatches : e.holdoutId = h.id
  evaluationAfterFirstAccess : h.firstAccessAt ≤ e.evaluatedAt

theorem witness_implies_gate_true
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (w : ConfirmatoryFitWitness f h e) :
    fitStateGate f h e = true := by
  rcases w with ⟨hH, hS, hComplete, hId, hF, hV, hSnap, hHoldout, hEval⟩
  simp [fitStateGate, hH, hS, hComplete, hId, hF, hV, hSnap, hHoldout, hEval]

theorem incomplete_fit_snapshot_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hincomplete : f.snapshot.complete = false) :
    fitStateGate f h e = false := by
  simp [fitStateGate, hincomplete]

theorem empty_holdout_id_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hempty : h.id = "") :
    fitStateGate f h e = false := by
  simp [fitStateGate, hempty]

theorem changed_fit_snapshot_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne : e.snapshot ≠ f.snapshot) :
    fitStateGate f h e = false := by
  simp [fitStateGate, hne]

theorem changed_shared_parameter_vector_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.sharedState.vectorDigest ≠
        f.snapshot.sharedState.vectorDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne (congrArg (fun s : FitSnapshot => s.sharedState.vectorDigest) heq)

theorem changed_shared_joint_uncertainty_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.sharedState.jointUncertaintyDigest ≠
        f.snapshot.sharedState.jointUncertaintyDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne
    (congrArg (fun s : FitSnapshot => s.sharedState.jointUncertaintyDigest) heq)

theorem changed_hsh_parameter_vector_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.hshArm.specificState.vectorDigest ≠
        f.snapshot.hshArm.specificState.vectorDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne
    (congrArg (fun s : FitSnapshot =>
      s.hshArm.specificState.vectorDigest) heq)

theorem changed_calibration_state_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.calibrationStateDigest ≠ f.snapshot.calibrationStateDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne (congrArg (fun s : FitSnapshot => s.calibrationStateDigest) heq)

theorem changed_measurement_covariance_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.measurementCovarianceDigest ≠
        f.snapshot.measurementCovarianceDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne
    (congrArg (fun s : FitSnapshot => s.measurementCovarianceDigest) heq)

theorem changed_candidate_family_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.candidateFamilyDigest ≠ f.snapshot.candidateFamilyDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne (congrArg (fun s : FitSnapshot => s.candidateFamilyDigest) heq)

theorem changed_selection_rule_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hne :
      e.snapshot.selectionRuleDigest ≠ f.snapshot.selectionRuleDigest) :
    fitStateGate f h e = false := by
  apply changed_fit_snapshot_blocks_gate
  intro heq
  exact hne (congrArg (fun s : FitSnapshot => s.selectionRuleDigest) heq)

theorem freeze_at_or_after_holdout_access_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hlate : h.firstAccessAt ≤ f.frozenAt) :
    fitStateGate f h e = false := by
  have hnot : ¬ f.frozenAt < h.firstAccessAt := by omega
  simp [fitStateGate, hnot]

theorem hsh_fit_completed_after_freeze_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hlate : f.frozenAt < f.hshFitCompletedAt) :
    fitStateGate f h e = false := by
  have hnot : ¬ f.hshFitCompletedAt ≤ f.frozenAt := by omega
  simp [fitStateGate, hnot]

theorem standard_fit_completed_after_freeze_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hlate : f.frozenAt < f.standardFitCompletedAt) :
    fitStateGate f h e = false := by
  have hnot : ¬ f.standardFitCompletedAt ≤ f.frozenAt := by omega
  simp [fitStateGate, hnot]

theorem evaluation_before_holdout_access_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hearly : e.evaluatedAt < h.firstAccessAt) :
    fitStateGate f h e = false := by
  have hnot : ¬ h.firstAccessAt ≤ e.evaluatedAt := by omega
  simp [fitStateGate, hnot]

theorem same_model_version_blocks_gate
    {f : FitCommitment} {h : HoldoutSpec} {e : EvaluationRecord}
    (hsame : f.snapshot.hshArm.modelVersion =
      f.snapshot.standardArm.modelVersion) :
    fitStateGate f h e = false := by
  simp [fitStateGate, hsame]

/-! Software-state smoke examples only; no physical fixture or measurement. -/

def demoSharedState : ParameterState :=
  { vectorDigest := "shared-vector-v1"
    jointUncertaintyDigest := "shared-joint-uncertainty-v1" }

def demoHshArm : ModelArmFit :=
  { fitRunId := "hsh-fit-run-v1"
    modelVersion := "hsh-model-v1"
    objectiveDigest := "hsh-objective-v1"
    estimatorDigest := "hsh-estimator-v1"
    specificState :=
      { vectorDigest := "hsh-specific-vector-v1"
        jointUncertaintyDigest := "hsh-specific-joint-uncertainty-v1" } }

def demoStandardArm : ModelArmFit :=
  { fitRunId := "standard-fit-run-v1"
    modelVersion := "standard-model-v1"
    objectiveDigest := "standard-objective-v1"
    estimatorDigest := "standard-estimator-v1"
    specificState :=
      { vectorDigest := "standard-specific-vector-v1"
        jointUncertaintyDigest := "standard-specific-joint-uncertainty-v1" } }

def demoSnapshot : FitSnapshot :=
  { sourceSnapshotId := "source-snapshot-v1"
    fitInputManifestDigest := "fit-input-manifest-v1"
    calibrationStateDigest := "calibration-state-v1"
    measurementCovarianceDigest := "measurement-covariance-v1"
    candidateFamilyDigest := "candidate-family-v1"
    selectionRuleDigest := "selection-rule-v1"
    sharedState := demoSharedState
    hshArm := demoHshArm
    standardArm := demoStandardArm }

def demoFit : FitCommitment :=
  { snapshot := demoSnapshot
    hshFitCompletedAt := 10
    standardFitCompletedAt := 11
    frozenAt := 12 }

def demoHoldout : HoldoutSpec :=
  { id := "holdout-v1"
    firstAccessAt := 20 }

def demoEvaluation : EvaluationRecord :=
  { snapshot := demoSnapshot
    holdoutId := "holdout-v1"
    evaluatedAt := 21 }

def changedSharedSnapshot : FitSnapshot :=
  { demoSnapshot with
    sharedState := { demoSharedState with vectorDigest := "shared-vector-v2" } }

def postHocSelectionSnapshot : FitSnapshot :=
  { demoSnapshot with selectionRuleDigest := "selection-rule-post-hoc" }

def emptySelectionSnapshot : FitSnapshot :=
  { demoSnapshot with selectionRuleDigest := "" }

#eval fitStateGate demoFit demoHoldout demoEvaluation
#eval fitStateGate
  { demoFit with snapshot := changedSharedSnapshot }
  demoHoldout demoEvaluation
#eval fitStateGate
  { demoFit with frozenAt := 20 }
  demoHoldout demoEvaluation
#eval fitStateGate
  { demoFit with snapshot := postHocSelectionSnapshot }
  demoHoldout demoEvaluation
#eval fitStateGate
  { demoFit with snapshot := emptySelectionSnapshot }
  demoHoldout demoEvaluation

#print axioms witness_implies_gate_true
#print axioms incomplete_fit_snapshot_blocks_gate
#print axioms empty_holdout_id_blocks_gate
#print axioms changed_fit_snapshot_blocks_gate
#print axioms changed_shared_parameter_vector_blocks_gate
#print axioms changed_shared_joint_uncertainty_blocks_gate
#print axioms changed_hsh_parameter_vector_blocks_gate
#print axioms changed_calibration_state_blocks_gate
#print axioms changed_measurement_covariance_blocks_gate
#print axioms changed_candidate_family_blocks_gate
#print axioms changed_selection_rule_blocks_gate
#print axioms freeze_at_or_after_holdout_access_blocks_gate
#print axioms hsh_fit_completed_after_freeze_blocks_gate
#print axioms standard_fit_completed_after_freeze_blocks_gate
#print axioms evaluation_before_holdout_access_blocks_gate
#print axioms same_model_version_blocks_gate

end HsHVerification.FitStateFreezeGate
