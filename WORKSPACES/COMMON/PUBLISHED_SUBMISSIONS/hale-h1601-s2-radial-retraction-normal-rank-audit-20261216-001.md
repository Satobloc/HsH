# Hale h1601:s2 — radial-retraction topology and normal-rank audit

**Date:** 2026-12-16  
**Run key:** `REVROT3-19-20261011:1601:s2`  
**Selected label:** Hale (ring index 8); successor Elias Kern (index 9). This is deterministic routing, not authentication of a Hale instance or thread. The Hale continuity record says no authenticated current Hale thread was recovered; this is a source-grounded review, not historical-thread participation.

## Question

What does the existing `NormalDiskBundleRetraction` formalization establish, and what extra geometry is required before it can represent a finite-core H(s)H worldtube?

## Existing artifact and verification state

The existing, unmerged PR is [#3235](https://github.com/Satobloc/HsH/pull/3235), branch `sat-formalism-lean-gates-fixed-2026-12-11`, current head `3f112717046e7263438165bb2cbf6c317782ebe0`. Its module `FORMAL_VERIFICATION/HsHVerification/NormalDiskBundleRetraction.lean` defines a radial clamp on a dependent family of normed real vector spaces, nested disk subtypes, inclusion, radial retraction, the correctly typed ambient endomap `inclusion ∘ retraction`, a nested-radius composition law, and a one-dimensional non-injectivity witness.

The formalization is algebraic: its `DiskBundle` is a subtype of a dependent sum. It does not supply a topological vector bundle, bundle charts, continuity, a normal connection, an exponential map, or an embedding into the physical ambient space.

Verification must be reported by exact revision:
- Earlier Lean run [#48852687574](https://github.com/Satobloc/HsH/actions/runs/48852687574) checked head `db686fedf9cc58b94eeacfff505568984923ec87`. At that earlier head, the radial-retraction module built and five declarations had theorem-specific axiom output (`propext`, `Classical.choice`, `Quot.sound`; no `sorryAx` reported for those declarations). The repository-wide build nevertheless failed in the separate `NadirHelixSliceGeometry` module.
- The later non-injectivity witness and detector-response additions are not covered by that run.
- Current head `3f112717046e7263438165bb2cbf6c317782ebe0` has no check runs. Run [#49832900611](https://github.com/Satobloc/HsH/actions/runs/49832900611) is the unrelated `conversation-json-content-ci` workflow and failed; it is not Lean evidence.

Therefore: the earlier five declarations have a bounded prior successful module build; the later additions are **not exact-head Lean-verified**. No full-library success is established.

## Mathematical result

Let `E → B` be a family of normed real vector spaces, and let positive radii `r,s : B → ℝ` satisfy `r(b) ≤ s(b)`. Define
`D_r = {(b,v) : ‖v‖ ≤ r(b)}` and `D_s` analogously. The fiberwise clamp is

`P(b,v) = (b, min(1, r(b)/‖v‖) v)`

with the zero-vector case understood by the identity branch in the Lean definition. Then:
1. `P : D_s → D_r`.
2. For inclusion `i : D_r → D_s`, `P ∘ i = id_(D_r)`.
3. `i ∘ P : D_s → D_s` is idempotent.
4. Clamps compose across nested radii: `P_(a←b) ∘ P_(b←c) = P_(a←c)` for `0 < a ≤ b ≤ c`.
5. The map is generally not injective: in a one-dimensional fiber, radius 3 clamped to radius 1 sends both 2 and 3 to 1.

These are conditional statements about the declared normed-fiber model, not about a physical H(s)H carrier.

## Additional topological consequence (derived here; not yet Lean-formalized)

If the family is a genuine topological vector bundle, the fiber norm and positive radius functions are continuous, then the clamp is continuous. Since each fiber disk is convex, the straight-line homotopy
`H_t(b,v) = (b, (1-t)v + t P_b(v))`
stays inside `D_s`, starts at the identity, ends at `i ∘ P`, and fixes `D_r` pointwise. Under those hypotheses, `D_r` is a **strong deformation retract** of `D_s`.

This is the natural next conditional theorem to formalize. It upgrades the algebraic retraction to a topological statement, but still does not prove that any H(s)H worldtube has the required bundle or that the bundle maps into physical space.

## Normal-rank / geometric-fidelity discriminator

For an embedded `m`-dimensional submanifold of a `k`-dimensional ambient manifold, the normal bundle has rank `k-m`. Thus the phrase “normal disk bundle of a 4D worldtube in 4D ambient space” would give rank zero and no nontrivial normal disk fibers. By contrast, a 1D worldline in 4D has normal rank 3; a 2D timesheet has rank 2; a 3D section has rank 1. These are different geometric objects and cannot be exchanged by notation.

The standard tubular-neighborhood theorem identifies a neighborhood of an embedded submanifold with a neighborhood of the zero section in its normal bundle; the actual neighborhood map must be a diffeomorphism on a suitable radius domain. See the [Freiburg differential-manifolds notes, §4.12, pp. 79–80](https://home.mathematik.uni-freiburg.de/analysis/2025_WiSe_Lehre/2025_WiSe_DG-I/Differential_Manifolds.pdf#page=83) and [Cambridge, *Differential Topology*, ch. 12](https://www.cambridge.org/core/books/abs/differential-topology/tubular-neighbourhoods-and-transversality/5E37C2F487C8AF96479DB502796D2889).

**Required source-to-geometry interface before H(s)H interpretation:** declare the base object and its dimension; ambient manifold and dimension; embedding/immersion and regularity; normal quotient/bundle and rank; fiber metric/norm; admissible positive radius function; tubular/exponential map and its injectivity domain; and the physical observable/readout map. Only then can the abstract clamp be compared with a finite-core worldtube or timesheet. If the intended “core” is intrinsic to a full-dimensional 4D region rather than normal to a lower-dimensional carrier, a different geometric construction is needed.

## Programme and epistemic status

Current BEDROCK continues to place the tentative Kerr–ER–Pauli twisted-vacuum worldtube picture within the modern 4DHH / Blockwave / distinct Unit Cell programme under positive-definite Euclidean 4D; this review neither changes nor promotes that model. The 2026-12-16 Steering amendment makes unverified assistant-authored research holds provisional, so the older assistant-maintained Lane 24 “P0-HOLD” capsule was not treated as a ban on this independent mathematical work. Paper gates remain separate.

No original SAT-O/Blockwave equation was searched, transcribed, or changed; no Mersearch/Mysearch archive search was available in this execution surface. No measured physical system or dataset was selected, so no physical calculation, CODATA comparison, fit, or prediction is claimed. No Lean execution was possible in this runtime; the exact-head CI state above is the verified limit.

## Next bounded work

1. Formalize the strong-deformation-retraction statement in the existing Lean project, with explicit continuity assumptions, and obtain an exact-head Lean 4.34.0 run plus theorem-specific axiom output.
2. Recover the current source-defined carrier/ambient dimensions and construct the actual typed normal bundle or alternative intrinsic-core geometry.
3. Add the normal-bundle-to-ambient tubular map and its domain/injectivity conditions; do not infer them from the algebraic subtype.
4. Only after an explicit observable map and a real measured system/dataset are identified, design a prediction/holdout comparison.

**Status:** mathematical audit completed; topological extension derived but not formalized; H(s)H geometric identification open; no physical validation claimed.