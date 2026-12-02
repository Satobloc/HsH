import Mathlib

/-!
# Branch-scoped map composition gate

Primary source motivation:
* Nathan Direct, Meridian Free Build, raw export blob
  7af1561b321f4d9364da5eb111df689efc652827, messages
  845c7190-202f-4fed-8056-b9b81c994fb9 and
  300da217-ffff-416e-8637-9b3327c0a9de (2026-10-09).
* Nathan Direct, Meridian Minkowski Ring Analysis, raw export blob
  56a84cb85d5c386efa4ea11d322d11e95e2c7703, messages
  090f5160-1020-486d-9c42-df3d7dff2063,
  47cf2603-bf28-439c-82b3-1f0e0c2a7dc8, and
  c5525f53-b7cc-4444-8102-3bf6fdb1c892 (2026-10-21).
* Source-fidelity audit: HsH issue #1495.

The October 9 local-radiality / mass-retarded-time-sheet discussion and the
later Klein-Fabric / Forest-normalization branch must not be silently fused.
The recovered sources do not provide a transition map between them.

This module is an abstract type-level workflow contract. It does NOT assert
that any particular transition map exists, that two branches are equivalent,
or that a physical prediction transfers. It formalizes only that:
* each map names its source and target branch through dependent type indices;
* staged maps compose only when their intermediate branch indices match;
* composition additionally requires an explicit intermediate-domain
  compatibility condition; and
* a claim can be transported across branches only through an explicit map.

No physical system, numerical fixture, fitted value, or empirical datum is
introduced here.
-/

namespace HsHVerification.EnheduannaBranchScopedMapComposition

universe u v

/-- A partial, source-grounded map between two explicitly identified model branches. -/
structure BranchMap {Branch : Type u} (Carrier : Branch → Type v)
    (Source Target : Branch) where
  apply : Carrier Source → Carrier Target
  admissible : Carrier Source → Prop
  targetAdmissible : Carrier Target → Prop
  preserves : ∀ x, admissible x → targetAdmissible (apply x)

/-- Compose maps only when the first target branch is the second source branch.
    The compatibility witness ensures every admissible first-stage output
    lies in the second map's declared domain. -/
def compose {Branch : Type u} {Carrier : Branch → Type v}
    {A B C : Branch}
    (first : BranchMap Carrier A B)
    (second : BranchMap Carrier B C)
    (compatible : ∀ x, first.admissible x → second.admissible (first.apply x)) :
    BranchMap Carrier A C where
  apply := fun x => second.apply (first.apply x)
  admissible := first.admissible
  targetAdmissible := second.targetAdmissible
  preserves := by
    intro x hx
    exact second.preserves (first.apply x) (compatible x hx)

/-- The composed map reaches the final target's admissible region. -/
theorem compose_preserves_target
    {Branch : Type u} {Carrier : Branch → Type v}
    {A B C : Branch}
    (first : BranchMap Carrier A B)
    (second : BranchMap Carrier B C)
    (compatible : ∀ x, first.admissible x → second.admissible (first.apply x))
    (x : Carrier A)
    (hx : first.admissible x) :
    (compose first second compatible).targetAdmissible
      ((compose first second compatible).apply x) := by
  exact (compose first second compatible).preserves x hx

/-- Associating a three-edge branch path does not change its composite map.
    Both intermediate-domain compatibility witnesses remain explicit.
    This is a type-level composition law only; it does not assert that any
    physical branch path exists or that two distinct branches are equivalent. -/
theorem compose_assoc
    {Branch : Type u} {Carrier : Branch → Type v}
    {A B C D : Branch}
    (first : BranchMap Carrier A B)
    (second : BranchMap Carrier B C)
    (third : BranchMap Carrier C D)
    (compatible12 : ∀ x, first.admissible x → second.admissible (first.apply x))
    (compatible23 : ∀ y, second.admissible y → third.admissible (second.apply y)) :
    compose (compose first second compatible12) third
      (fun x hx => compatible23 (first.apply x) (compatible12 x hx))
    =
    compose first (compose second third compatible23) compatible12 := by
  cases first with
  | mk f₁ a₁ t₁ p₁ =>
    cases second with
    | mk f₂ a₂ t₂ p₂ =>
      cases third with
      | mk f₃ a₃ t₃ p₃ =>
        rfl

/-- Transporting a target-branch claim requires an explicit map witness. -/
def transportClaim
    {Branch : Type u} {Carrier : Branch → Type v}
    {A B : Branch}
    (map : BranchMap Carrier A B)
    (claim : Carrier B → Prop)
    (x : Carrier A) : Prop :=
  map.admissible x → claim (map.apply x)

/-- Claim transport along a composed path agrees with staged transport
    when the intermediate-domain compatibility witness is supplied. -/
theorem transport_compose
    {Branch : Type u} {Carrier : Branch → Type v}
    {A B C : Branch}
    (first : BranchMap Carrier A B)
    (second : BranchMap Carrier B C)
    (compatible : ∀ x, first.admissible x → second.admissible (first.apply x))
    (claim : Carrier C → Prop)
    (x : Carrier A) :
    transportClaim (compose first second compatible) claim x ↔
      (first.admissible x → transportClaim second claim (first.apply x)) := by
  constructor
  · intro h hx _
    exact h hx
  · intro h hx
    exact h hx (compatible x hx)

/-- An identity map is branch-local: it starts and ends in the same branch. -/
def identity
    {Branch : Type u} {Carrier : Branch → Type v}
    (A : Branch) : BranchMap Carrier A A where
  apply := id
  admissible := fun _ => True
  targetAdmissible := fun _ => True
  preserves := by
    intro _ _
    trivial

/-- Identity transport does not change a claim within one branch. -/
theorem transport_identity
    {Branch : Type u} {Carrier : Branch → Type v}
    (A : Branch)
    (claim : Carrier A → Prop)
    (x : Carrier A) :
    transportClaim (identity A) claim x ↔ claim x := by
  simp [transportClaim, identity]

#print axioms compose_assoc
#print axioms compose_preserves_target
#print axioms transport_compose
#print axioms transport_identity

end HsHVerification.EnheduannaBranchScopedMapComposition


/-!
# Five-object typed representation graph and path-coherence gate

Nathan Direct 2026-11-03 supplies the five distinct representation levels:
primary observation, secondary physical demonstrator, tertiary dynamic model,
quaternary static geometry, and pentary mathematics. The edge taxonomy below
is reconstructed from the existing PR architecture note: measurement and
calibration; physical realization; simulation and forward evolution; snapshot,
projection and rendering; mathematical formalization and interpretation.

This is a directed typed graph, not a prescribed linear chain. Edge kinds are
not inferred from level order. Node metadata carries identifiers for frame,
units, parameter ancestry, calibration ancestry, uncertainty, and tolerances.
Those identifiers and source locators are bookkeeping fields, not proofs that
the cited source or physical semantics are correct.

The existing BranchMap.compose requires the second map to accept every
first-stage admissible output. composeRestricted instead composes on the
explicit intersection domain. It does not assert that this domain is nonempty.
A typed path preserves the ordered edge evidence and the composed partial map.
Associativity of one path is proved separately from coherence of distinct
paths. Readout coherence is tested only on the common admissible domain; an
empty common domain makes that test vacuous and must not count as evidence.

No physical map, measured system, numerical fixture, fit, or empirical datum
is instantiated by this abstract contract.
-/

namespace HsHVerification.EnheduannaFiveObjectTypedGraph

open HsHVerification.EnheduannaBranchScopedMapComposition

universe u v w

/-- The five distinct representational objects; no linear order is imposed. -/
inductive RepresentationLevel
  | primaryObservation
  | secondaryPhysicalDemonstrator
  | tertiaryDynamicModel
  | quaternaryStaticGeometry
  | pentaryMathematics
  deriving DecidableEq, Repr

/-- Semantics of an edge, independent of its source/target level labels. -/
inductive EdgeKind
  | measurementCalibration
  | physicalRealization
  | simulationForwardEvolution
  | snapshotProjectionRendering
  | mathematicalFormalizationInterpretation
  deriving DecidableEq, Repr

/-- Endpoint metadata that must match exactly at a typed composition boundary. -/
structure RepresentationMetadata where
  frameId : String
  unitId : String
  parameterAncestryId : String
  calibrationAncestryId : String
  uncertaintyContractId : String
  toleranceContractId : String
  deriving DecidableEq, Repr

/-- A representation object with an explicit carrier and source revision. -/
structure RepresentationNode where
  level : RepresentationLevel
  carrier : Type v
  metadata : RepresentationMetadata
  sourceRevisionId : String

/-- Edge provenance and endpoint metadata. String identifiers are locators,
not source-authentication proofs. -/
structure EdgeEvidence where
  kind : EdgeKind
  sourceLocatorId : String
  operationId : String
  sourceRevisionId : String
  targetRevisionId : String
  sourceMetadata : RepresentationMetadata
  targetMetadata : RepresentationMetadata

/-- A partial inverse on an explicitly declared target subset. If its domain
is True, the two inverse equations provide a total two-sided inverse. -/
structure PartialInverse {A B : Type v} (f : A → B) where
  domain : B → Prop
  apply : ∀ y, domain y → A
  left_inverse : ∀ y hy, f (apply y hy) = y
  right_inverse : ∀ x, ∀ hx : domain (f x), apply (f x) hx = x

/-- Either no inverse is asserted, or a partial inverse is supplied with
explicit left- and right-inverse equations on its declared domain. -/
inductive EdgeDirectionality {A B : Type v} (f : A → B) : Type v
  | forwardOnly
  | partialInverse (witness : PartialInverse f)

/-- One typed directed edge. Matching the intermediate RepresentationNode
also matches its carrier, frame, units, parameter ancestry, calibration,
uncertainty, tolerance, and source revision. -/
structure TypedEdge (Source Target : RepresentationNode) where
  evidence : EdgeEvidence
  metadataMatches :
    evidence.sourceRevisionId = Source.sourceRevisionId ∧
    evidence.targetRevisionId = Target.sourceRevisionId ∧
    evidence.sourceMetadata = Source.metadata ∧
    evidence.targetMetadata = Target.metadata
  map : BranchMap (fun node => node.carrier) Source Target
  directionality : EdgeDirectionality map.apply
  /-- A supplied partial inverse is defined only on values admitted by this
      edge's target map. It may cover a strict subset of that region. -/
  inverseDomainSubset :
    match directionality with
    | .forwardOnly => True
    | .partialInverse witness =>
        ∀ y, witness.domain y → map.targetAdmissible y

/-- A partial inverse cannot silently enlarge the edge's target-admissible
    region: its declared domain is explicitly contained in that region. -/
theorem partialInverseDomain_subset_targetAdmissible
    {Source Target : RepresentationNode}
    (edge : TypedEdge Source Target)
    (witness : PartialInverse edge.map.apply)
    (hdir : edge.directionality = .partialInverse witness) :
    ∀ y, witness.domain y → edge.map.targetAdmissible y := by
  cases edge with
  | mk evidence metadataMatches map directionality inverseDomainSubset =>
    cases directionality with
    | forwardOnly => cases hdir
    | partialInverse actual =>
      cases hdir
      exact inverseDomainSubset

/-- Composition restricted to the exact intersection of the two admissible
domains. Unlike BranchMap.compose, this does not require global inclusion of
the first image in the second domain. -/
def composeRestricted {Branch : Type u} {carrier : Branch → Type v}
    {A B C : Branch}
    (first : BranchMap carrier A B)
    (second : BranchMap carrier B C) :
    BranchMap carrier A C where
  apply := fun x => second.apply (first.apply x)
  admissible := fun x =>
    first.admissible x ∧ second.admissible (first.apply x)
  targetAdmissible := second.targetAdmissible
  preserves := by
    intro x hx
    exact second.preserves (first.apply x) hx.2

/-- The restricted composite is defined exactly on the intersection domain. -/
theorem composeRestricted_domain_iff
    {Branch : Type u} {carrier : Branch → Type v}
    {A B C : Branch}
    (first : BranchMap carrier A B)
    (second : BranchMap carrier B C)
    (x : carrier A) :
    (composeRestricted first second).admissible x ↔
      first.admissible x ∧ second.admissible (first.apply x) :=
  Iff.rfl

/-- When global compatibility is supplied, the restricted domain reduces to
the first map's domain; the existing compose is the non-restricting special
case. -/
theorem composeRestricted_domain_eq_first_of_compatible
    {Branch : Type u} {carrier : Branch → Type v}
    {A B C : Branch}
    (first : BranchMap carrier A B)
    (second : BranchMap carrier B C)
    (compatible : ∀ x, first.admissible x →
      second.admissible (first.apply x))
    (x : carrier A) :
    (composeRestricted first second).admissible x ↔ first.admissible x := by
  constructor
  · intro h
    exact h.1
  · intro h
    exact ⟨h, compatible x h⟩

/-- Both parenthesizations perform the same composite function. -/
theorem composeRestricted_assoc_apply
    {Branch : Type u} {carrier : Branch → Type v}
    {A B C D : Branch}
    (first : BranchMap carrier A B)
    (second : BranchMap carrier B C)
    (third : BranchMap carrier C D) :
    (composeRestricted (composeRestricted first second) third).apply =
      (composeRestricted first (composeRestricted second third)).apply := by
  funext x
  rfl

/-- Both parenthesizations also retain exactly the same intersection domain. -/
theorem composeRestricted_assoc_domain
    {Branch : Type u} {carrier : Branch → Type v}
    {A B C D : Branch}
    (first : BranchMap carrier A B)
    (second : BranchMap carrier B C)
    (third : BranchMap carrier C D)
    (x : carrier A) :
    (composeRestricted (composeRestricted first second) third).admissible x ↔
      (composeRestricted first (composeRestricted second third)).admissible x := by
  simp [composeRestricted, and_assoc]

/-- A path is a sequence of typed edges with exact intermediate node identity.
No assumption is made that levels increase or form a single global chain. -/
inductive TypedPath : RepresentationNode → RepresentationNode → Type (v + 1)
  | edge {Source Target : RepresentationNode}
      (edge : TypedEdge Source Target) : TypedPath Source Target
  | concat {Source Middle Target : RepresentationNode}
      (first : TypedPath Source Middle)
      (second : TypedPath Middle Target) : TypedPath Source Target

/-- Ordered edge evidence for the path, retaining each edge's own semantics
and provenance rather than collapsing all edges into one generic projection. -/
def TypedPath.edgeEvidence :
    TypedPath Source Target → List EdgeEvidence
  | .edge edge => [edge.evidence]
  | .concat first second =>
      edgeEvidence first ++ edgeEvidence second

/-- The edge-kind sequence is derived from the ordered evidence sequence. -/
def TypedPath.edgeKinds (path : TypedPath Source Target) : List EdgeKind :=
  path.edgeEvidence.map EdgeEvidence.kind

/-- The path's partial composite map. Each concatenation uses the explicit
intersection domain at its intermediate representation. -/
def TypedPath.toMap :
    TypedPath Source Target →
      BranchMap (fun node => node.carrier) Source Target
  | .edge edge => edge.map
  | .concat first second =>
      composeRestricted first.toMap second.toMap

/-- Reparenthesizing a path preserves its ordered source/operation evidence. -/
theorem pathEvidence_assoc
    {A B C D : RepresentationNode}
    (first : TypedPath A B)
    (second : TypedPath B C)
    (third : TypedPath C D) :
    (TypedPath.concat (TypedPath.concat first second) third).edgeEvidence =
      (TypedPath.concat first (TypedPath.concat second third)).edgeEvidence := by
  simp [TypedPath.edgeEvidence, List.append_assoc]

/-- Reparenthesizing a path preserves its composite action. -/
theorem pathApply_assoc
    {A B C D : RepresentationNode}
    (first : TypedPath A B)
    (second : TypedPath B C)
    (third : TypedPath C D) :
    (TypedPath.concat (TypedPath.concat first second) third).toMap.apply =
      (TypedPath.concat first (TypedPath.concat second third)).toMap.apply := by
  exact composeRestricted_assoc_apply first.toMap second.toMap third.toMap

/-- Reparenthesizing a path preserves its exact admissible source domain. -/
theorem pathDomain_assoc
    {A B C D : RepresentationNode}
    (first : TypedPath A B)
    (second : TypedPath B C)
    (third : TypedPath C D)
    (x : A.carrier) :
    (TypedPath.concat (TypedPath.concat first second) third).toMap.admissible x ↔
      (TypedPath.concat first (TypedPath.concat second third)).toMap.admissible x := by
  exact composeRestricted_assoc_domain first.toMap second.toMap third.toMap x

/-- Two paths have a nonempty common domain only when an actual common
admissible source state is supplied. -/
def commonDomainNonempty
    {Source Target : RepresentationNode}
    (left right : TypedPath Source Target) : Prop :=
  ∃ x, left.toMap.admissible x ∧ right.toMap.admissible x

/-- Full carrier-level agreement on the common admissible domain. -/
def carrierCoherentOnCommonDomain
    {Source Target : RepresentationNode}
    (left right : TypedPath Source Target) : Prop :=
  ∀ x, left.toMap.admissible x → right.toMap.admissible x →
    left.toMap.apply x = right.toMap.apply x

/-- Readout-specific path coherence. Agreement for one readout is weaker
than equality of the full target carriers. -/
def readoutCoherentOnCommonDomain
    {Source Target : RepresentationNode} {Readout : Type w}
    (left right : TypedPath Source Target)
    (readout : Target.carrier → Readout) : Prop :=
  ∀ x, left.toMap.admissible x → right.toMap.admissible x →
    readout (left.toMap.apply x) = readout (right.toMap.apply x)

/-- Full carrier agreement implies agreement for every chosen readout. -/
theorem carrierCoherence_implies_readoutCoherence
    {Source Target : RepresentationNode} {Readout : Type w}
    (left right : TypedPath Source Target)
    (readout : Target.carrier → Readout)
    (coherent : carrierCoherentOnCommonDomain left right) :
    readoutCoherentOnCommonDomain left right readout := by
  intro x hleft hright
  exact congrArg readout (coherent x hleft hright)

/-- One admissible source state with different readouts refutes path
coherence for that readout. This is an explicit failure witness, not a
counterexample to any physical model until real paths and data are supplied. -/
theorem readoutMismatch_refutes_pathCoherence
    {Source Target : RepresentationNode} {Readout : Type w}
    (left right : TypedPath Source Target)
    (readout : Target.carrier → Readout)
    (x : Source.carrier)
    (hleft : left.toMap.admissible x)
    (hright : right.toMap.admissible x)
    (mismatch :
      readout (left.toMap.apply x) ≠ readout (right.toMap.apply x)) :
    ¬ readoutCoherentOnCommonDomain left right readout := by
  intro coherent
  exact mismatch (coherent x hleft hright)

/-- Coherence is vacuous when the paths have no common admissible source.
Therefore a meaningful coherence claim must also establish a nonempty common
domain or identify the relevant observed subset. -/
theorem readoutCoherence_vacuous_of_empty_common_domain
    {Source Target : RepresentationNode} {Readout : Type w}
    (left right : TypedPath Source Target)
    (readout : Target.carrier → Readout)
    (empty : ¬ commonDomainNonempty left right) :
    readoutCoherentOnCommonDomain left right readout := by
  intro x hleft hright
  exact False.elim (empty ⟨x, hleft, hright⟩)

#eval ([ EdgeKind.measurementCalibration
       , EdgeKind.physicalRealization
       , EdgeKind.simulationForwardEvolution
       , EdgeKind.snapshotProjectionRendering
       , EdgeKind.mathematicalFormalizationInterpretation ])

#print axioms composeRestricted_domain_eq_first_of_compatible
#print axioms composeRestricted_assoc_apply
#print axioms composeRestricted_assoc_domain
#print axioms pathEvidence_assoc
#print axioms pathApply_assoc
#print axioms pathDomain_assoc
#print axioms carrierCoherence_implies_readoutCoherence
#print axioms readoutMismatch_refutes_pathCoherence
#print axioms readoutCoherence_vacuous_of_empty_common_domain
#print axioms partialInverseDomain_subset_targetAdmissible

end HsHVerification.EnheduannaFiveObjectTypedGraph
