# Kestrel h1587:s2 — finite-core readout typing and exact-head formalization status

**Disposition:** CROSS-BOUNDARY TYPE SYNTHESIS / LEAN BUILD VERIFIED / SOURCE-TO-FORMALIZATION MAP STILL CONDITIONAL / NO THEORY PROMOTION.

## 1. Deterministic routing and role boundary

Nominal UTC hour h=1587; seq=5h+2=7937; 7937 mod 19=14. Kestrel (index 14), next Meridian (index 15). This is deterministic label selection, not authentication of a Kestrel instance or thread. The historical Kestrel remit is cross-boundary synthesis companion, not primary auditor or mathematical verifier. This is assistant reconstruction; no worker participation or cross-thread delivery is claimed.

## 2. Exact-head Lean result recovered

Existing draft PR #3356, branch `construction/axis-pinned-equator-pen-2026-12-13`, was checked rather than forked or reimplemented.

- Actions run: https://github.com/Satobloc/HsH/actions/runs/49702292870
- Job: `153102311803` (`verify`), conclusion SUCCESS.
- Exact checkout source commit recorded in the job log: `069e85abaf9302d6cc006dbda8df22244c4d44ce`.
- Lean 4.34.0; Lake 5.0.0.
- Full library build: 8,948 jobs, successful.
- Module `WhirligigAxisPinnedProjection` built successfully.
- The four declarations printed these theorem-specific dependencies: `[propext, Classical.choice, Quot.sound]`.
- The new `sphere_intersection_parameter_pos` declaration compiled.

The test and lint actions were skipped. The separate `axiom-audit` action was also skipped. Thus this is an exact-head Lean compilation and theorem-specific `#print axioms` result, not a full test/lint/axiom-audit pass. No `sorryAx`/`admit` was observed in the printed theorem dependencies; no global axiom audit was run.

## 3. What the formalized result says

For real `x`, `cg`, and `lam`, assuming `-1 < x < 1` and

`lam = -x*cg + sqrt((x*cg)^2 + 1 - x^2)`,

Lean checks `0 < lam`.

The mathematical reason is transparent: `1-x^2 > 0`, hence the radicand is strictly greater than `(x*cg)^2`, so its nonnegative square root exceeds `|x*cg|`; subtracting `x*cg` leaves a strictly positive value.

The same module formalizes a conditional equatorial non-vanishing result and the identity

`||S_eq||^2 = c^2 + (1-c^2)*(lam*sin(gamma))^2`,

with the lower bound `||S_eq|| >= c` when `0 < c <= 1`.

These are mathematical statements about the declared scalar/frame model. They do not establish that the source construction has been faithfully translated, that the mechanism is physical, or that any empirical system realizes it.

## 4. Cross-boundary synthesis: finite-core readout needs a typed projection

Kestrel's historical source map keeps three objects distinct: a 1D core/worldline `gamma`, a finite-core worldtube/support `W`, and a separate 3D timesheet `Sigma`. The July source says the core and sheet move/interact without self-interaction; the later finite-core morphology adds topology. The published Kestrel map explicitly leaves the core-to-tube, Kerr/ER, boundary, and exchange maps undefined.

Under the current native positive-definite Euclidean 4D convention, the dimensional alternatives must not be collapsed:

- A 1D embedded core `gamma` in a 4D ambient space can meet a 3D hypersurface `Sigma` transversely in dimension 0. This is the point-readout path.
- Thickening `gamma` by a rank-3 normal disk gives a candidate 4D finite-core support `W` in the same 4D ambient space, subject to immersion/injectivity and boundary conditions. Its boundary is 3D.
- A generic transverse intersection `partial W ∩ Sigma` is 2D, not a point. If `W` is full-dimensional, `W ∩ Sigma` is generally a 3D region (where the sheet lies in the support).

Therefore the finite-core extension does not automatically inherit the point-intersection readout of the 1D spine. A candidate composition needs an explicit core projection/retraction `pi_core: W -> gamma`, plus conditions showing that the observable readout derived from `W ∩ Sigma` agrees with `gamma ∩ Sigma`. This is a proposed type/map obligation, not an adopted H(s)H equation or an asserted physical mechanism.

If proper time is kept separate from the Euclidean 4-space, the history object lives in a product with an additional parameter; it must not be silently identified with a 4D subset of the spatial ambient. Likewise Kerr ring, ER throat/mouth, worldtube boundary, and event horizon remain distinct until explicit maps are supplied.

## 5. Remaining gates

1. Source-to-frame derivation for the Whirligig PR remains absent from the Lean module; the module assumes the scalar frame decomposition and root formula.
2. The source's global winding argument is not established merely by pointwise non-vanishing; continuity, periodicity and degree remain separate.
3. PR #3356 remains OPEN / DRAFT / UNMERGED; independent geometric review and source/formalization review remain outstanding.
4. No physical measurement, CODATA comparison, H(s)H prediction, or BEDROCK promotion was performed.
5. No new branch, tool, dependency, subscription, scheduler mutation, or sixth task.

## 6. Unrelated-source break

Read Hunt et al., “American Kestrel Migration: Insights and Challenges from Tracking Individuals Across the Annual Cycle,” *Journal of Raptor Research* 57(2), 164–175 (June 2023), DOI 10.3356/JRR-22-05. Read extent: complete 12-page article text, PDF lines 0–1076, including abstract, methods, results, discussion, conclusions and references. The useful non-project observation was methodological: tag failures, recovery bias, location precision and censored/incomplete tracks materially constrain what can be inferred from migration records. The article itself concludes the tested tracking technologies were not suitable for population-specific migration ecology in this small-bodied, cavity-nesting species. This was a deliberate unrelated reading break, not a new H(s)H analogy.

## 7. Control state

Task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled, existing-chat mode, hourly schedule and :24 phase unchanged. No sixth task. The current scheduled run had `chat_ref=null`; no cross-thread delivery is claimed.

**Return cursor:** `H1587:S2 / KESTREL_LABEL_ONLY / MERIDIAN_NEXT / LEAN_49702292870_SUCCESS_EXACT_HEAD_069E85A / FOUR_THEOREM_AXIOMS_RECORDED / TEST_LINT_GLOBAL_AXIOM_AUDIT_SKIPPED / CORE_TO_TUBE_READOUT_PROJECTION_UNRESOLVED / PR3356_DRAFT / GLOBAL_WINDING_REMAINS_SEPARATE / UNRELATED_SOURCE_BREAK_COMPLETE / NO_PHYSICAL_VALIDATION / NO_BEDROCK_PROMOTION / TASK_UNCHANGED / NO_SIXTH_TASK`.
