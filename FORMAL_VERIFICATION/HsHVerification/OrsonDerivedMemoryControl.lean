import Mathlib

/-!
# Source-record control versus derived-memory control

Source: Wang et al., "Beyond Source Records: Benchmarking Memory Control in
LLM Agents" (arXiv:2612.06827v1, 2026-12-04), especially Sections 2–4.

This finite abstraction isolates one implementation distinction from the
paper: filtering a source record does not filter a retained summary, plan, or
prior task artifact. A span-level filter can remove the controlled item while
retaining an unrelated item in the same derived object.

This is an assistant reconstruction of a small conditional statement. It is
not a model of the full benchmark, not a result about any LLM's behavior, and
not an empirical or causal claim.
-/

namespace HsHVerification.OrsonDerivedMemoryControl

inductive MemoryFact
  | controlled
  | unaffected
  deriving DecidableEq, Repr

/-- Remove the controlled fact from one list, preserving unrelated facts. -/
def keepUnaffected (xs : List MemoryFact) : List MemoryFact :=
  xs.filter (fun x => x != MemoryFact.controlled)

/-- Record-only control: source is filtered, derived artifacts remain intact. -/
def recordOnlyContext (source derived : List MemoryFact) : List MemoryFact :=
  keepUnaffected source ++ derived

/-- Derived-memory control: both source and derived artifacts are span-filtered. -/
def spanControlledContext (source derived : List MemoryFact) : List MemoryFact :=
  keepUnaffected source ++ keepUnaffected derived

/-- A retained derived artifact can reintroduce a controlled fact into context
    even after source-record filtering. -/
theorem record_only_control_leaves_derived_exposure
    (source derived : List MemoryFact)
    (h : MemoryFact.controlled ∈ derived) :
    MemoryFact.controlled ∈ recordOnlyContext source derived := by
  exact List.mem_append.mpr (Or.inr h)

/-- Span-level filtering removes the controlled fact from a derived object. -/
theorem span_filter_excludes_controlled
    (xs : List MemoryFact) :
    MemoryFact.controlled ∉ keepUnaffected xs := by
  simp [keepUnaffected]

/-- Span-level filtering preserves an unaffected fact in the same object. -/
theorem span_filter_preserves_unaffected
    (xs : List MemoryFact)
    (h : MemoryFact.unaffected ∈ xs) :
    MemoryFact.unaffected ∈ keepUnaffected xs := by
  exact List.mem_filter.mpr ⟨h, by decide⟩

/-- The combined span-controlled context contains no controlled fact. -/
theorem span_controlled_context_excludes_controlled
    (source derived : List MemoryFact) :
    MemoryFact.controlled ∉ spanControlledContext source derived := by
  simp [spanControlledContext, keepUnaffected]

/-- The combined span-controlled context retains an unaffected derived fact. -/
theorem span_controlled_context_preserves_unaffected
    (source derived : List MemoryFact)
    (h : MemoryFact.unaffected ∈ derived) :
    MemoryFact.unaffected ∈ spanControlledContext source derived := by
  exact List.mem_append.mpr
    (Or.inr (span_filter_preserves_unaffected derived h))

end HsHVerification.OrsonDerivedMemoryControl
