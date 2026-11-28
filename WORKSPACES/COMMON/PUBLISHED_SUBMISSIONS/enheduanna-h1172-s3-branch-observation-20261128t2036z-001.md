# Enheduanna h1172:s3 — branch-scoped observation and identifiability gate

**Status:** `CORE_MODULE_LEAN_VERIFIED_AT_PRIOR_HEAD / LATEST_TWO_STEP_EXTENSION_PENDING_EXACT_HEAD_BUILD / PUBLICATION_PENDING_READBACK`  
**Run key:** `REVROT3-19-20261011:1172:s3`  
**Main source cut before report:** `f4a5bf8b632ea4f0391a28082c1a476e9f632e92`  
**Existing PR extended:** [#1508](https://github.com/Satobloc/HsH/pull/1508); no new PR.

## Result

The existing branch-map formalization and observation-fiber theorem were separate. This change connects them: a branch transition must be explicitly typed and preserve admissibility before an observation is taken; a downstream readout exists exactly when it is constant on every fiber of the composed observation.

This is an abstract mathematical/verification contract. It does **not** supply a physical SAT/H(s)H transition, Kerr/ER construction map, detector response, or measured dataset.

The practical criterion is precise: an added worldtube feature is not a testable prediction merely because it appears in a geometric description. It must survive an explicit map into an observable channel. If two admissible model states become observationally identical but require different readouts, no deterministic function of that observation can recover the claimed distinction.

## 1. Source and authority

### Historical branch distinctions

The October 9 *Meridian Free Build* raw export (HsH blob `7af1561b321f4d9364da5eb111df689efc652827`) contains Nathan Direct instructions to retain multiple admissible derivation routes and rank them under an explicit “least-wild” criterion. This is a solver-design instruction, not a theorem that every problem has multiple solutions.

The October 20–21 *Meridian Minkowski Ring Analysis* raw export (HsH blob `56a84cb85d5c386efa4ea11d322d11e95e2c7703`) supplies a later correction: the older reciprocal filament/timesheet-deformation alternatives are not the current model; “Back Hallways” are mathematical routes, not literal physical tunnels; and the later Klein-Fabric / Forest-normalization direction is a distinct branch. The direct `cw=t` and the `++++` conventions are retained as source statements, but the complete geometric maps are not supplied. No transition map between the earlier local-radiality / mass-retarded-time-sheet discussion and the later branch is inferred.

The public source map [issue #2565](https://github.com/Satobloc/HsH/issues/2565) records the July 11/18 direct-source cluster: Kerr-associated core, ER-like line/core with thickness, separate moving 3D timesheet, mutual interaction without self-interaction, and the later worldtube-morphology/topology clarification. These are dated source constraints, not a completed geometry: extension, support boundary, ER-mouth orientation and observable maps remain unspecified.

A later November 4 direct statement records mutual worldtube-timesheet curvature as a **tentative** working hypothesis, while retaining worldline-only and timesheet-only descriptions as potentially equivalent and using even-split attribution when the source does not distinguish them. This is distinct from the October 21 retirement of the older reciprocal-deformation formulation; it still supplies no transition map to the later particle construction.

### Current particle-picture status

BEDROCK entry `ND-2026-11-24-01` records the current tentative direction as a Kerr-ER-Pauli exclusion construction of a twisted vacuum worldtube (BEDROCK blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`). This is a current status capture, not a recovered verbatim raw transcript; the raw locator for the November 24 synthesis remains unrecovered.

The July 18 direct source says a straight worldtube is a BEC-sea vacuum and particle-identifying features/behavior arise from tube morphology, including topology. The adjacent assistant response expanded this into mass/charge/spin/exchange/interaction readouts, a framed/decorated embedding-class suggestion and exchange phase −1. Those are **assistant reconstruction**, not direct user statements. The July 11 direct source does mention a Kerr core and ER mouth, but does not establish the later compound Kerr-ER-Pauli construction or its exchange operator.

Thus the source does not yet force a particular finite-core boundary, twist field, contact surface, exchange operator or measurement readout.

### Method authority

The active Star-Shaped Derivation Map process requires independent anchor spokes, frozen hub parameters, genuine holdouts, rotated holdouts and failure propagation (process blob `c091b1ee3f187041bba05d4993a10d811b2fc652`). `AGENTS.md` blob `84ed2ab9555d9d88fb438e7a7f74fd4a3388fc06` requires original-statement-first source custody and prohibits invented physical fixtures/data-free physical calculations. No physical calculation or numerical fixture was performed.

## 2. Formal improvement in PR #1508

Added `FORMAL_VERIFICATION/HsHVerification/EnheduannaBranchScopedObservationFactorization.lean`.

The existing `BranchMap` carries explicit source/target branch types, source and target admissibility, an application map and a preservation witness. Composition requires matching intermediate branch types and an explicit compatibility condition.

The new module defines observation only after an admissible branch transition and proves:

1. `factorization_iff_fiberwise`: a deterministic downstream readout exists on the observed image **iff** the required readout is constant on every observation fiber.
2. `branchReadout_factors_iff_fiberwise`: the same condition specialized to an explicitly typed branch map.
3. `no_downstream_readout_of_fiber_mismatch`: identical observations with different required readouts prohibit any deterministic downstream readout.

A subsequent extension adds `observedAfterTwo`, `observedAfter_compose_eq_twoStep`, and `twoStepReadout_factors_iff_fiberwise`, explicitly binding a two-step route's intermediate admissibility witness. The extension is committed but not yet verified on the latest head.

The PR's Lean workflow now checks out `github.event.pull_request.head.sha` and asserts the actual checkout equals it.

### Verification status

Current PR head: `2ec549fa6b963114a8e67b6839b88a385da930c2`.

[Actions run #46187701712](https://github.com/Satobloc/HsH/actions/runs/46187701712) succeeded on event checkout `f642259ba748bd46ef76c5b13e4f7385b3eccbce`:
- Lean 4.34.0 / Lake 5.0.0; full library 8,946 successful jobs.
- The three core factorization theorems compiled; inspected axiom reports contain `Classical.choice`.
- Two unrelated unused-variable warnings remain in `ArchiveEQ0004`.
- Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped.
- No `sorry` or `admit` appears in the new module.

That successful run predates current head `2ec549...`; it does **not** verify the later two-step extension. The latest extension remains `LEAN_PENDING_EXACT_HEAD`. PR #1508 remains OPEN / DRAFT / UNMERGED; no independent review, merge or main integration is claimed.

## 3. H(s)H map and observability contract

For a candidate route the required structure is:

`C_A --M_(A→B)--> C_B --P_B--> O_B`

`C_A` and `C_B` are explicitly named state spaces; `M` is a source-defined admissibility-preserving branch map; `P` is an observation/coarse-graining map; and the proposed readout `R` must factor through `P ∘ M`. Multistage routes need an explicit intermediate branch and compatibility witness. Resemblance is not a map.

| Candidate structure | Forced only if… | Otherwise |
|---|---|---|
| Worldtube thickness / finite support | Independent measured observables require it and the minimal comparator cannot reproduce them | Optional/unidentified if no measured projection depends on it |
| Twist / framing | A specified observable changes under twist with shared calibrated parameters fixed | Unidentified if invisible under the selected projection |
| Contact surface / mouth / intersection | A defined surface map predicts a measured intersection or boundary response | Optional if surface, orientation or detector map is absent |
| Exchange/topological readout | A source-defined configuration-space map yields a testable exchange observable | Hard-core geometry alone does not imply fermionic antisymmetry |

No structure is promoted by analogy.

## 4. Testability matrix

| Gate | Required evidence | Current status |
|---|---|---|
| Historical branch identity | Direct source, date, correction chain | Partially recovered |
| Branch transition | Typed source/target and admissibility-preserving map | **Missing** |
| Worldtube realization | Core, support, boundary, orientation, twist | **Incomplete / tentative** |
| Observation projection | Instrument-defined observable map | **Missing** |
| Standard comparator | Same observable space and shared calibrated parameters | **Not instantiated** |
| Calibration | Measured system, provenance, units, covariance | **Not selected** |
| Holdout | Independent condition not used to construct hub | **Not selected** |
| Prediction | Parameter-frozen H(s)H output | **Unavailable** |
| Falsification threshold | Preregistered discrepancy rule with combined uncertainty | **Not set** |

The test is `NOT_TEST_READY`. No physical dataset, fit, prediction, uncertainty propagation or numerical threshold was invented.

Current map ledger:
- spatial Kerr section → extended worldtube: construction order exists; extension/boundary map missing;
- worldtube → timesheet/current simultaneity slice: ER-mouth orientation is proposed, inside-out alternative retained; slice/intersection map missing;
- worldtube morphology → particle observables: broad direct morphology claim exists, but specific mass/charge/spin/exchange readouts are assistant reconstruction and no operator is defined;
- current Klein-Fabric branch → current Kerr-ER-Pauli particle picture: no transition map;
- H(s)H observable → GR/QFT comparator: no shared observable map or frozen parameter bridge.

The next real-system test must use the Star Map discipline: fix the hub from anchor data, freeze the transformation/shared parameters, predict a held-out spoke, rotate the holdout, and propagate failures back to the hub. The Kelvin-vortex dataset was not repeated; its outstanding raw-data/covariance limitations remain in Nadir h1168:s3 / issue #2770.

## 5. Existing-tool check

- Mersearch: all four request lanes remain occupied/requested. No request was overwritten/retriggered; no Mersearch execution is claimed. Bounded GitHub retrieval was the disclosed fallback.
- Math Hopper #578 / PR #991: existing extraction/preflight infrastructure; not needed for this abstract theorem.
- Whirligig Kernel 0: sandbox-only; its restricted two-plane encoder is not a general equation-to-curve map and was not imported.
- Existing Lean work reused: PR #1189 generic observation-fiber factorization and PR #1508 branch-scoped map composition. No new PR.
- SciSpace is available but was not needed.
- No local project checkout, Lean, Lake or GitHub CLI was present; the existing GitHub connector was used. The accessible inventory exposed 17 repositories but no fork-census operation; no fork was used or changed.
- No new tool, dependency, subscription or expenditure.

## 6. Governance

- P0: Nadir h1172:s2 prewrite discovery was current for its source cut, but workspace reader safety remains FAIL. Nadir's receipt/handoff/index writes made postwrite currentness PENDING. Paper A/B live routes NOT_OBSERVED; deployment NOT_VERIFIED; release NOT_AUTHORIZED. Tern retains P0 authority.
- P1 cognition remains overdue/frozen and Orson-owned.
- P2 November 30 remains HOLD.
- P3 December 14 remains incomplete.
- FIE next review December 8.
- No PWH queue or task-graph mutation.
- No HSH_RESOURCES private payload was opened; only its root README was consulted.
- No SAT-O or Blockwave equation was changed, corrected or promoted.
- No manuscript, BEDROCK theory status, production workflow, route, deployment, scheduler, task ID, schedule or phase was changed.

## 7. Durable status

This is a public-safe methodological/formal-verification note, not a physical result, theory promotion, paper-gate advancement or independent empirical validation. Append exact-head Lean and publisher readbacks only when independently verified; until then retain `LEAN_PENDING_EXACT_HEAD` and `SUBMITTED_NOT_VERIFIED`.
