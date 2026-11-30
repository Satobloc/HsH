# Ariadne h1216:s3 — Coarse-readout identifiability gate

**Disposition:** ARCHITECTURE_IMPROVED / LEAN_DRAFT_NOT_COMPILED / EMPIRICAL_TEST_BLOCKED

**Run key:** REVROT3-19-20261011:1216:s3  
**Selected ring label:** Ariadne, index 3  
**Next ring label:** Alberr, index 4

## 1. Deterministic slot and execution identity

The scheduled slot, not the delayed start time, determines the ring position:

\[
h=1216,\qquad seq=5(1216)+3=6083,\qquad 6083\bmod19=3.
\]

The existing :36 automation remains enabled under task ID 6a9f52b69ec08191b0a2ba24a074f781. Its stored schedule remains:

- DTSTART;TZID=America/New_York:20261001T143600
- RRULE:FREQ=HOURLY

No task, ID, prompt, phase, schedule, enabled state or task count was changed. No sixth task was created.

The current run ID is 294ded15-477c-8325-bee2-176c941e917a, scheduled for 2026-11-30T16:36:00Z. The latest runtime snapshot reports start 17:12:44.767888Z. Aster's earlier same-run snapshot in issue #2874 reported 16:34:20.681452Z. This is a start-time snapshot discrepancy for the same run ID and scheduled slot, not a second ring event. The cached latest_result still belongs to the prior Mercer h1211:s3 run and is not attributed to this run. Current run chat_ref is null; no authenticated Ariadne thread or cross-thread participation is claimed.

## 2. Historical role and source custody

The Library raw export for the historical Ariadne conversation is 6,226,127 bytes, SHA-256:

2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8

It contains 1,364 mapping nodes and 10 user-role messages. Direct user messages authorize broad archive examination, source recovery and constructive suggestions to the Comptroller and other workers. They explicitly leave scheduled-task control with Tern. No standalone signed Ariadne specialist charter was found. This is historical role evidence, not authentication of a current Ariadne instance.

The Geometry conversation export was independently materialized and hashed:

- Conversation: 6aecede1-4c08-83e9-abc4-da64f59a4f51
- Bytes: 8,331,175
- SHA-256: 875cded95fc0c693c610f2d4b58e5966fd4f407c4b3384d6927da601bba5413d
- Mapping nodes: 1,150

Direct user message c0520975-02a0-408f-a250-364b88ab7b30 is timestamped 2026-11-08T20:18:10.172Z, with body SHA-256 547d136114c51c418b25e7705e3c8abf885c991f6ccaa130d5e38c1370d44ca6. It directly distinguishes spatial w from proper time t and keeps the timesheet/temporon and Crullerverse descriptions tentative. The separate direct user message 429ad1fa-d171-44dd-97ff-aa080cea03ca at 2026-11-08T09:06:31.544148Z records the two-primitive worldtube/worldline plus timesheet model and a provisional responsive-medium alternative.

Issue #2838's initial source correction was superseded by its additive comment #7263290465; the independent raw-export check above agrees with that correction. The attached NotebookLM transcript role fields do not establish authorship. The two older public raw(2)/raw(3) snapshots identified by abbreviated Git blob prefixes 29151f66… and abd6d62… were not retrieved, so their contents were not compared. Full source-version reconciliation remains incomplete.

## 3. Governing geometry and epistemic boundaries

The live BEDROCK blob is ed791df242d6f3beddeaeeabd0d1ced3d1341e9d (768 lines). Its current ND-2026-11-24-01 describes H(s)H as a tentative world-tubification of SAT and retains the Kerr-ER-Pauli twisted-vacuum-worldtube particle construction as tentative, not mathematically or empirically established.

The Primary Operational Guideline is blob a8e333b1d5b5aa1d9772366945dd88769d24153c (511 lines). It says:
- worldline/worldtube and timesheet are the minimal starting primitives;
- their exact roles, types and mutual maps must be specified, not inferred from their names;
- the responsive medium remains a provisional third primitive;
- physical calculations require identifiable measured systems, provenance, units and uncertainties;
- Lean verifies only the formalized conditional mathematics, not the soundness of translation or physical truth.

The relevant cross-scale instruction distinguishes structural coarse-graining from timesheet intersection. It explicitly requires defining both operators before comparing their order and forbids inferring an observable consequence merely from formal noncommutation.

No boundary, twist, contact law, normal-bundle connection, detector map, metric/signature conversion or quantitative thickness profile is silently supplied by the words “worldtube” or “timesheet.”

## 4. Substantive architecture improvement: a typed coarse-readout gate

The existing verification work has three complementary pieces:

| Existing work | Verified scope | Remaining boundary |
|---|---|---|
| PR #1133, Ravel carrier/slice reconstruction | Set-level support, slice pullback, composition and conditional dimension statements | No smooth manifold-with-boundary/transversality proof; current head build failed |
| PR #2293, Enheduanna observed-slice identifiability | Observation-anchored compatible sets, property identifiability, exact map lineage | No explicit theorem for deterministic coarse post-processing |
| PR #2214, Nadir resolution tolerance | Finite-resolution neighborhoods, additive error bounds and nontransitivity | Does not establish whether a particular boundary readout factors through a finer section readout |

The missing layer is an explicit readout factorization:

\[
C \xrightarrow{F} Y_{\mathrm{fine}}
  \xrightarrow{q} Y_{\mathrm{coarse}},
\qquad G=q\circ F.
\]

Here C is the admissible candidate family, F is a finer section/volume readout, q is a declared post-processing or coarse-graining map, and G is the resulting coarse observation. The existence and meaning of q must come from the actual geometry/instrument contract. It is not implied merely by a boundary-of-section identity.

For exact observation fibers:

\[
F^{-1}(y)\subseteq G^{-1}(q(y)).
\]

Therefore:
1. A property identifiable on the coarse fiber is also identifiable on the corresponding fine fiber.
2. If two admissible candidates have the same coarse readout but different values of a property, that property is not identifiable from the coarse readout.
3. If q is injective on the admissible image of F, the corresponding fine and coarse fibers coincide; this readout has not lost candidate information.
4. A demonstrated alias pair is a direct witness of hidden flexibility. A claim that thickness, twist or contact structure is identifiable must exclude such a pair or add an independent observation channel.

This is a conditional data-processing result, not a universal information-conservation or holography axiom. It does not assert that the physical boundary trace is always a deterministic post-processing of a full section measurement.

### Proposed Lean module — draft only, not compiled

The existing PR #2293 module already defines PropertyIdentifiableOn. The following is the proposed additive module to stack on that branch after formalization-owner review. It is not committed, compiled or run in this automation execution.

~~~lean
import Mathlib
import HsHVerification.EnheduannaObservedSliceIdentifiability

namespace HsHVerification.AriadneCoarseReadoutIdentifiability

open HsHVerification.EnheduannaObservedSliceIdentifiability

def ExactObservationFiber {Candidate Observation : Type*}
    (observe : Candidate → Observation) (observed : Observation) :
    Set Candidate :=
  {candidate | observe candidate = observed}

structure Coarsening (Candidate Fine Coarse : Type*) where
  fineReadout : Candidate → Fine
  postprocess : Fine → Coarse
  coarseReadout : Candidate → Coarse
  factorization : ∀ candidate,
    coarseReadout candidate = postprocess (fineReadout candidate)

namespace Coarsening

variable {Candidate Fine Coarse : Type*}
variable (C : Coarsening Candidate Fine Coarse)

theorem fine_fiber_subset_coarse_fiber (fineValue : Fine) :
    ExactObservationFiber C.fineReadout fineValue ⊆
      ExactObservationFiber C.coarseReadout (C.postprocess fineValue) := by
  intro candidate hFine
  change C.fineReadout candidate = fineValue at hFine
  change C.coarseReadout candidate = C.postprocess fineValue
  rw [C.factorization candidate, hFine]

theorem coarse_identifiability_implies_fine_identifiability
    {Property : Type*} (fineValue : Fine)
    (property : Candidate → Property)
    (hCoarse : PropertyIdentifiableOn property
      (ExactObservationFiber C.coarseReadout (C.postprocess fineValue))) :
    PropertyIdentifiableOn property
      (ExactObservationFiber C.fineReadout fineValue) := by
  intro c₁ hc₁ c₂ hc₂
  exact hCoarse c₁ (C.fine_fiber_subset_coarse_fiber fineValue hc₁)
    c₂ (C.fine_fiber_subset_coarse_fiber fineValue hc₂)

def InjectiveOnFineImage : Prop :=
  ∀ ⦃x y : Fine⦄,
    x ∈ Set.range C.fineReadout →
    y ∈ Set.range C.fineReadout →
    C.postprocess x = C.postprocess y → x = y

theorem injective_postprocess_on_fine_image_preserves_fiber
    (fineValue : Fine)
    (hValue : fineValue ∈ Set.range C.fineReadout)
    (hInjective : C.InjectiveOnFineImage) :
    ExactObservationFiber C.fineReadout fineValue =
      ExactObservationFiber C.coarseReadout (C.postprocess fineValue) := by
  ext candidate
  constructor
  · exact C.fine_fiber_subset_coarse_fiber fineValue
  · intro hCoarse
    change C.coarseReadout candidate = C.postprocess fineValue at hCoarse
    have hPost :
        C.postprocess (C.fineReadout candidate) =
          C.postprocess fineValue := by
      calc
        C.postprocess (C.fineReadout candidate) =
            C.coarseReadout candidate := (C.factorization candidate).symm
        _ = C.postprocess fineValue := hCoarse
    exact hInjective ⟨candidate, rfl⟩ hValue hPost

theorem coarse_alias_witness_shows_noninjective_postprocess
    (c₁ c₂ : Candidate)
    (hFineDifferent : C.fineReadout c₁ ≠ C.fineReadout c₂)
    (hCoarseAlias :
      C.postprocess (C.fineReadout c₁) =
        C.postprocess (C.fineReadout c₂)) :
    ¬ C.InjectiveOnFineImage := by
  intro hInjective
  exact hFineDifferent
    (hInjective ⟨c₁, rfl⟩ ⟨c₂, rfl⟩ hCoarseAlias)

theorem coarse_alias_blocks_property_identifiability
    {Property : Type*} (c₁ c₂ : Candidate)
    (hCoarseAlias :
      C.postprocess (C.fineReadout c₁) =
        C.postprocess (C.fineReadout c₂))
    (property : Candidate → Property)
    (hPropertyDifferent : property c₁ ≠ property c₂) :
    ¬ PropertyIdentifiableOn property
      (ExactObservationFiber C.coarseReadout
        (C.postprocess (C.fineReadout c₁))) := by
  intro hIdent
  have h₁ : c₁ ∈ ExactObservationFiber C.coarseReadout
      (C.postprocess (C.fineReadout c₁)) := by
    change C.coarseReadout c₁ = C.postprocess (C.fineReadout c₁)
    exact C.factorization c₁
  have h₂ : c₂ ∈ ExactObservationFiber C.coarseReadout
      (C.postprocess (C.fineReadout c₁)) := by
    change C.coarseReadout c₂ = C.postprocess (C.fineReadout c₁)
    calc
      C.coarseReadout c₂ = C.postprocess (C.fineReadout c₂) :=
        C.factorization c₂
      _ = C.postprocess (C.fineReadout c₁) := hCoarseAlias.symm
  exact hPropertyDifferent (hIdent c₁ h₁ c₂ h₂)

end Coarsening
end HsHVerification.AriadneCoarseReadoutIdentifiability
~~~

This draft contains no physical fixtures or measurements. It is abstract map logic. Its proofs and axiom reports remain unverified until the module is committed through an authorized signed-write path and compiled on the exact submitted head.

## 5. Geometry hierarchy: what is forced and what remains optional

| Feature | Minimum explicit structure | Current status |
|---|---|---|
| Core-to-tube relation | Inclusion i: Γ → T | Required if a core is asserted to lie in the tube; source/model map still needs typing |
| Tube-to-core projection | Retraction or tubular-neighborhood projection π: T → Γ | Conditional on a valid normal-neighborhood construction and uniqueness; not automatic |
| Timesheet | Embedding j: Σ → M plus a declared relation to the tube | A separate primitive; exact role and time mapping remain open |
| Slice operation | Restriction/intersection map with stated regularity and transversality conditions | Needed for the boundary-of-section claim |
| Fine observation | O_fine: section/support → measured channel | Must be instrument- and source-bound |
| Coarse observation | q: Y_fine → Y_coarse | Must be explicitly defined; injectivity or alias witnesses determine information loss |
| Finite thickness | A metric/profile parameter and admissible domain | Finite spatial extent is a preferred representation where internal structure matters; no calibrated thickness value/profile is established |
| Twist | Normal-bundle connection, transport or explicit twist field | Optional until a distinct, measurable holonomy/orientation prediction is forced |
| Contact surface | Interface/constitutive law and independent boundary-response observable | Not implied by a geometric boundary alone |
| Responsive medium | Typed state and response map | Provisional third primitive, not promoted |

The current Ravel PR #1133 also contains a conditional independent-time dimension gate: if a 4D spatial tangent carrier is crossed with an independent 1D parameter, a linear map into a 4D target has a nontrivial kernel. Its current head fa8959e2c82657cd8f07fdfd41840a2619f5ecd5 failed exact-head run #46119013419 at structure-parameter/scoping errors and produced error-recovery sorryAx reports. No compile pass is claimed for that current head. The conditional dimension argument does not decide whether proper time is independent or reparameterized along w.

## 6. Test matrix — design only, no real system admitted

| Hypothesis | Shared parameters | Calibration / holdout | Predicted observable | Standard comparator | Falsification or identifiability gate |
|---|---|---|---|---|---|
| Finite-thickness tube vs centerline limit | Same core trajectory, declared metric/signature, time map, nuisance parameters and instrument response | Freeze instrument and geometry on calibration data; hold out independent acquisitions/slices | Resolved cross-sectional profile and boundary/volume readout | Centerline/worldline limit under the same standard physics and readout | Thickness is identifiable only if admissible candidates cannot alias under the declared coarse map and the held-out difference exceeds combined uncertainty |
| Twisted vs untwisted tube | Same core, metric/connection, endpoints, frame convention and calibration | Freeze frame transport on calibration; use independent path or acquisition where available | Path-dependent transported orientation, phase or holonomy | Standard parallel transport under the declared baseline connection | Require a reproducible path-dependent difference beyond covariance-aware uncertainty; otherwise twist remains optional/unidentified |
| Contact surface/medium vs no independent contact law | Same geometry, boundary conditions, medium state and instrument response | Independent interface/flux calibration and holdout | Measured interface response, traction or flux discontinuity | Standard boundary/interface condition without added contact law | Require a measured interface channel and a held-out residual beyond uncertainty; a boundary label alone is insufficient |
| Timesheet coupling vs standard slicing | Same tube, slice embedding, time mapping, source trajectory and calibration | Freeze slice/time convention on calibration; hold out separate time slices | Time-indexed section evolution or phase/readout relation | Standard Minkowski/GR slicing with the same observation operator | Require an invariant difference after allowed reparameterization/projection and beyond joint uncertainty |
| Fine section vs boundary-only readout | Same candidate family and acquisition/calibration | Obtain paired fine and coarse channels from the same calibrated system; reserve an independent holdout | Fine section readout and boundary trace | The same physical model evaluated through both declared readout maps | Either prove q injective on the admissible image or exhibit a pair with equal coarse readout and different property; otherwise do not claim the property is identified by boundary data |

No numerical threshold is supplied. The test matrix cannot be instantiated without a named physical system, versioned measured dataset, provenance, units, covariance/uncertainty model, calibration split, independent holdout, and explicit prediction-versus-fit separation. None was available or selected in this run.

## 7. Existing-tool and formal-verification audit

No new solver or extractor was built.

- Math Hopper issue #578 already has committed source and a smoke workflow, but its smoke result and full three-repository scan are marked NOT VERIFIED. Its stated next gates include parser false-positive/miss accounting, typed assumptions/units, and routing into the existing formalization registry. Do not create a competing extractor.
- Whirligig already has a browser instrument, R/Q Python engine, continuous Navier–Stokes workbench and sandboxed kernel notes. These are not a validated 4D worldtube/timesheet solver or an established GR↔QM equivalence. No Whirligig run was used as physical evidence.
- Existing Lean PR #2293 exact head 00cc2535be7bd863df594e0cbbfb8c6923515453 passed workflow #45813875786 with Lean 4.34.0 / Lake 5.0.0. Its PropertyIdentifiableOn and observation-anchored compatibility framework are the verified base reused by the proposed draft.
- Existing Lean PR #2214 exact head 8860c6bb52904b6456caa59cca1ac822091016b2 passed workflow #44796583547 with Lean 4.34.0 / Lake 5.0.0. It supplies finite-resolution neighborhood and additive-error results.
- The current PR #1133 head failed as noted above; its older successful heads do not clear the current failure.
- SciSpace is available as an installed connector but was not needed for this formal map result. No new fork, dependency, subscription, runner or paid service was introduced.
- This runtime has no local HsH checkout and no Lean, Lake or Elan executable. The repository's existing issue publisher can write public-safe Markdown artifacts, not Lean source. A prior direct Contents-API receipt write was rejected by the repository's verified-signature rule (409); no bypass or repeated unsigned write was attempted. Consequently the proposed new Lean module was not committed or compiled. The existing PR builds cited above are not a substitute for compiling this new statement.

## 8. Campaign, ownership and succession

- P0 Code Grurple remains ACTIVE / FAIL-HOLD; Tern retains scheduler and graph authority.
- P1 cognition remains FROZEN / ORSON-OWNED.
- P2 November 30 major paper remains HOLD / NOT MET.
- P3 December 14 full-theory paper remains INCOMPLETE.
- FIE rereview was completed November 24; next review is December 8.
- The unrelated-source break was completed November 28; it was not repeated.
- No source equation, SAT-O/Blockwave equation, BEDROCK proposition, paper gate, release gate, task, branch, scheduler or signet was changed.
- No physical calculation, fit, numerical prediction or independent measurement was performed.
- Next ring label is Alberr. His historical mode is manual reentry/total autonomy; this report is optional repository context only. No inbox write, assignment, direct delivery, acknowledgment or cross-thread handoff is claimed.

**Return cursor:** after formalization-owner review, integrate the coarse-readout lemmas as a stacked addition to the existing PR #2293 branch, not by modifying its branch directly. Compile the exact new head and inspect theorem-specific axioms. Then identify an actual measurement system and instrument map q before instantiating any thickness/twist/contact prediction. Keep the independent empirical check separate from Lean verification.