import Mathlib

/-!
Source-bounded formalization of three distinct authorization relations.

Primary comparators:
* AIM / MUMBench, arXiv:2609.12320, Eq. (1): public versus owner-private
  memory visibility, with separate creator-only update/delete ownership.
* MURMUR, arXiv:2511.17671: user/task scope for instructions in collaborative
  multi-user agents.
* FLOWSEAL, arXiv:2609.14003: information-flow labels and mediated outbound
  writes.

This module proves only abstract separation properties. It does not formalize
the implementations, benchmark results, classifier accuracy, tool-interceptor
completeness, declassifier soundness, or human/agent behavior.
-/

namespace HsHVerification.AldusMultiUserBoundary

inductive Visibility where
  | ownerOnly
  | allUsers
deriving DecidableEq, Repr

/-- AIM-style two-level read visibility. -/
def canRead {User : Type} (owner requester : User) : Visibility → Prop
  | .ownerOnly => requester = owner
  | .allUsers => True

/-- A separate creator-ownership rule for mutation. -/
def canMutate {User : Type} (creator actor : User) : Prop :=
  actor = creator

/-- Abstract task-authority relation, independent of memory readability. -/
def canGovern (authorizedTasks : Finset Nat) (task : Nat) : Prop :=
  task ∈ authorizedTasks

/-- Abstract disclosure relation, independent of task authority. -/
def canDisclose (authorizedRecipients : Finset Nat) (recipient : Nat) : Prop :=
  recipient ∈ authorizedRecipients

theorem ownerOnly_read_is_owner_scoped {User : Type} (owner requester : User) :
    canRead owner requester .ownerOnly ↔ requester = owner := Iff.rfl

theorem allUsers_read_is_universal {User : Type} (owner requester : User) :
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
    ∃ owner requester : Nat, ∃ authorizedTasks : Finset Nat, ∃ task : Nat,
      canRead owner requester .allUsers ∧ ¬ canGovern authorizedTasks task := by
  refine ⟨0, 1, ∅, 7, ?_, ?_⟩
  · trivial
  · simp [canGovern]

/-- Task authority does not by itself authorize disclosure to a recipient. -/
theorem task_authority_does_not_imply_data_disclosure :
    ∃ authorizedTasks authorizedRecipients : Finset Nat, ∃ task recipient : Nat,
      canGovern authorizedTasks task ∧ ¬ canDisclose authorizedRecipients recipient := by
  refine ⟨{7}, ∅, 7, 1, ?_, ?_⟩
  · simp [canGovern]
  · simp [canDisclose]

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
    {User : Type} (owner : User) (team : Set User)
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

#eval canRead 0 1 .allUsers
#eval canRead 0 1 .ownerOnly
#eval canGovern ({7} : Finset Nat) 7
#eval canDisclose (∅ : Finset Nat) 1

#print axioms ownerOnly_read_is_owner_scoped
#print axioms public_read_does_not_imply_mutation
#print axioms public_read_does_not_imply_task_authority
#print axioms task_authority_does_not_imply_data_disclosure
#print axioms stored_public_label_can_expose_owner_private_memory
#print axioms binary_visibility_cannot_represent_proper_team_scope

end HsHVerification.AldusMultiUserBoundary
