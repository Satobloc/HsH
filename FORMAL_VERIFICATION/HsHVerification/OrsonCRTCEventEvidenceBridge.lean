import HsHVerification.OrsonCRTCGroupProjection
import HsHVerification.OrsonEvidenceFlowScope
import Mathlib

/-!
# CRTC interaction-payload → evidence-item bridge (assistant reconstruction)

This module addresses the specific composition gap identified in the
Review-MIND QC for PR #2375: InteractionEvent.payload is an opaque token,
while EvidenceItem.itemId identifies a registered evidence item.

The bridge is an explicit, partial, scope-keyed adapter. It does NOT assert
that the numeric payload equals the item ID. Distinct wrapper types preserve
that distinction. A resolved item must be registered in the same scope and
must carry a separately supplied source-audit witness.

The module deliberately does not construct a DisclosureEvent: the current
InteractionEvent schema does not determine FlowStage, contributor, or
recipient. Nor does this module assign clock semantics to timestamp, build
a dependence graph, infer causation, or validate a real archive adapter.

No adapter instance or event fixture is supplied here. Theorems are
conditional interface properties only; they do not establish that any real
event resolves, that a source audit has occurred, or that the CRTC proposal
is a validated instrument or P1 protocol amendment.
-/

namespace HsHVerification.OrsonCRTCEventEvidenceBridge

open HsHVerification.OrsonCRTCGroupProjection
open HsHVerification.OrsonEvidenceFlowScope

/-- Typed view of the opaque numeric interaction payload. -/
structure PayloadToken where
  value : Nat
  deriving DecidableEq, Repr

/-- Typed identity of an evidence item. It is not a payload token. -/
structure EvidenceItemKey where
  value : Nat
  deriving DecidableEq, Repr

def payloadToken (event : InteractionEvent) : PayloadToken :=
  ⟨event.payload⟩

def evidenceItemKey (item : ScopedEvidenceItem) : EvidenceItemKey :=
  ⟨item.item.itemId⟩

/-- The group event is attached to one exact task/run/model/version/policy/session scope. -/
structure ScopedInteractionEvent where
  scope : ScopeKey
  event : InteractionEvent
  deriving DecidableEq

/-- Item IDs need be unique within a scope, while a local ID may recur in
    another task/run/model/policy/session scope. -/
def uniqueScopedItemIds (items : Finset ScopedEvidenceItem) : Prop :=
  ∀ left ∈ items, ∀ right ∈ items,
    left.scope = right.scope →
    left.item.itemId = right.item.itemId →
    left = right

/-- External source-audit relation supplied by a separately inspected
    adapter. Lean does not derive this relation from an opaque payload. -/
abbrev PayloadSourceAudit :=
  ScopeKey → PayloadToken → ScopedEvidenceItem → Prop

/-- A partial, scope-keyed mapping from opaque interaction payloads to
    registered evidence items. The source-audit predicate remains an explicit
    premise supplied by the adapter; no instance is fabricated here. -/
structure PayloadEvidenceAdapter
    (registry : Finset ScopedEvidenceItem)
    (sourceAudit : PayloadSourceAudit) where
  resolve : ScopeKey → PayloadToken → Option ScopedEvidenceItem
  registered : ∀ scope token item,
    resolve scope token = some item →
      item ∈ registry ∧ item.scope = scope
  sourceAudited : ∀ scope token item,
    resolve scope token = some item →
      sourceAudit scope token item
  itemIdsUniqueWithinScope : uniqueScopedItemIds registry

/-- Resolve only through the explicit adapter; event ID and timestamp are
    not silently treated as evidence-item identity or temporal semantics. -/
def resolveEvent
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent) : Option ScopedEvidenceItem :=
  adapter.resolve event.scope (payloadToken event.event)

/-- The item-key projection after payload resolution. -/
def resolvedItemKey
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent) : Option EvidenceItemKey :=
  (resolveEvent adapter event).map evidenceItemKey

/-- The source-root projection composed after payload→item resolution. -/
def resolvedSourceRoots
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent) : Option (Finset Nat) :=
  (resolveEvent adapter event).map (fun item => item.item.sourceRoots)

/-- Every resolved event points to a registered item in the same scope and
    has the adapter's separately supplied source-audit witness. -/
theorem resolved_event_has_registered_item_and_source_audit
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent)
    (item : ScopedEvidenceItem)
    (hResolve : resolveEvent adapter event = some item) :
    item ∈ registry ∧
    item.scope = event.scope ∧
    sourceAudit event.scope (payloadToken event.event) item := by
  change adapter.resolve event.scope (payloadToken event.event) = some item at hResolve
  have hRegistered :=
    adapter.registered event.scope (payloadToken event.event) item hResolve
  exact ⟨hRegistered.1, hRegistered.2,
    adapter.sourceAudited event.scope (payloadToken event.event) item hResolve⟩

/-- Under scope-local item-ID uniqueness, a resolved item key selects exactly
    one registered item record in that scope. -/
theorem resolved_item_key_selects_unique_registered_item
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent)
    (item : ScopedEvidenceItem)
    (hResolve : resolveEvent adapter event = some item) :
    ∃! candidate, candidate ∈ registry ∧
      candidate.scope = event.scope ∧
      candidate.item.itemId = item.item.itemId := by
  change adapter.resolve event.scope (payloadToken event.event) = some item at hResolve
  have hRegistered :=
    adapter.registered event.scope (payloadToken event.event) item hResolve
  refine ⟨item, ⟨hRegistered.1, hRegistered.2, rfl⟩, ?_⟩
  intro candidate hCandidate
  have hSameScope : item.scope = candidate.scope :=
    hRegistered.2.trans hCandidate.2.1.symm
  have hSameId : item.item.itemId = candidate.item.itemId :=
    hCandidate.2.2.symm
  exact (adapter.itemIdsUniqueWithinScope item hRegistered.1
    candidate hCandidate.1 hSameScope hSameId).symm

/-- The item-key output is obtained only after the explicit payload adapter
    returns a registered item. -/
theorem resolved_item_key_is_the_adapter_item_key
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent)
    (item : ScopedEvidenceItem)
    (hResolve : resolveEvent adapter event = some item) :
    resolvedItemKey adapter event = some (evidenceItemKey item) := by
  simp [resolvedItemKey, hResolve]

/-- Source-root lineage is a second projection, composed through the resolved
    evidence item rather than inferred directly from the opaque payload. -/
theorem resolved_source_roots_compose_through_item
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent)
    (item : ScopedEvidenceItem)
    (hResolve : resolveEvent adapter event = some item) :
    resolvedSourceRoots adapter event = some item.item.sourceRoots := by
  simp [resolvedSourceRoots, hResolve]

/-- An unresolved payload remains unresolved; it is not interpreted as
    evidence that no corresponding item exists. -/
theorem unresolved_payload_emits_no_source_roots
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (event : ScopedInteractionEvent)
    (hUnresolved : resolveEvent adapter event = none) :
    resolvedSourceRoots adapter event = none := by
  simp [resolvedSourceRoots, hUnresolved]

/-- Equal scope and equal payload token produce the same adapter result.
    This permits multiple distinct event occurrences to refer to one item;
    no event↔item bijection is assumed. -/
theorem same_scope_and_payload_share_resolution
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (left right : ScopedInteractionEvent)
    (hScope : left.scope = right.scope)
    (hPayload : left.event.payload = right.event.payload) :
    resolveEvent adapter left = resolveEvent adapter right := by
  simp [resolveEvent, payloadToken, hScope, hPayload]

/-- Changing only the occurrence ID does not change payload resolution.
    Event identity and evidence-item identity remain separate coordinates. -/
theorem changing_event_id_does_not_change_resolution
    {registry : Finset ScopedEvidenceItem}
    {sourceAudit : PayloadSourceAudit}
    (adapter : PayloadEvidenceAdapter registry sourceAudit)
    (scope : ScopeKey)
    (event : InteractionEvent)
    (newEventId : Nat) :
    resolveEvent adapter ⟨scope, event⟩ =
      resolveEvent adapter ⟨scope, { event with eventId := newEventId }⟩ := by
  rfl

#print axioms resolved_event_has_registered_item_and_source_audit
#print axioms resolved_item_key_selects_unique_registered_item
#print axioms resolved_item_key_is_the_adapter_item_key
#print axioms resolved_source_roots_compose_through_item
#print axioms unresolved_payload_emits_no_source_roots
#print axioms same_scope_and_payload_share_resolution
#print axioms changing_event_id_does_not_change_resolution

end HsHVerification.OrsonCRTCEventEvidenceBridge
