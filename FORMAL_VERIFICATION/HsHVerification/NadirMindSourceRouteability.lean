import Mathlib

/-!
# Nadir / Review-MIND: finite source-routeability condition

Source basis: the public report body in HsH issue #2848, whose declared
content SHA-256 is
`b18b9935adb08a9e17f9fd10f1b7c12ca910aebb0711bc79d8d0fbee555d3ea1`.

The report states that the selector's complete possible-kind range is the
14-element list below, while the `preference_runtime` family declares
`preference` and `behavior`.

This module formalizes only that finite transcription and the logical
consequence of a range bound. The report does not identify the source
repository/path/commit/blob for the registry and classifier, and this review
did not inspect the HSH_RESOURCES payload. Therefore the source-to-table
translation is NOT independently verified here.

Lean checks these formalized propositions only. It does not establish that
the Python source has this range, that the registry is current, that routing
was intended, that any worker missed information, or that personal-preference
retrieval should be enabled. The latter requires a separate purpose/scope/
consent decision.
-/

namespace HsHVerification.NadirMindSourceRouteability

inductive SourceKind where
  | directive
  | control
  | planning
  | priority
  | identity
  | continuity
  | experience
  | tool
  | plugin
  | skill
  | capability
  | history
  | provenance
  | conversation
  | preference
  | behavior
  | task
  | handoff
  deriving DecidableEq, Repr

/-- Finite union of all selector outputs as reported in issue #2848. -/
def reportedSelectorRange : List SourceKind :=
  [ .directive, .control, .planning, .priority, .identity, .continuity
  , .experience, .tool, .plugin, .skill, .capability, .history
  , .provenance, .conversation ]

/-- Kinds registered for the reported preference-runtime family. -/
def preferenceRuntimeKinds : List SourceKind :=
  [ .preference, .behavior ]

/-- Kinds the report says exist in HsH Common but lack direct tag rules. -/
def taskHandoffKinds : List SourceKind :=
  [ .task, .handoff ]

/-- A family is selected exactly when the wanted-kind list intersects it. -/
def familySelected (wanted family : List SourceKind) : Prop :=
  ∃ kind, kind ∈ wanted ∧ kind ∈ family

/-- Executable Boolean form of the same finite intersection test. -/
def familySelectedBool (wanted family : List SourceKind) : Bool :=
  wanted.any (fun kind => family.contains kind)

/-- The reported selector range omits both preference-runtime kinds. -/
theorem preference_runtime_disjoint_from_reported_range :
    ∀ kind, kind ∈ reportedSelectorRange → kind ∉ preferenceRuntimeKinds := by
  intro kind hkRange hkPreference
  cases kind <;> simp [reportedSelectorRange, preferenceRuntimeKinds] at hkRange hkPreference

/-- Conditional finite result: the reported range cannot select preference_runtime. -/
theorem preference_runtime_unreachable :
    ¬ familySelected reportedSelectorRange preferenceRuntimeKinds := by
  rintro ⟨kind, hkRange, hkPreference⟩
  exact (preference_runtime_disjoint_from_reported_range kind hkRange) hkPreference

/-- The reported selector range also omits the direct task/handoff kinds.
    This does not imply that the HsH Common family is wholly unreachable:
    the report says it may be selected indirectly through other kinds. -/
theorem task_handoff_kinds_absent_from_reported_range :
    ∀ kind, kind ∈ reportedSelectorRange → kind ∉ taskHandoffKinds := by
  intro kind hkRange hkTaskHandoff
  cases kind <;> simp [reportedSelectorRange, taskHandoffKinds] at hkRange hkTaskHandoff

/-- If every output of a classifier lies in the reported range, no event
    can select the preference-runtime family under the report's intersection
    selection rule. This theorem is conditional on the range-bound premise. -/
theorem range_bound_implies_preference_runtime_unreachable
    {Tag : Type}
    (classifier : Tag → List SourceKind)
    (hRange : ∀ tag kind, kind ∈ classifier tag → kind ∈ reportedSelectorRange) :
    ∀ tag, ¬ familySelected (classifier tag) preferenceRuntimeKinds := by
  intro tag hSelected
  rcases hSelected with ⟨kind, hkClassifier, hkPreference⟩
  have hkRange : kind ∈ reportedSelectorRange := hRange tag kind hkClassifier
  exact (preference_runtime_disjoint_from_reported_range kind hkRange) hkPreference

#eval familySelectedBool reportedSelectorRange preferenceRuntimeKinds
#eval familySelectedBool reportedSelectorRange taskHandoffKinds
#eval reportedSelectorRange.length

#print axioms preference_runtime_unreachable
#print axioms range_bound_implies_preference_runtime_unreachable

end HsHVerification.NadirMindSourceRouteability
