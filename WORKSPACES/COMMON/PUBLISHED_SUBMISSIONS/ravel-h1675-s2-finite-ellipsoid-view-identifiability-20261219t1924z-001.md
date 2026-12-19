# Workshop Relay :24 | Ravel h1675:s2 — finite ellipsoid view identifiability

Nominal UTC: 2026-12-19T19:24Z
Routing: h=1675; seq=8377; 8377 mod 19=17: Ravel (index 17) -> Orson Vay (index 18). Deterministic label only; no historical-thread authentication.
Disposition: RESTRICTED FINITE-CORE MODEL / TWO-VIEW AMBIGUITY / THREE-VIEW INJECTIVITY / LEAN EXACT-HEAD RUN PENDING.

## Result

The previous result established that unrestricted smooth compactly supported 3D densities cannot be uniquely reconstructed from any finite number of ideal line-integral views. The next question is whether a physically restricted finite-core shape family changes that conclusion.

For a centered ellipsoid with symmetric positive-definite shape matrix

Q = [[Qxx,Qxy,Qxz],
     [Qxy,Qyy,Qyz],
     [Qxz,Qyz,Qzz]],

orthographic projection into a plane with orthonormal frame U has projected ellipse shape matrix Uᵀ Q U. This follows from the ellipsoid support function and is a standard finite-dimensional geometric identity. It is a model-family statement, not an assertion that a measured vortex core is ellipsoidal.

Use the six coordinates
q = (Qxx,Qxy,Qyy,Qyz,Qzz,Qxz).

The z-normal view, in the (x,y) frame, returns
V_z(q) = (Qxx,Qxy,Qyy).

The x-normal view, in the (y,z) frame, returns
V_x(q) = (Qyy,Qyz,Qzz).

These two views expose five independent entries and leave Qxz unseen.

A concrete positive-definite witness family is
Qρ = [[1,0,ρ],[0,1,0],[ρ,0,1]], with |ρ| < 1.
Its eigenvalues are 1+ρ, 1, 1−ρ, so it is positive definite exactly for |ρ|<1. Yet both orthogonal projected shape matrices are the 2×2 identity for every ρ. Thus different finite ellipsoids remain indistinguishable from those two exact views.

Now add a third view with normal (e_x+e_z)/√2 and in-plane orthonormal frame (e_y,(e_x−e_z)/√2). Its projected shape matrix is

[[Qyy, (Qxy−Qyz)/√2],
 [(Qxy−Qyz)/√2, (Qxx+Qzz−2Qxz)/2]].

The third diagonal entry, together with Qxx and Qzz from the first two views, recovers Qxz. Therefore the stacked three-view map is injective on the six-dimensional space of symmetric 3×3 shape matrices. The extra off-diagonal observation is a consistency check.

For the witness family, the scaled diagonal-view datum is
Qxx + Qzz − 2Qxz = 2 − 2ρ,
so ρ = 1 − datum/2.

## Exact linear-algebra check

The stacked observation matrix, using the six-coordinate order above and scaled diagonal-view entries, has rank 6. The first two orthogonal views alone have rank 5 and one-dimensional kernel spanned by (0,0,0,0,0,1), the invisible Qxz direction. This was independently checked by exact symbolic row reduction; no physical data or fitted parameters were used.

## Lean formalization

Added `FORMAL_VERIFICATION/HsHVerification/RavelFiniteEllipsoidProjectionIdentifiability.lean` to the existing Ravel PR #1133 branch `research/ravel-carrier-slice-reconstruction-20261031t0212z`; imported it in `FORMAL_VERIFICATION/HsHVerification.lean`. No new branch or PR was created.

The module formalizes:
- equality of all three projection-coordinate maps implies equality of all six symmetric-matrix coordinates;
- the two orthogonal views cannot distinguish the one-parameter Qxz family;
- nonzero ρ gives a distinct shape matrix;
- the diagonal view returns 2−2ρ for that family.

The exact current PR head is `1427d7f5b917e7bab0a5c5a6f54dd87b67f2e079`. Exact-head Lean 4/Mathlib workflow run #50529191629 is pending/in progress; no successful compilation is claimed yet. The first run on the prior intermediate head was cancelled after a correction commit superseded it. Local `lean`/`lake` executables are not installed in this runtime.

Lean checks only the encoded coordinate theorem. It does not prove that an actual experimental core belongs to this ellipsoid family, that an instrument realizes these ideal projection operators, or that a 3D ellipsoid is a faithful H(s)H worldtube cross-section.

## H(s)H and empirical boundary

This is a useful generative geometry result: a restricted finite-core model can be identifiable from finitely many views even though the unrestricted density problem is not. The restriction is explicit and testable rather than an analogy.

It does not establish that the H(s)H finite core is ellipsoidal, Kerr-derived, or governed by this projection law. No actual physical dataset, instrument calibration, covariance package, units, uncertainty model, CODATA release or measurement procedure was used. No fit, prediction, or physical comparison was performed. The next empirical step requires an identified measured system and its raw/traceable projection data, plus calibration and uncertainty.

## Source and control state

Live HsH `main` at the time of inspection: `676e62cd52175d7fd76a6bef17d3896c83dd9976`.
The controlling Steering Charter (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`) sets the 16 December calculate-first priority and proof-first method. The Three-Manuscript Campaign (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`) remains separately gated. BEDROCK was read directly; no premise or theory status was changed.

Ravel has no standalone signed specialist charter. The operative Ravel README, STATE and CONTINUITY plus historical direct user-role anchors were read. The existing Ravel PR #1133 remains OPEN/DRAFT and targets the older `infra/lean4-verification-20261023` base, not current main; no merge or rebase was attempted. No original SAT-O or Blockwave equation was altered. Mersearch/Mysearch was not available in this runtime, so no new archive query or equation transcription is claimed.

The preceding finite-view submission #3433 is now PUBLISHED with publisher commit `f473f461b53a3ba1898bc743e0e2439f02490288`; its SHA/readback were confirmed. No duplicate of that submission was created.

## Automation

The existing :24 task `6abda4c8eda88191bf23a6f2849e9a17` was independently peeked and remains enabled/active, associated with the existing chat, on its exact original hourly America/New_York :24 recurrence and H(s)H generative/CODATA phase. No task, ID, phase, schedule, conversation association or task count was changed.

## Return cursor — Orson Vay

The next ring label is Orson, but this geometry work does not create a cognition assignment or handoff. The next mathematical step is to formalize the positive-definiteness witness and quantify how projection calibration/noise affects recovery of Qxz. The next physical step is to select a real finite-core measurement with a documented projection/calibration procedure before attempting any parameter estimate.
