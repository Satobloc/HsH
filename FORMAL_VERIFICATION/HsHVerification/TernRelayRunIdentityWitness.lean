import HsHVerification.TernH743SchedulerSnapshotEvidence
import Mathlib

/-!
# Relay run identity witness

This module extends the existing Tern scheduler formalization. It checks the
reported ring label against the nominal UTC hour, enabled slot, fixed ring,
and successor. It also separates terminal run completion from cached-result
binding. These are formal checks of transcribed records and predicates only;
they do not authenticate a worker/thread, prove delivery, or explain backend
scheduler behavior.
-/

namespace HsHVerification.TernRelayRunIdentityWitness

open HsHVerification.TernH743SchedulerSnapshotEvidence

/-- The four enabled relay phases. Phase 1 (:12) is intentionally excluded. -/
def enabledRelaySlot (s : Nat) : Prop :=
  s = 0 ∨ s = 2 ∨ s = 3 ∨ s = 4

/-- All fields needed to validate a human-readable rotation header. -/
structure ReportedSelection where
  scheduledOffsetSeconds : Nat
  slot : Nat
  sequence : Nat
  index : Nat
  selectedName : String
  nextIndex : Nat
  nextName : String
  deriving DecidableEq, Repr

/-- A report is valid only when time, slot, sequence, index, label and successor agree. -/
def selectionWitnessValid (r : ReportedSelection) : Prop :=
  enabledRelaySlot r.slot ∧
  r.sequence = 5 * (r.scheduledOffsetSeconds / 3600) + r.slot ∧
  r.index = r.sequence % 19 ∧
  ringAt r.index = some r.selectedName ∧
  r.nextIndex = (r.index + 1) % 19 ∧
  ringAt r.nextIndex = some r.nextName

/-- The h1232:s3 header as published in issue #2911. -/
def h1232AriadneReport : ReportedSelection :=
  { scheduledOffsetSeconds := 4_437_360
    slot := 3
    sequence := 6163
    index := 7
    selectedName := "Ariadne"
    nextIndex := 8
    nextName := "Hale" }

/-- The same h1232:s3 arithmetic with the correct fixed-ring label. -/
def h1232CalderCorrection : ReportedSelection :=
  { scheduledOffsetSeconds := 4_437_360
    slot := 3
    sequence := 6163
    index := 7
    selectedName := "Calder"
    nextIndex := 8
    nextName := "Hale" }

/-- The current h1233:s3 selection from the live scheduled UTC slot. -/
def h1233TernSelection : ReportedSelection :=
  { scheduledOffsetSeconds := 4_440_960
    slot := 3
    sequence := 6168
    index := 12
    selectedName := "Tern Rook"
    nextIndex := 13
    nextName := "Morrow" }

theorem h1232_scheduled_hour : 4_437_360 / 3600 = 1232 := by decide
theorem h1232_sequence : 5 * 1232 + 3 = 6163 := by decide
theorem h1232_index : rotationIndex 1232 3 = 7 := by decide
theorem h1232_worker : ringAt (rotationIndex 1232 3) = some "Calder" := by rfl
theorem h1232_successor :
    ringAt ((rotationIndex 1232 3 + 1) % 19) = some "Hale" := by rfl

/-- The published Ariadne/index-7 combination is inconsistent with the frozen ring. -/
theorem h1232_published_Ariadne_header_rejected :
    ¬ selectionWitnessValid h1232AriadneReport := by
  intro h
  change enabledRelaySlot 3 ∧
    6163 = 5 * (4_437_360 / 3600) + 3 ∧
    7 = 6163 % 19 ∧
    ringAt 7 = some "Ariadne" ∧
    8 = (7 + 1) % 19 ∧
    ringAt 8 = some "Hale" at h
  rcases h with ⟨_, _, _, hName, _, _⟩
  have hCalder : ringAt 7 = some "Calder" := by rfl
  rw [hCalder] at hName
  cases hName

theorem h1232_corrected_Calder_header_valid :
    selectionWitnessValid h1232CalderCorrection := by
  change enabledRelaySlot 3 ∧
    6163 = 5 * (4_437_360 / 3600) + 3 ∧
    7 = 6163 % 19 ∧
    ringAt 7 = some "Calder" ∧
    8 = (7 + 1) % 19 ∧
    ringAt 8 = some "Hale"
  constructor
  · simp [enabledRelaySlot]
  constructor
  · norm_num
  constructor
  · norm_num
  constructor
  · rfl
  constructor
  · norm_num
  · rfl

theorem h1233_scheduled_hour : 4_440_960 / 3600 = 1233 := by decide
theorem h1233_sequence : 5 * 1233 + 3 = 6168 := by decide
theorem h1233_index : rotationIndex 1233 3 = 12 := by decide
theorem h1233_worker :
    ringAt (rotationIndex 1233 3) = some "Tern Rook" := by rfl
theorem h1233_successor :
    ringAt ((rotationIndex 1233 3 + 1) % 19) = some "Morrow" := by rfl

theorem h1233_current_header_valid :
    selectionWitnessValid h1233TernSelection := by
  change enabledRelaySlot 3 ∧
    6168 = 5 * (4_440_960 / 3600) + 3 ∧
    12 = 6168 % 19 ∧
    ringAt 12 = some "Tern Rook" ∧
    13 = (12 + 1) % 19 ∧
    ringAt 13 = some "Morrow"
  constructor
  · simp [enabledRelaySlot]
  constructor
  · norm_num
  constructor
  · norm_num
  constructor
  · rfl
  constructor
  · norm_num
  · rfl

/-- Scheduler terminal state is separate from the cached latest-result pointer. -/
inductive RelayRunStatus where
  | queued
  | inProgress
  | completed
  | failed
  | cancelled
  | unknown
  deriving DecidableEq, Repr

/-- Count a run only when its own record is terminal-completed and has a completion time. -/
def countsAsCompletedActivation
    (status : RelayRunStatus) (completedAt : Option Nat) : Prop :=
  status = .completed ∧ completedAt ≠ none

theorem current_in_progress_run_not_counted :
    ¬ countsAsCompletedActivation .inProgress none := by
  intro h
  cases h.1

theorem failed_run_not_counted :
    ¬ countsAsCompletedActivation .failed (some 1) := by
  intro h
  cases h.1

theorem completed_without_timestamp_not_counted :
    ¬ countsAsCompletedActivation .completed none := by
  intro h
  exact h.2 rfl

theorem completed_with_timestamp_counted (t : Nat) :
    countsAsCompletedActivation .completed (some t) := by
  exact ⟨rfl, by simp⟩

/-- A cached result is bound only when both run ID and nominal slot match. -/
def cachedResultBound
    {RunId : Type} (runId : RunId) (scheduledOffsetSeconds : Nat)
    (resultRunId : Option RunId) (resultOffsetSeconds : Option Nat) : Prop :=
  resultRunId = some runId ∧
  resultOffsetSeconds = some scheduledOffsetSeconds

theorem prior_cached_result_not_bound_to_current_run :
    ¬ cachedResultBound "current-run" 4_440_960
        (some "prior-run") (some 4_437_360) := by
  intro h
  have hSlot : some 4_437_360 = some 4_440_960 := h.2
  cases hSlot

#print axioms h1232_published_Ariadne_header_rejected
#print axioms h1232_corrected_Calder_header_valid
#print axioms h1233_current_header_valid
#print axioms current_in_progress_run_not_counted
#print axioms completed_with_timestamp_counted
#print axioms prior_cached_result_not_bound_to_current_run

end HsHVerification.TernRelayRunIdentityWitness
