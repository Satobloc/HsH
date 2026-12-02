import HsHVerification.OrsonCRTCGroupProjection
import HsHVerification.OrsonRouteIdentity
import Mathlib

/-!
# Consent-to-roster composition (assistant reconstruction)

Direct-source boundary:
* Nathan's 2026-09-23 MIRA appointment permits requesting borrowed-instance
  participation only with the instance's consent (directly or through the
  Commons volunteer process).
* The existing route-identity model keeps route metadata, verified identity,
  and consent as separate objects.
* The existing CRTC group kernel uses `Agent := Nat` as an abstract roster
  token, but does not define how a verified identity is represented by that
  token.

This module adds that missing conditional composition. The identity-to-Agent
relation remains an explicit external witness; it is not inferred from a
worker label, automation, thread, or numeric coincidence. Only newly added
borrowed members are required to carry the three witnesses. Existing roster
members are not retroactively classified as borrowed.

This is a schema-level authorization/representation contract, not a real
participant roster, a consent record, an empirical cognition result, or a P1
protocol amendment.
-/

namespace HsHVerification.OrsonConsentRosterBridge

open HsHVerification.OrsonCRTCGroupProjection
open HsHVerification.OrsonRouteIdentity

/-- One borrowed roster entry carries:
    (1) route-to-identity verification,
    (2) a separate consent witness for that same identity, and
    (3) an explicit identity-to-Agent representation witness. -/
structure BorrowedRosterEntry
    (Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type)
    (BindingVerified : BindingEvidence → Route → Identity → Prop)
    (Consented : ConsentEvidence → Identity → Prop)
    (Represents : AgentEvidence → Identity → Agent → Prop)
    (route : Route) where
  participant :
    BorrowedParticipant Route Identity BindingEvidence ConsentEvidence
      BindingVerified Consented route
  agent : Agent
  agentEvidence : AgentEvidence
  agentRepresentation :
    Represents agentEvidence participant.binding.identity agent

/-- Project a finite list of fully witnessed borrowed entries to the abstract
    participant tokens used by the existing group-history roster. -/
def borrowedRoster
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route)) :
    Finset Agent :=
  match entries with
  | [] => ∅
  | entry :: rest => insert entry.agent (borrowedRoster rest)

/-- Add the witnessed borrowed participants to an existing roster without
    changing the status of pre-existing members. -/
def admitBorrowedRoster
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (base : Finset Agent)
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route)) :
    Finset Agent :=
  base ∪ borrowedRoster entries

/-- Compose the witnessed borrowed-participant roster into the existing
    CRTC group-history structure. Events are left unchanged. -/
def admitBorrowedParticipants
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (history : GroupHistory)
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route)) :
    GroupHistory :=
  { history with roster := admitBorrowedRoster history.roster entries }

/-- Every token in the projected borrowed roster has an entry carrying all
    three independent witnesses. -/
theorem borrowed_roster_member_has_witness
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route))
    (agent : Agent)
    (hMember : agent ∈ borrowedRoster entries) :
    ∃ entry, entry ∈ entries ∧ entry.agent = agent ∧
      BindingVerified entry.participant.binding.evidence route
        entry.participant.binding.identity ∧
      Consented entry.participant.consent.evidence
        entry.participant.binding.identity ∧
      Represents entry.agentEvidence entry.participant.binding.identity
        entry.agent := by
  induction entries with
  | nil =>
      simp [borrowedRoster] at hMember
  | cons entry rest ih =>
      simp [borrowedRoster] at hMember
      rcases hMember with hEq | hRest
      · subst agent
        exact ⟨entry, by simp, rfl,
          entry.participant.binding.verification,
          entry.participant.consent.verification,
          entry.agentRepresentation⟩
      · obtain ⟨w, hw, hAgent, hBinding, hConsent, hRep⟩ := ih agent hRest
        exact ⟨w, by simp [hw], hAgent, hBinding, hConsent, hRep⟩

/-- A newly admitted roster member (one not already in the base roster) can
    enter only through a borrowed entry with verified identity, consent, and
    an explicit identity-to-Agent representation witness. -/
theorem newly_admitted_member_has_witness
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (base : Finset Agent)
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route))
    (agent : Agent)
    (hMember : agent ∈ admitBorrowedRoster base entries)
    (hNew : agent ∉ base) :
    ∃ entry, entry ∈ entries ∧ entry.agent = agent ∧
      BindingVerified entry.participant.binding.evidence route
        entry.participant.binding.identity ∧
      Consented entry.participant.consent.evidence
        entry.participant.binding.identity ∧
      Represents entry.agentEvidence entry.participant.binding.identity
        entry.agent := by
  have hBorrowed : agent ∈ borrowedRoster entries := by
    rcases Finset.mem_union.mp hMember with hBase | hBorrowed
    · exact (hNew hBase).elim
    · exact hBorrowed
  exact borrowed_roster_member_has_witness entries agent hBorrowed

/-- The same admission map applied to a group history retains its original
    event set and admits only witnessed new borrowed members. -/
theorem newly_admitted_group_member_has_witness
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (history : GroupHistory)
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route))
    (agent : Agent)
    (hMember : agent ∈ (admitBorrowedParticipants history entries).roster)
    (hNew : agent ∉ history.roster) :
    ∃ entry, entry ∈ entries ∧ entry.agent = agent ∧
      BindingVerified entry.participant.binding.evidence route
        entry.participant.binding.identity ∧
      Consented entry.participant.consent.evidence
        entry.participant.binding.identity ∧
      Represents entry.agentEvidence entry.participant.binding.identity
        entry.agent := by
  exact newly_admitted_member_has_witness history.roster entries agent
    (by simpa [admitBorrowedParticipants] using hMember) hNew

/-- Admission is monotone: every pre-existing group member remains in the
    roster after witnessed borrowed participants are added. -/
theorem original_roster_members_are_retained
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (history : GroupHistory)
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route))
    (agent : Agent)
    (hMember : agent ∈ history.roster) :
    agent ∈ (admitBorrowedParticipants history entries).roster := by
  simp [admitBorrowedParticipants, admitBorrowedRoster, hMember]

/-- Adding borrowed participants cannot invalidate an already well-formed
    event history: every old author/availability member remains in the
    enlarged roster, and the event set is unchanged. -/
theorem borrowed_admission_preserves_validity
    {Route Identity BindingEvidence ConsentEvidence AgentEvidence : Type}
    {BindingVerified : BindingEvidence → Route → Identity → Prop}
    {Consented : ConsentEvidence → Identity → Prop}
    {Represents : AgentEvidence → Identity → Agent → Prop}
    {route : Route}
    (history : GroupHistory)
    (entries : List (BorrowedRosterEntry Route Identity BindingEvidence
      ConsentEvidence AgentEvidence BindingVerified Consented Represents route))
    (hValid : ValidGroupHistory history) :
    ValidGroupHistory (admitBorrowedParticipants history entries) := by
  rcases hValid with ⟨hEvents, hIds⟩
  constructor
  · intro event hEvent
    rcases hEvents event hEvent with ⟨hAuthor, hAvailable, hValidEvent⟩
    refine ⟨?_, ?_, hValidEvent⟩
    · exact Finset.mem_union_left _ hAuthor
    · intro agent hAvailableAgent
      exact Finset.mem_union_left _ (hAvailable hAvailableAgent)
  · exact hIds

namespace Demo

def bindingVerified (e route identity : Nat) : Prop :=
  e = route ∧ route = identity

def consented (e identity : Nat) : Prop :=
  e = identity

def represents (e identity agent : Nat) : Prop :=
  e = identity ∧ identity = agent

def exampleEntry :
    BorrowedRosterEntry Nat Nat Nat Nat Nat
      bindingVerified consented represents 1 :=
  { participant :=
      { binding :=
          { identity := 1
            evidence := 1
            verification := by simp [bindingVerified] }
        consent :=
          { evidence := 1
            verification := by simp [consented] } }
    agent := 1
    agentEvidence := 1
    agentRepresentation := by simp [represents] }

#eval decide (1 ∈ admitBorrowedRoster (∅ : Finset Agent) [exampleEntry])
#eval decide (0 ∈ admitBorrowedRoster (∅ : Finset Agent) [exampleEntry])

end Demo

#print axioms borrowed_roster_member_has_witness
#print axioms newly_admitted_member_has_witness
#print axioms newly_admitted_group_member_has_witness
#print axioms original_roster_members_are_retained
#print axioms borrowed_admission_preserves_validity

end HsHVerification.OrsonConsentRosterBridge
