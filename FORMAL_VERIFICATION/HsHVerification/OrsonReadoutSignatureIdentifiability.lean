import HsHVerification.OrsonEvidenceFlowScope
import Mathlib

/-!
# CRTC readout-signature identity gate (assistant reconstruction)

Source: Orson Vay, COGNITIVE_READOUT_TARGET_CONTRACT_v0.1.md,
2026-11-20, Git blob a5b997e63f01a698f201c30940d3e29a702cdd29.
That contract is PROPOSED / SOURCE-GROUNDED / NOT A VALIDATED INSTRUMENT /
NOT A P1 PROTOCOL AMENDMENT.

Existing source-bounded ScopeKey:
HsHVerification.OrsonEvidenceFlowScope.ScopeKey
(task, run, model, model version, policy, session).

This module adds an explicit typed representation of the remaining CRTC
readout-signature coordinates. It proves a schema-level counterexample:
equal ScopeKey projections can still have different targets and criteria.
This is not evidence that any existing dataset actually mixed them.

All strings are opaque source keys. No category ontology or empirical
normalization is asserted. The witness is logical, not a model output,
measured observation, physical fixture, or cognition result.
-/

namespace HsHVerification.OrsonReadoutSignatureIdentifiability

open HsHVerification.OrsonEvidenceFlowScope

/-- Full CRTC readout identity: ScopeKey plus the remaining declared
    endpoint/configuration and readout coordinates from CRTC v0.1. -/
structure ReadoutSignatureKey where
  scope : ScopeKey
  endpointConfig : String
  unit : String
  informationState : String
  target : String
  criterion : String
  channel : String
  intervention : String
  dependenceGraph : String
  validation : String
  evidenceStatus : String
  deriving DecidableEq, Repr

/-- Lossy projection retaining only the existing task/run/model/version/
    policy/session scope. -/
def scopeProjection (key : ReadoutSignatureKey) : ScopeKey :=
  key.scope

def sharedScope : ScopeKey :=
  ⟨"task-1", "run-1", "model-A", "version-1", "policy-1", "session-1"⟩

/-- A gold-correctness readout. -/
def goldReadout : ReadoutSignatureKey :=
  ⟨sharedScope, "endpoint/config-A", "answer", "after-answer",
    "gold-correctness", "versioned-gold-key", "binary-label",
    "no-intervention", "declared-dependence-graph",
    "holdout-validation", "source-reanalysis"⟩

/-- A judge-score readout with the same task/run/model/session scope but a
    different target and criterion. -/
def judgeReadout : ReadoutSignatureKey :=
  { goldReadout with
      target := "judge-score"
      criterion := "versioned-judge" }

theorem scope_projection_collision :
    scopeProjection goldReadout = scopeProjection judgeReadout ∧
    goldReadout.target ≠ judgeReadout.target ∧
    goldReadout.criterion ≠ judgeReadout.criterion := by
  decide

/-- The existing ScopeKey projection is not an injective identifier for
    the full CRTC readout signature. -/
theorem scope_projection_not_injective :
    ¬ Function.Injective scopeProjection := by
  intro hInjective
  have hCollision := scope_projection_collision
  have hSameKey : goldReadout = judgeReadout :=
    hInjective hCollision.1
  have hSameTarget :
      goldReadout.target = judgeReadout.target :=
    congrArg ReadoutSignatureKey.target hSameKey
  exact hCollision.2.1 hSameTarget

theorem full_signature_equality_preserves_scope
    (left right : ReadoutSignatureKey)
    (h : left = right) :
    scopeProjection left = scopeProjection right := by
  cases h
  rfl

#eval decide (scopeProjection goldReadout = scopeProjection judgeReadout)
#eval decide (goldReadout = judgeReadout)

#print axioms scope_projection_collision
#print axioms scope_projection_not_injective
#print axioms full_signature_equality_preserves_scope

end HsHVerification.OrsonReadoutSignatureIdentifiability
