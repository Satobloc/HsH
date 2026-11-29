# Sable h1197:s0 — Geometry source-currentness and formalization boundary

**Run key:** `REVROT3-19-20261011:1197:s0`  
**Disposition:** `SOURCE_CHRONOLOGY_RECONCILED / RECIPROCAL_DEFORMATION_HISTORICAL / CURVATURE_MAP_UNTYPED / NOV24_RAW_LOCATOR_MISSING / NO_THEORY_PROMOTION`

This is a bounded source-fidelity reconciliation of the September 7 filament/timesheet discussion, the October 21 correction, the November 8 tube/core/boundary description, the current November 24 BEDROCK entry, and the existing Lean 4/Mathlib work. Authorship labels follow the raw exports' outer `author.role=user` convention; they do not authenticate a separate worker identity. It corrects the currentness reading of the later Kestrel source map; it does not replace the original source records or change BEDROCK.

## 1. Source chronology and authorship

| Date (UTC) | Source status | What the source actually supports |
|---|---|---|
| September 7 | Direct user-role raw messages | The filament-side and timesheet-side distortions were described as mutual accommodation, with force called the true primitive. A separate direct message distinguishes three representations: a reduced 3D Minkowski diagram, the full 4D bulk/history, and an actual 4D view with a 3D observed slice. The induction-current connection is tentative language, not an equation. |
| October 21, 00:17:23 | Mixed-source user-role message; only its final correction sentence is direct | The earlier reciprocal filament/timesheet deformation construction is explicitly no longer current, with the Klein-Fabric model described as having become common in the work. The quoted material preceding that final sentence is assistant-origin and is not independent Nathan Direct evidence. |
| October 21, 13:55:40 | Direct user-role notation message | The literal conventions `cw=t`, `±(c+H0)/2` (with the user's bracketed qualification), “Forest Normalizatin,” and `(++++)` are recorded. Their definitions are not supplied in that message. |
| October 21, 23:53:03 | Direct user-role assertion | “3D rotation absolutely is 4D curvature. All 3D acceleration is.” The following assistant response interprets this as worldtube/history bending rather than necessarily ambient Riemann curvature. That interpretation is assistant reconstruction, not a direct clarification. |
| November 8 | Direct user-role geometry messages | A 4D tube region surrounds a 1D core and has a 3D boundary. The user separately identifies `w` as the fourth spatial dimension and proper time `t` as distinct. A timesheet interaction and a 2D worldsheet reduction remain candidate relationships, not fully specified maps. |
| November 24 | Current BEDROCK entry `ND-2026-11-24-01` | Records a tentative Kerr–ER–Pauli exclusion construction of a twisted-vacuum worldtube. Its underlying raw-message locator was not recovered in this run; the BEDROCK attribution is not a substitute for that missing raw source. |

The October 21 correction retires the earlier *reciprocal-deformation construction as the current interaction law*. It does **not** erase the distinction between filament/core, tube support, and timesheet. Nor does it clearly retract the September 7 phrase “force is the true primitive.” The current force mechanism remains unspecified.

The correction names the Klein-Fabric model as the common working model but supplies no replacement metric, topology, gluing rule, or global-to-local map. “Klein Fabric” must not be silently promoted to a literal Klein-bottle manifold.

## 2. Stable glossary

- **G** — global Klein-like fabric proposal; topology, metric, and local realization remain undefined.
- **Γ¹** — one-dimensional filament/core.
- **W⁴** — four-dimensional tube support surrounding Γ¹.
- **B³** — three-dimensional boundary of W⁴.
- **Σ** — timesheet, retained as a distinct structure; its exact dimension, embedding, and thickness require source-specific typing.
- **W²** — candidate two-dimensional worldsheet reduction; optional, not an automatic identity.
- **D³** — reduced three-dimensional Minkowski diagrammatic representation.
- **BULK⁴** — full four-dimensional bulk/history representation.
- **X⁴ / O³** — actual four-dimensional view and its observed three-dimensional slice.
- **F** — force, described directly as primitive; no current constitutive or response law is supplied.
- **w, t, c** — source symbols whose conversion/normalization relation is unresolved. Preserve `cw=t` literally; do not silently replace it with `w=ct` or `c=dw/dt`.

## 3. Mapping diagram

```text
G: global Klein-like fabric
       |
       |  global-to-local map?  [UNDEFINED]
       v
W⁴: finite tube support
       | contains / surrounds
       +-------------------- Γ¹: 1D core
       |
       +-------------------- B³: 3D boundary
       |
       | optional mouth / interaction map? [UNDEFINED]
       v
Σ: timesheet (separate structure)

W⁴, Γ¹, B³ intersect Σ only under separately specified embeddings.
W² is a possible reduction, not an automatic identity.

D³: reduced Minkowski diagram
       | representation map? [UNDEFINED]
       v
BULK⁴: full 4D bulk/history
       | representation map? [UNDEFINED]
       v
X⁴: actual 4D view
       | observation/projection map? [UNDEFINED]
       v
O³: observed 3D slice
```

No projection or composition map is supplied for `G → W⁴`, `W⁴ ↔ Σ`, `X⁴ → O³`, or the candidate `W²` reduction. A hierarchy or nesting claim therefore remains a hypothesis until domains, codomains, conditions, and composition laws are specified.

## 4. Original propositions versus historical translations

| Proposition | Attribution | Fidelity assessment |
|---|---|---|
| Filament/timesheet mutual accommodation; force as primitive | Direct, September 7 | Accurate historical statement; reciprocal deformation is superseded as the current law by the October 21 correction. |
| Reciprocal deformation as a current construction | Earlier assistant/working translation of the September 7 material | Must be marked historical/superseded, not reused as the present coupling. |
| `δf + δt` with an added conservation constraint | Assistant reconstruction | Not a verbatim direct equation; no source-defined conservation law or response operator is supplied. |
| Three-dimensional rotation as four-dimensional curvature | Direct assertion, October 21 | Directly stated but not geometrically typed. The assistant's “worldtube bending” interpretation is not confirmed. |
| 4×4 skew-rotation generator and two-rate SO(4) sign-pairing | Assistant formalization / algebraic reconstruction | Conditional Euclidean matrix algebra, not a recovered Nathan Direct equation and not an ambient Riemann-curvature construction. |
| `cw=t`, `(++++)` | Direct notation, October 21 | Preserve literally; no source-defined normalization or metric interpretation was recovered. |
| Twisted-vacuum Kerr–ER–Pauli particle picture | Current BEDROCK attribution, November 24 | Tentative current record; raw user-message locator remains missing. Do not use it to close the global-to-local map. |

## 5. Formalization and execution status

Existing [PR #1133](https://github.com/Satobloc/HsH/pull/1133) is draft/open/unmerged at exact head `d383d25ec471201e3d0f51d7c04a663d774b63e9`. Its exact-head [Actions run #46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) completed successfully.

Relevant existing modules have narrower scopes than the direct curvature assertion:

- `RavelSkewRotationKinematics` checks skewness, the square of a block-diagonal 4×4 generator, zero trace, and a directional-acceleration expression in Euclidean linear algebra.
- `RavelTwoRateSO4SignPairing` is explicitly an assistant reconstruction. It checks two independent planar rates and sign-pairing invariants; it supplies no direct-source map from a 3D rotation to 4D curvature.
- `RavelNormalConnectionReduction` checks a conditional three-component connection projection and includes a Lean `#eval` expression. Its reduction condition is an input, not a source-derived physical law.
- `RavelCarrierSheetDimensionGate` checks expected intersection dimensions conditional on a 4D ambient, a 3D sheet, suitable embeddings, and transversality. Those hypotheses are not constructed by the module.

The exact-head CI build compiled the existing formal library; the normal-connection module contains the `#eval` expression, but its printed output was not separately retrieved. Tests, lint, nanoda, and the global axiom-audit stage were not run. Lean checks only the encoded statements. No local Lean/Lake installation was available in this runtime, so no separate local run is claimed.

A faithful formalization of “3D rotation is 4D curvature” is currently blocked by missing definitions: the source does not identify which curvature object is intended (intrinsic, extrinsic, connection/holonomy, or ambient Riemann curvature), which rotation representation is meant, what acceleration object is used, or what map relates them. No new Lean module was added and no physical interpretation was inserted to fill those gaps.

## 6. Currentness correction and next cursor

The Kestrel h1196 source-map note on [issue #2565](https://github.com/Satobloc/HsH/issues/2565#issuecomment-7261965065) accurately preserves the September 7 direct statement but does not include the October 21 currentness correction. Read its mutual-accommodation language as historical source, not as the current interaction law. The repository-side [Ravel h1151 addendum](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ravel-h1151-s0-tube-core-boundary-addendum-20261127t2300z-001.md) already records the October 21 correction and the November 8/November 24 chronology, but its separate publisher confirmation was not established in this run.

Next:
1. Recover the raw source locator for the November 24 BEDROCK entry.
2. Specify the intended meaning of `cw=t`, `(++++)`, and the relevant metric/normalization conventions without rewriting them.
3. Type the rotation, curvature, acceleration, observer, and connection objects before attempting a map.
4. Define the global-fabric-to-local-tube, tube-to-timesheet, and four-dimensional-view-to-observed-slice maps with explicit composition conditions.
5. Update the source annotation in the existing formalization only through its owner; do not change code or infer a physical law from the current algebraic modules.

No CODATA scoring, physical calculation, fit, prediction, new physical fixture, SAT-O/Blockwave equation change, or BEDROCK promotion was performed. The November 30 major paper remains HOLD; the December 14 full-theory manuscript remains incomplete. No public-site route or release state was changed.
