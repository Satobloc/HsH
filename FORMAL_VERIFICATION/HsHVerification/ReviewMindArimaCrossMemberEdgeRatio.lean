import Mathlib

/-!
# Review-MIND: Arima cross-member edge ratio

Source definition: Yoshiko Arima, "Semantic Network Sharing in Human Versus LLM
Discussion Groups" (author-uploaded preprint v2, DOI
10.31234/osf.io/mvx67_v2; later journal record DOI
10.1016/j.chbah.2026.100414).

The paper defines a finite undirected word co-occurrence graph. Its vertices
are stimulus words appearing in utterances; an edge is an unordered pair of
distinct words co-occurring in at least one utterance. Each word is attributed
to the member who first used it. The cross-member edge ratio is the proportion
of edges whose endpoint attributions differ.

This module formalizes only the finite arithmetic of that operational index.
The owner function is supplied as an input: transcript parsing, stimulus-word
matching, earliest-use attribution, and the correctness of those source
operations are NOT formalized here. CanonicalEdge represents each unordered
edge once by choosing its unique orientation under a linear order. The ratio
is only defined when the edge set is nonempty, matching the source formula's
denominator.

Theorems prove only that the index lies in [0,1] and has the expected zero/one
extremes. They do not establish that the index measures understanding, uptake,
causal influence, or successful information integration. The paper defines
item-level uptake separately; assortativity and the first-half/second-half
sharedness shift are also separate quantities and are not formalized here.

The #eval example is a synthetic arithmetic smoke test only, not observed
participant data, an LLM output, or a physical fixture.
-/

namespace HsHVerification.ReviewMindArimaCrossMemberEdgeRatio

/-- One canonical representative of an unordered edge in a finite simple
graph. The ordering proof rules out loops and avoids counting both orientations. -/
structure CanonicalEdge (V : Type*) [LinearOrder V] where
  left : V
  right : V
  left_lt_right : left < right
deriving DecidableEq

/-- Edges whose endpoint words were first introduced by different members. -/
def crossMemberEdges {V : Type*} [LinearOrder V] {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A) :
    Finset (CanonicalEdge V) :=
  E.filter fun e => owner e.left ≠ owner e.right

theorem crossMemberEdges_subset {V : Type*} [LinearOrder V]
    {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A) :
    crossMemberEdges E owner ⊆ E := by
  exact Finset.filter_subset _ _

/-- The cross-member edge ratio. A proof of nonemptiness is required so that
an empty edge set is not silently assigned a numerical value. -/
def crossMemberEdgeRatio {V : Type*} [LinearOrder V]
    {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A)
    (_hE : E.Nonempty) : ℚ :=
  ((crossMemberEdges E owner).card : ℚ) / (E.card : ℚ)

theorem crossMemberEdgeRatio_nonneg {V : Type*} [LinearOrder V]
    {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A)
    (hE : E.Nonempty) :
    0 ≤ crossMemberEdgeRatio E owner hE := by
  unfold crossMemberEdgeRatio
  apply div_nonneg
  · exact_mod_cast (Nat.zero_le (crossMemberEdges E owner).card)
  · exact_mod_cast (Nat.zero_le E.card)

theorem crossMemberEdgeRatio_le_one {V : Type*} [LinearOrder V]
    {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A)
    (hE : E.Nonempty) :
    crossMemberEdgeRatio E owner hE ≤ 1 := by
  have hcard :
      (crossMemberEdges E owner).card ≤ E.card :=
    Finset.card_le_card (crossMemberEdges_subset E owner)
  have hnum :
      ((crossMemberEdges E owner).card : ℚ) ≤ (E.card : ℚ) := by
    exact_mod_cast hcard
  have hden : (0 : ℚ) < (E.card : ℚ) := by
    exact_mod_cast hE.card_pos
  unfold crossMemberEdgeRatio
  rw [div_le_iff₀ hden]
  simpa using hnum

theorem crossMemberEdgeRatio_eq_zero_of_all_same {V : Type*}
    [LinearOrder V] {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A)
    (hE : E.Nonempty)
    (hSame : ∀ e ∈ E, owner e.left = owner e.right) :
    crossMemberEdgeRatio E owner hE = 0 := by
  have hfilter : crossMemberEdges E owner = ∅ := by
    ext e
    simp only [crossMemberEdges, Finset.mem_filter]
    constructor
    · rintro ⟨heE, hcross⟩
      exact False.elim (hcross (hSame e heE))
    · intro hfalse
      exact False.elim (by simpa using hfalse)
  simp [crossMemberEdgeRatio, hfilter]

theorem crossMemberEdgeRatio_eq_one_of_all_cross {V : Type*}
    [LinearOrder V] {A : Type*} [DecidableEq A]
    (E : Finset (CanonicalEdge V)) (owner : V → A)
    (hE : E.Nonempty)
    (hCross : ∀ e ∈ E, owner e.left ≠ owner e.right) :
    crossMemberEdgeRatio E owner hE = 1 := by
  have hfilter : crossMemberEdges E owner = E := by
    ext e
    simp only [crossMemberEdges, Finset.mem_filter]
    constructor
    · rintro ⟨heE, _⟩
      exact heE
    · intro heE
      exact ⟨heE, hCross e heE⟩
  have hden : (E.card : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.ne_of_gt hE.card_pos)
  unfold crossMemberEdgeRatio
  rw [hfilter]
  exact div_self hden

/-- Synthetic arithmetic smoke test: one cross-member edge among three. -/
def exampleEdges : Finset (CanonicalEdge (Fin 4)) :=
  { ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨2, 3, by decide⟩ }

def exampleOwner : Fin 4 → Bool := fun i => decide (i.val < 2)

#eval crossMemberEdgeRatio exampleEdges exampleOwner (by decide)

#print axioms crossMemberEdgeRatio_nonneg
#print axioms crossMemberEdgeRatio_le_one
#print axioms crossMemberEdgeRatio_eq_zero_of_all_same
#print axioms crossMemberEdgeRatio_eq_one_of_all_cross

end HsHVerification.ReviewMindArimaCrossMemberEdgeRatio
