import Mathlib

/-!
Source-bounded formalization of distinct multi-user agent permission relations.

Primary comparators:
* AIM / MUMBench, arXiv:2609.12320: public versus owner-private memory visibility,
  with creator-only mutation.
* MURMUR, arXiv:2511.17671: user/task authority boundaries for instructions.
* Yang et al., arXiv:2604.01350: applicability of locally valid artifacts to
  later users and tasks; semantic, transformation, and procedural contamination.
* FLOWSEAL, arXiv:2609.14003: information-flow labels and mediated outbound writes.

This module proves only abstract separation properties and executes Boolean
witness checks. It does not formalize the papers' implementations, benchmark
results, classifier accuracy, tool-interceptor completeness, declassifier
soundness, or human/agent behavior.
-/

namespace HsHVerification.AldusMultiUserBoundary

inductive Visibility where
  | ownerOnly
  | allUsers
deriving DecidableEq, Repr

/-- AIM-style two-level read visibility. -/
def canRead {User : Type} [DecidableEq User]
    (owner requester : User) : Visibility → Prop
  | .ownerOnly => requester = owner
  | .allUsers => True

/-- Executable mirror of the read predicate. -/
def canReadBool {User : Type} [DecidableEq User]
    (owner requester : User) : Visibility → Bool
  | .ownerOnly => decide (requester = owner)
  | .allUsers => true

theorem canReadBool_true_iff {User : Type} [DecidableEq User]
    (owner requester : User) (v : Visibility) :
    canReadBool owner requester v = true ↔ canRead owner requester v := by
  cases v <;> simp [canReadBool, canRead]

/-- A separate creator-ownership rule for mutation. -/
def canMutate {User : Type} (creator actor : User) : Prop :=
  actor = creator

/-- Abstract task-authority relation, independent of memory readability. -/
def canGovern (authorizedTasks : List Nat) (task : Nat) : Prop :=
  task ∈ authorizedTasks

def canGovernBool (authorizedTasks : List Nat) (task : Nat) : Bool :=
  decide (task ∈ authorizedTasks)

theorem canGovernBool_true_iff (authorizedTasks : List Nat) (task : Nat) :
    canGovernBool authorizedTasks task = true ↔ canGovern authorizedTasks task := by
  simp [canGovernBool, canGovern]

/-- Abstract disclosure relation, independent of task authority. -/
def canDisclose (authorizedRecipients : List Nat) (recipient : Nat) : Prop :=
  recipient ∈ authorizedRecipients

def canDiscloseBool (authorizedRecipients : List Nat) (recipient : Nat) : Bool :=
  decide (recipient ∈ authorizedRecipients)

theorem canDiscloseBool_true_iff
    (authorizedRecipients : List Nat) (recipient : Nat) :
    canDiscloseBool authorizedRecipients recipient = true ↔
      canDisclose authorizedRecipients recipient := by
  simp [canDiscloseBool, canDisclose]

/-- Applicability is a separate condition on the context in which an artifact is reused. -/
def canApply (validContexts : List Nat) (context : Nat) : Prop :=
  context ∈ validContexts

def canApplyBool (validContexts : List Nat) (context : Nat) : Bool :=
  decide (context ∈ validContexts)

theorem canApplyBool_true_iff (validContexts : List Nat) (context : Nat) :
    canApplyBool validContexts context = true ↔ canApply validContexts context := by
  simp [canApplyBool, canApply]

theorem ownerOnly_read_is_owner_scoped {User : Type} [DecidableEq User]
    (owner requester : User) :
    canRead owner requester .ownerOnly ↔ requester = owner := Iff.rfl

theorem allUsers_read_is_universal {User : Type} [DecidableEq User]
    (owner requester : User) :
    canRead owner requester .allUsers := by
  trivial

/-- Public readability does not grant creator-only mutation rights. -/
theorem public_read_does_not_imply_mutation :
    ∃ creator actor : Nat,
      canRead creator actor .allUsers ∧ ¬ canMutate creator actor := by
  refine ⟨0, 1, ?_, ?_⟩
  · trivial
  · simp [canMutate]

/-- A readable memory does not by itself authorize its instruction for a task. -/
theorem public_read_does_not_imply_task_authority :
    ∃ owner requester : Nat, ∃ authorizedTasks : List Nat, ∃ task : Nat,
      canRead owner requester .allUsers ∧ ¬ canGovern authorizedTasks task := by
  refine ⟨0, 1, [], 7, ?_, ?_⟩
  · trivial
  · simp [canGovern]

/-- Task authority does not by itself authorize disclosure to a recipient. -/
theorem task_authority_does_not_imply_data_disclosure :
    ∃ authorizedTasks authorizedRecipients : List Nat, ∃ task recipient : Nat,
      canGovern authorizedTasks task ∧ ¬ canDisclose authorizedRecipients recipient := by
  refine ⟨[7], [], 7, 1, ?_, ?_⟩
  · simp [canGovern]
  · simp [canDisclose]

/-- Public readability does not establish that an artifact is valid in a target context. -/
theorem public_read_does_not_imply_applicability :
    ∃ owner requester : Nat, ∃ validContexts : List Nat, ∃ context : Nat,
      canRead owner requester .allUsers ∧ ¬ canApply validContexts context := by
  refine ⟨0, 1, [], 7, ?_, ?_⟩
  · trivial
  · simp [canApply]

/-- Task authority does not establish that a reused artifact is context-valid. -/
theorem task_authority_does_not_imply_applicability :
    ∃ authorizedTasks validContexts : List Nat, ∃ task context : Nat,
      canGovern authorizedTasks task ∧ ¬ canApply validContexts context := by
  refine ⟨[7], [], 7, 1, ?_, ?_⟩
  · simp [canGovern]
  · simp [canApply]

/-- A wrong stored public label can admit a non-owner that an owner-only label denies. -/
theorem stored_public_label_can_expose_owner_private_memory :
    ∃ owner requester : Nat,
      requester ≠ owner ∧
      canRead owner requester .allUsers ∧
      ¬ canRead owner requester .ownerOnly := by
  refine ⟨0, 1, by decide, ?_, ?_⟩
  · trivial
  · simp [canRead]

/--
A binary owner-only/all-users visibility field cannot represent a proper team
scope containing at least one non-owner while excluding at least one other user.
-/
theorem binary_visibility_cannot_represent_proper_team_scope
    {User : Type} [DecidableEq User] (owner : User) (team : List User)
    (hMember : ∃ x, x ∈ team ∧ x ≠ owner)
    (hOutside : ∃ y, y ∉ team) :
    ∀ v : Visibility, ∃ u, ¬ (canRead owner u v ↔ u ∈ team) := by
  intro v
  cases v with
  | ownerOnly =>
      obtain ⟨x, hxTeam, hxNe⟩ := hMember
      refine ⟨x, ?_⟩
      simp [canRead, hxTeam, hxNe]
  | allUsers =>
      obtain ⟨y, hyOutside⟩ := hOutside
      refine ⟨y, ?_⟩
      simp [canRead, hyOutside]

#eval canReadBool 0 1 .allUsers
#eval canReadBool 0 1 .ownerOnly
#eval canGovernBool [7] 7
#eval canDiscloseBool [] 1
#eval canApplyBool [7] 8

#print axioms canReadBool_true_iff
#print axioms canGovernBool_true_iff
#print axioms canDiscloseBool_true_iff
#print axioms canApplyBool_true_iff
#print axioms public_read_does_not_imply_mutation
#print axioms public_read_does_not_imply_task_authority
#print axioms task_authority_does_not_imply_data_disclosure
#print axioms public_read_does_not_imply_applicability
#print axioms task_authority_does_not_imply_applicability
#print axioms stored_public_label_can_expose_owner_private_memory
#print axioms binary_visibility_cannot_represent_proper_team_scope

end HsHVerification.AldusMultiUserBoundary
