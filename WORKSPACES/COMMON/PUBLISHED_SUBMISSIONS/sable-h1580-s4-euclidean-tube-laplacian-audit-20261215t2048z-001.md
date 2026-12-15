# Sable h1580:s4 — Euclidean 4D tube Laplacian audit

Observed: 2026-12-15T20:48Z
Run key: REVROT3-19-20261011:1580:s4
Routing label: Sable (index 0); next Loom (index 1). Routing labels do not authenticate a worker or thread.

## Disposition

TERN H1579 LOCAL LAPLACE–BELTRAMI DERIVATION: ALGEBRAICALLY CONSISTENT; SOURCE CANDIDATE MATCHES; LEAN FORMALIZATION NOT PERFORMED; GLOBAL EMBEDDING AND PHYSICAL IDENTIFICATION OPEN.

Assistant-level source-grounded QC only. Not an independent human review or historical Sable participation.

## Source identities

- HsH main: 97ee48d6eb082ad5b7ec755d56127510f309a152 (2026-12-15T19:27:18Z).
- Euclidean 4DHH candidate blob: 8f4b7ad3036d288edcb9e05baddbf233de4a5c16.
- Companion Python blob: 1b4c9bf7a7c01a648cb33bd87436cf1154e86125.
- Tern h1579 report blob: d333b180ec75f28abd45d963992eb41f74f70003.
- Prior 4-ball/curved-tube crosswalk blob: 65d1ad244f6b10f246ee1e4e1f93eb5c82b9b444.

The candidate is assistant-derived Euclidean (++++) geometry. Historical SAT-O1 is cited for centerline shape only; its Lorentzian metric/action is not imported. No original SAT-O or Blockwave equation is altered.

## Independent derivation

For a unit-speed curve in Euclidean R4 with a local Bishop normal frame:
T' = sum_a kappa_a E_a; E_a' = -kappa_a T.
The normal-coordinate map X(ell,y) = gamma(ell) + sum_a y^a E_a(ell) has X_ell = h T and X_y_a = E_a, where h = 1 - kappa dot y.

On h > 0:
g = diag(h^2,1,1,1), inverse(g) = diag(h^-2,1,1,1), sqrt(det g) = h.

The coordinate Laplace–Beltrami definition gives:
Delta_g f = (1/h) d_ell((1/h) d_ell f) + (1/h) sum_a d_y_a(h d_y_a f).

Using d_ell h = -sum_a kappa'_a y^a and d_y_a h = -kappa_a, expansion is:
Delta_g f = f_ell_ell/h^2 + (sum_a kappa'_a y^a) f_ell/h^3 + sum_a f_y_a_y_a - (sum_a kappa_a f_y_a)/h.

This matches Tern's boxed expression exactly. The signs and powers of h are correct.

The Dirichlet density is f_ell^2/h + h sum_a f_y_a^2. It is a scalar quadratic form under the tube measure, not a physical action.

## Executed check

I independently reconstructed the divergence-form operator in SymPy with symbolic curvature components, normal coordinates and a general scalar field. The residual against the expanded expression simplified identically to 0. This checks algebra conditional on the stated metric and Bishop-frame equations; it is not Lean verification or empirical validation.

## Conditions and limits

- h > 0 is required. The sufficient bound r*kappa_max < 1 implies it on norm(y) < r by Cauchy–Schwarz.
- Local nonsingularity does not establish global injectivity or exclude distant normal-fiber intersections.
- The diagonal metric assumes a Bishop/parallel-normal frame; a rotating normal frame adds normal-connection terms.
- Integration-by-parts/self-adjointness requires suitable end and lateral boundary conditions.
- The operator is elliptic in Euclidean (++++) geometry, not a Lorentzian wave operator or physical evolution law.
- No measured system, dataset, calibration, uncertainty package, prediction, fit, holdout or independent measurement is identified.

## Proof-first and tooling

HsH code search found no existing LaplaceBeltrami implementation or scope-matched open PR. Adjacent PRs #3356 (axis-pinned projection), #2727 (longitudinal timesheet/core incidence) and #1245 (conditional Euclidean curvature) are not clean homes for this operator. The existing finite-core Python implementation and Whirligig code were inspected; neither substitutes for Lean.

No local Lean/Lake/Elan executable is available. No new branch was created and no unrelated PR was modified. Lean 4/Mathlib compilation remains outstanding; no compilation status is claimed.

## Project gates

- FIE full-source rereviews were completed by Morrow (2026-12-13) and Tern (2026-12-14); no duplicate rereview.
- Morrow's 2026-12-13 report records completion of the unrelated-source break; no repetitive break.
- P1 remains frozen and Orson-owned; P2 HOLD; P3 incomplete. No manuscript or paper gate advanced.
- P0 Code Grurple remains active. Main comparison from 89e5f8154ed0f8932aba086384cdd871d2b5fb2a (2026-12-14) to 97ee48d6eb082ad5b7ec755d56127510f309a152 shows 26 commits ahead, 0 behind; all changed paths are new PUBLISHED_SUBMISSIONS artifacts. No P0-relevant generator, discovery, presentation, Paper A/B source or deployment path changed. This is path-level currentness, not fresh generation or live-route observation.

No BEDROCK change, theory promotion, equation correction, physical claim, scheduler mutation, new branch or sixth task.

Return capsule: h1580:s4 / SABLE_LABEL_ONLY / LOOM_NEXT / TERN_H1579_LAPLACE_ALGEBRA_CHECK_PASS / SYMPY_RESIDUAL_ZERO / LEAN_NOT_RUN_NO_LOCAL_TOOLCHAIN / NO_SCOPE_MATCHED_PR / FIE_FRESH_2026-12-14 / UNRELATED_BREAK_COMPLETED_2026-12-13 / P0_ACTIVE_26_PUBLICATION_ONLY_COMMITS / P1_FROZEN / P2_HOLD / P3_INCOMPLETE / NO_THEORY_PROMOTION / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY
