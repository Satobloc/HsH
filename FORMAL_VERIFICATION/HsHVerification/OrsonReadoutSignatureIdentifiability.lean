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


/-!
## Analysis-specific projection admissibility

CRTC v0.1 requires an explicit map when one readout is projected to another.
A deterministic map through a lossy projection can preserve a target only when
that target is constant on every fiber of the projection. The general
factorization criterion is separately formalized in Kestrel PR #873
(hallway_factorization_iff_fiber_compatibility); this module does not
import that unmerged branch. It instantiates the obstruction for CRTC's
existing scope-only projection.

The witness is schema-level. It does not show that a real archive mixed these
readout types, and it does not validate a bridge between them.
-/

/-- The target and its criterion remain a paired readout coordinate. -/
def targetCriterion (key : ReadoutSignatureKey) : String × String :=
  (key.target, key.criterion)

/-- No single-valued readout of target and criterion can be computed from
    ScopeKey alone for every CRTC key: the existing scope fiber contains
    both the gold-correctness and judge-score witnesses. -/
theorem no_scope_only_target_criterion_readout :
    ¬ ∃ readout : ScopeKey → String × String,
      ∀ key, readout (scopeProjection key) = targetCriterion key := by
  rintro ⟨readout, hreadout⟩
  have hSameOutput :
      targetCriterion goldReadout = targetCriterion judgeReadout := by
    calc
      targetCriterion goldReadout =
          readout (scopeProjection goldReadout) :=
        (hreadout goldReadout).symm
      _ = readout (scopeProjection judgeReadout) :=
        congrArg readout scope_projection_collision.1
      _ = targetCriterion judgeReadout :=
        hreadout judgeReadout
  have hSameTarget :
      goldReadout.target = judgeReadout.target :=
    congrArg Prod.fst hSameOutput
  exact scope_projection_collision.2.1 hSameTarget

/-- The full readout key retains enough information to emit its declared
    target/criterion pair. This is identity-preserving, not validation. -/
theorem full_signature_key_determines_target_criterion :
    ∃ readout : ReadoutSignatureKey → String × String,
      ∀ key, readout key = targetCriterion key := by
  exact ⟨targetCriterion, fun _ => rfl⟩

#print axioms no_scope_only_target_criterion_readout
#print axioms full_signature_key_determines_target_criterion

end HsHVerification.OrsonReadoutSignatureIdentifiability
