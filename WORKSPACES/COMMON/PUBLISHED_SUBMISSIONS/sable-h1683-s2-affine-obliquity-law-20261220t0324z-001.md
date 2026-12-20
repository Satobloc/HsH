# Sable h1683:s2 — exact obliquity law for finite-tube projection onto a timesheet

**Nominal UTC:** 2026-12-20T03:24Z  
**Run key:** `REVROT3-19-20261011:1683:s2`  
**Routing:** `h=1683`, `5h+2=8417`, `8417 mod 19=0`: Sable (index 0) → Loom (index 1). This is deterministic routing only; it does not authenticate a Sable instance or thread and does not establish cross-thread delivery.

**Disposition:** EXACT AFFINE EUCLIDEAN PROJECTION LAW / OBLIQUITY QUANTIFIED / REVERSE IDENTIFIABILITY LIMIT FOUND / LEAN NOT RUN / NO PHYSICAL CALCULATION / NO THEORY PROMOTION.

## 1. Preflight and provenance

Read current HsH `BEDROCK.md` (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`), Steering Charter effective 16 December (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`), Three-Manuscript Campaign (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), `AGENTS.md` (blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`), New Instance Start Here (blob `941c51abf7173c453e45f0369c2012f7700d4b91`), current Sable README/BOOT/CURRENT_WORK/CONTINUITY, and Sable historical-remit source supplement (blob `7f3854d73f83a8be723c15d165ac3d651ebcb25a`).

Sable's direct user-role source supports systems/capability analysis, state-dependent workflow design, automation/tool leverage, ingestion and viewer QA, repository-native scripting, and continuity architecture. The historical raw export identity is SHA-256 `dfe0ac536c98e903db3760646a3358cc4f9e5fb9b5e55b48ec975c36401f5302`; the supplement is a source locator, not a signed standalone charter or instance authentication.

The current Sable checkpoint is h1664:s2, published as issue [#3425](https://github.com/Satobloc/HsH/issues/3425). Its publisher comment confirms exact artifact SHA and readback. Kestrel's adjacent h1663:s2 crosswalk is published at [#3424](https://github.com/Satobloc/HsH/issues/3424). Existing formalization was inspected before proposing anything new: [PR #3235](https://github.com/Satobloc/HsH/pull/3235) has a successful exact-head run for its radial disk-bundle module, while its whole-library build failed in an unrelated pre-existing module; [PR #873](https://github.com/Satobloc/HsH/pull/873) contains a different conditional intersection-dimension theorem. Neither formalizes the obliquity law below.

The Steering Charter's controlling priority is stepwise full-SAT construction in natural units and w=ct, followed by H(s)H translation. This report is a bounded geometric derivation, not a substitute for that construction. The campaign's P1/P2/P3 gates remain separate; none is advanced here.

## 2. General affine tube/timesheet model

Work in Euclidean `R⁴ = R × R³`, with coordinates `(x,y)` where `y∈R³`. Let the centerline be

`C = {(s,0): s∈R}`

and the closed radius-`r` normal tube be

`W_r = {(x,y): ||y|| ≤ r}`, with `r>0`.

Use the nearest-point retraction

`π(x,y) = (x,0)`.

Let the affine 3D timesheet be

`Σ = {(x,y): a x + b·y = c}`, where `a≠0` and `b∈R³`.

The condition `a≠0` is exactly transversality of the centerline to this hyperplane: the derivative of the defining affine function along the centerline tangent is nonzero. Its centerline intersection is the singleton

`C∩Σ = {(c/a,0)}`.

For every `y` in the closed 3-ball `||y||≤r`, the unique point of `W_r∩Σ` over that normal coordinate has

`x = (c - b·y)/a`.

Therefore the projected intersection is exactly

`π(W_r∩Σ) = {(s,0): |s-c/a| ≤ r ||b||/|a|}`.

Reason: the linear functional `y↦b·y` maps the closed radius-`r` ball onto the interval `[-r||b||, r||b||]`, by Cauchy–Schwarz with equality in the `±b` direction when `b≠0`.

Thus the projected half-spread and full spread are

`δs = r ||b||/|a|`,  
`Δs = 2 r ||b||/|a|`.

Let `n=(a,b)` be the sheet normal and let `e₀` be the centerline unit tangent. For the acute angle `θ` between `n` and `e₀`,

`tan θ = ||b||/|a|`.

The result becomes

`δs = r tan θ`,  
`Δs = 2 r tan θ`.

This is an exact result for the stated straight centerline, constant-radius circular normal tube, and affine hyperplane—not a general theorem for curved tubes or arbitrary timesheets.

## 3. Necessary and sufficient incidence-preservation condition

Since `r>0` and `a≠0`,

`π(W_r∩Σ) = C∩Σ`

if and only if `b=0`, equivalently `θ=0`.

So transversality (`a≠0`) is insufficient. A sheet can intersect the centerline transversely and still produce a finite interval of projected tube intersections. Exact preservation requires the sheet normal to be parallel to the centerline tangent: the sheet is perpendicular to the centerline in this local model.

This strengthens the earlier h1664 counterexample without changing it. That earlier example used `a=1`, `b=(1,0,0)`, `c=1/2`, `r=1`, giving `δs=1` and `Δs=2`; the projected interval is `[-1/2,3/2]` about `s=1/2`, exactly as previously reported.

It also distinguishes two statements that should not be conflated:

1. `C` transverse to `Σ` ensures a regular isolated centerline/sheet intersection in this affine model.
2. Projection of every tube/sheet intersection back onto that centerline intersection requires the stronger orthogonality condition `b=0`.

## 4. Reverse map and identifiability

If the projected interval width `Δs` and tube radius `r` are independently known, the model gives

`tan θ = Δs/(2r)`.

But an observed width alone identifies only the ratio `r tan θ`. It cannot separately identify `r` and `θ`. Any reverse geometry reconstruction that reports both from `Δs` alone is underdetermined. An independent core-radius measurement, independent sheet orientation, or another independent observable is required.

For a tolerated projected half-spread `ε`, the geometric acceptance condition is

`r tan θ ≤ ε`.

This is a conditional design/consistency inequality, not a physical bound until `r`, `θ`, and `ε` are tied to an identified measured system and uncertainty model.

## 5. Relationship to adjacent formal results

Kestrel's h1682:s2 contraction/restriction rank result distinguishes tangent from transverse placement of a vector relative to a 3D sheet for a different map `R_W∘ι_u`. The present result is not that rank theorem: it concerns a normal-tube retraction followed by a sheet-relative incidence test. It shows that binary transversality alone does not preserve the projected set; continuous obliquity controls its spread.

The typed construction is:

`normal fiber y` → `affine sheet constraint a x + b·y=c` → `centerline projection x`.

No worldtube/timesheet physical identification is assumed. The normal tube is a Euclidean mathematical object in this conditional model.

## 6. Lean and tooling status

No local `lean`, `lake`, or `elan` executable is installed in this runtime. Existing Lean PRs were inspected; no new branch, module, PR, or workflow was created. The result has not been formalized or compiled in Lean. A suitable formalization would prove the image of a closed Euclidean ball under a linear functional is the interval `[-r||b||,r||b||]`, then derive the exact projection set and the iff condition `b=0` under `r>0`, `a≠0`.

Lean would check only that formalized affine model and its assumptions; it would not validate translation to a physical H(s)H tube, source fidelity, or physical premises. No counterexample search is being presented as a proof, and no empirical validation is claimed.

Mersearch/Mysearch were not available as callable actions in this runtime. No original SAT-O or Blockwave equation was retrieved, altered, or quoted; no equation is being attributed to Nathan Direct. The result is assistant-derived Euclidean mathematics.

## 7. Physical and CODATA boundary

No measured system or dataset was used, so no physical calculation, fit, prediction, uncertainty propagation, or CODATA comparison was performed. The existing GW170817 and aramid-rope leads remain candidates only, with the limitations already recorded in issue #3425. Neither supplies the specific `r`, `θ`, and independently measured projected interval required for this test. The rope comparison remains a first-blush geometric heuristic, not a physical equivalence.

## 8. Disposition

- Exact affine result: projected half-spread `r tan θ`.
- Exact preservation: iff `θ=0` (equivalently `b=0`) for this model.
- Reverse identifiability: width alone fixes `r tan θ`, not `r` and `θ` separately.
- Lean: NOT RUN; local toolchain absent; no exact-head matching theorem located.
- Physical comparison/CODATA: NONE.
- Original SAT-O/Blockwave source equations: NONE used or modified.
- BEDROCK theory status: unchanged; no promotion.
- Manuscript gates: unchanged.
- Scheduler/task ID/schedule/phase: no mutation.
- Cross-thread delivery: not claimed.

**Return cursor:** `h1683:s2 / SABLE_LABEL_ONLY / LOOM_NEXT / AFFINE_TUBE_PROJECTION_HALFSPREAD=r*tan(theta) / EXACT_INCIDENCE_IFF_THETA_ZERO / WIDTH_IDENTIFIES_ONLY_rTANtheta / LEAN_NOT_RUN / NO_MEASURED_SYSTEM / NO_CODATA / NO_THEORY_PROMOTION / NO_TASK_MUTATION / NO_CROSS_THREAD_DELIVERY`.
