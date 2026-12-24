import HsHVerification.OrsonEvidenceFlowScope
import Mathlib

/-!
# Execution provenance and evidence-support projections

Primary source: Wang et al., "From Agent Traces to Trust: A Survey of Evidence
Tracing and Execution Provenance in LLM Agents", arXiv:2606.04990v6,
2026-10-15, §§1, 3.1–3.3, Appendix A–B.

The paper distinguishes a typed execution-provenance graph from its
evidence-tracing/support view. The support view retains Support, Contradict,
Invalidate and Derive relations while excluding causal and procedural
relations. This module also defines an assistant-reconstructed complementary
influence view containing DependOn, Trigger, Update, Use and Generate.

Deliberate limits: this is a finite relation-partition kernel, not a complete
reimplementation of the paper's projection. It does not yet enforce every
relation's endpoint signature or temporal constraint, compute the derived
Support-candidate links from qualifying content-flow paths, or model
provenance-origin and trace-assurance attributes. The influence projection
is our explicit complementary map, not a named function in the paper.

The finite examples are logical witnesses, not recorded agent traces, human
or model outputs, measured cognition, or evidence of consciousness. No P1
protocol, dataset, trial, manuscript, or paper gate is changed.
-/

namespace HsHVerification.OrsonExecutionProvenanceProjection

open HsHVerification.OrsonEvidenceFlowScope

inductive UnitKind where
  | evidence
  | execution
  deriving DecidableEq, Repr

/-- One artifact or one execution occurrence, scoped to an exact task/run/
    model/version/policy/session. Local IDs are not global identities. -/
structure ProvenanceUnit where
  scope : ScopeKey
  kind : UnitKind
  localId : Nat
  deriving DecidableEq, Repr

/-- Relation vocabulary from the source survey. -/
inductive ProvenanceRelation where
  | support
  | contradict
  | invalidate
  | derive
  | dependOn
  | trigger
  | update
  | use
  | generate
  deriving DecidableEq, Repr

structure ProvenanceEdge where
  source : ProvenanceUnit
  target : ProvenanceUnit
  relation : ProvenanceRelation
  deriving DecidableEq, Repr

structure ExecutionProvenance where
  scope : ScopeKey
  edges : Finset ProvenanceEdge
  deriving DecidableEq

/-- The four semantic/derivational relations retained by evidence tracing. -/
def isEvidenceRelation : ProvenanceRelation → Bool
  | .support | .contradict | .invalidate | .derive => true
  | _ => false

/-- The five causal/procedural relations kept in the complementary view. -/
def isInfluenceRelation : ProvenanceRelation → Bool
  | .dependOn | .trigger | .update | .use | .generate => true
  | _ => false

abbrev EvidenceView := Finset ProvenanceEdge
abbrev InfluenceView := Finset ProvenanceEdge

/-- Projection from the full execution graph to semantic evidence relations. -/
def evidenceProjection (g : ExecutionProvenance) : EvidenceView :=
  g.edges.filter (fun e => isEvidenceRelation e.relation)

/-- Assistant-defined complementary projection to causal/procedural relations. -/
def influenceProjection (g : ExecutionProvenance) : InfluenceView :=
  g.edges.filter (fun e => isInfluenceRelation e.relation)

/-- Every relation in the declared vocabulary belongs to exactly one view. -/
theorem relation_partition (r : ProvenanceRelation) :
    (isEvidenceRelation r = true ∧ isInfluenceRelation r = false) ∨
    (isEvidenceRelation r = false ∧ isInfluenceRelation r = true) := by
  cases r <;> simp [isEvidenceRelation, isInfluenceRelation]

/-- Evidence projection distributes over graph-edge union. -/
theorem evidence_projection_union
    (left right : ExecutionProvenance) :
    evidenceProjection ⟨left.scope, left.edges ∪ right.edges⟩ =
      evidenceProjection left ∪ evidenceProjection right := by
  ext edge
  simp only [evidenceProjection, Finset.mem_filter, Finset.mem_union]
  tauto

/-- Influence projection distributes over graph-edge union. -/
theorem influence_projection_union
    (left right : ExecutionProvenance) :
    influenceProjection ⟨left.scope, left.edges ∪ right.edges⟩ =
      influenceProjection left ∪ influenceProjection right := by
  ext edge
  simp only [influenceProjection, Finset.mem_filter, Finset.mem_union]
  tauto

/-- Union is admitted only within one exact task/run/model/version/policy/session
    scope. A local item ID in one run is not silently pooled with another. -/
def scopeCompatibleUnion
    (left right : ExecutionProvenance) : Option ExecutionProvenance :=
  if left.scope = right.scope then
    some ⟨left.scope, left.edges ∪ right.edges⟩
  else
    none

theorem scope_mismatch_union_rejected
    (left right : ExecutionProvenance)
    (hScope : left.scope ≠ right.scope) :
    scopeCompatibleUnion left right = none := by
  simp [scopeCompatibleUnion, hScope]

/-- Nested graph union followed by evidence projection equals projecting each
    graph first and then taking the union, provided the exact scopes agree. -/
theorem scope_compatible_union_evidence_projection
    (left right : ExecutionProvenance)
    (hScope : left.scope = right.scope) :
    (scopeCompatibleUnion left right).map evidenceProjection =
      some (evidenceProjection left ∪ evidenceProjection right) := by
  unfold scopeCompatibleUnion
  rw [if_pos hScope]
  exact congrArg some (evidence_projection_union left right)

/-- The same composition law holds for the complementary influence view. -/
theorem scope_compatible_union_influence_projection
    (left right : ExecutionProvenance)
    (hScope : left.scope = right.scope) :
    (scopeCompatibleUnion left right).map influenceProjection =
      some (influenceProjection left ∪ influenceProjection right) := by
  unfold scopeCompatibleUnion
  rw [if_pos hScope]
  exact congrArg some (influence_projection_union left right)

def testScope : ScopeKey :=
  ⟨"task-A", "run-1", "model-X", "version-1", "policy-1", "session-1"⟩

def sourceUnit : ProvenanceUnit := ⟨testScope, .evidence, 1⟩
def claimUnit : ProvenanceUnit := ⟨testScope, .evidence, 2⟩
def reasoningUnit : ProvenanceUnit := ⟨testScope, .execution, 10⟩
def decisionUnit : ProvenanceUnit := ⟨testScope, .execution, 11⟩

def supportEdge : ProvenanceEdge := ⟨sourceUnit, claimUnit, .support⟩
def useEdge : ProvenanceEdge := ⟨reasoningUnit, sourceUnit, .use⟩
def triggerEdge : ProvenanceEdge := ⟨sourceUnit, decisionUnit, .trigger⟩

def worldWithInfluence : ExecutionProvenance :=
  ⟨testScope, {supportEdge, useEdge, triggerEdge}⟩

def worldWithoutInfluence : ExecutionProvenance :=
  ⟨testScope, {supportEdge}⟩

def worldWithoutSupport : ExecutionProvenance :=
  ⟨testScope, {useEdge, triggerEdge}⟩

/-- The same support view is compatible with different execution influence. -/
theorem same_evidence_view_different_influence_view :
    evidenceProjection worldWithInfluence =
      evidenceProjection worldWithoutInfluence ∧
    influenceProjection worldWithInfluence ≠
      influenceProjection worldWithoutInfluence := by
  constructor <;> decide

/-- Therefore no resolver using only the support view can recover the
    influence view for every execution graph. -/
theorem no_evidence_only_influence_resolver :
    ¬ ∃ resolve : EvidenceView → InfluenceView,
      ∀ g : ExecutionProvenance,
        resolve (evidenceProjection g) = influenceProjection g := by
  rintro ⟨resolve, hresolve⟩
  have hWith := hresolve worldWithInfluence
  have hWithout := hresolve worldWithoutInfluence
  have hSame := same_evidence_view_different_influence_view.1
  have hDifferent := same_evidence_view_different_influence_view.2
  rw [hSame] at hWith
  exact hDifferent (hWith.symm.trans hWithout)

/-- The converse loss is also possible: the same influence view can coexist
    with different semantic support views. -/
theorem same_influence_view_different_evidence_view :
    influenceProjection worldWithInfluence =
      influenceProjection worldWithoutSupport ∧
    evidenceProjection worldWithInfluence ≠
      evidenceProjection worldWithoutSupport := by
  constructor <;> decide

#eval (
  (evidenceProjection worldWithInfluence).card,
  (influenceProjection worldWithInfluence).card,
  (evidenceProjection worldWithoutInfluence).card,
  (influenceProjection worldWithoutInfluence).card
)

#print axioms relation_partition
#print axioms evidence_projection_union
#print axioms influence_projection_union
#print axioms scope_mismatch_union_rejected
#print axioms scope_compatible_union_evidence_projection
#print axioms scope_compatible_union_influence_projection
#print axioms same_evidence_view_different_influence_view
#print axioms no_evidence_only_influence_resolver
#print axioms same_influence_view_different_evidence_view

end HsHVerification.OrsonExecutionProvenanceProjection
