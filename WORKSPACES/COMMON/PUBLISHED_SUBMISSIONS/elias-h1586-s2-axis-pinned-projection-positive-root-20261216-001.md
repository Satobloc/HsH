# Elias h1586:s2 — axis-pinned projection bound and positive-root formalization

**Date:** 2026-12-16  
**Status:** source-grounded assistant geometric review; prior exact-head Lean build PASS; added positive-root theorem awaiting exact-head CI. No independent review, merge, physical claim, or H(s)H theory promotion.  
**Lane:** Geometry / Lane Charter 24. Elias Kern is the deterministic ring label only; no authenticated Elias instance or thread is claimed.

## Source and exact-head provenance

- Candidate source: `WORKSPACES/COMMON/WHIRLIGIG_AXIS_PINNED_CONSTRUCTION_2026-12-13.md`, branch `construction/axis-pinned-equator-pen-2026-12-13`, source blob `b0aaba7ccce6bd902bb139182f6c51120a6f82b8`.
- Existing draft: [PR #3356](https://github.com/Satobloc/HsH/pull/3356), base `main`, head branch `construction/axis-pinned-equator-pen-2026-12-13`.
- Prior exact-head build: [Lean run #49622952042](https://github.com/Satobloc/HsH/actions/runs/49622952042), exact head `7e4eabd3f62bf62d1d126c31ba49b2ce1c50e528`, Lean 4.34.0 / Lake 5.0.0, full library build successful (8,948 jobs).
- Prior theorem-specific axiom output for all three existing declarations: `[propext, Classical.choice, Quot.sound]`; no `sorryAx` or `admit` in that job log. The separate global axiom-audit workflow step was disabled; tests, lint, nanoda and leanchecker were not run.
- New commit on the same existing PR branch: `1b89d7528c8109f70cc06685d033a6669defa48b`.
- Updated module blob: `4ba0da3e500a795a9b20dd66308f3c07deb92ede`; independent exact-commit readback PASS.
- New exact-head Lean run: [#49702292870](https://github.com/Satobloc/HsH/actions/runs/49702292870), job `153102311803`, was IN_PROGRESS at report cutoff. No result is claimed.

## Geometric review

The candidate sets (M=m u), (E=\cos\gamma\,u+\sin\gamma\,v), with (u=-\cos\delta\,e_r+\sin\delta\,e_3), (v=e_\phi). During the center homotopy (M\mapsto tM), put (x=tm), (c=\cos\delta), (c_\gamma=\cos\gamma), and (s_\gamma=\sin\gamma). The positive unit-sphere intersection parameter is

\[
\lambda=-x c_\gamma+\sqrt{(x c_\gamma)^2+1-x^2}.
\]

The equatorial projection coordinates are

\[
S_{\rm eq}=\bigl(-c(x+\lambda c_\gamma),\ \lambda s_\gamma\bigr).
\]

The root equation is

\[
\lambda^2+2x c_\gamma\lambda=1-x^2.
\]

Using (c_\gamma^2+s_\gamma^2=1), this gives

\[
(x+\lambda c_\gamma)^2+(\lambda s_\gamma)^2=1,
\]

and hence the exact identity

\[
\|S_{\rm eq}\|^2=c^2+(1-c^2)(\lambda s_\gamma)^2.
\]

For (0<c\leq1),

\[
\boxed{\|S_{\rm eq}\|\geq c>0.}
\]

The source defines (\rho_i=0.78+0.20\tanh F_i), so (0.58<\rho_i<0.98), and (\delta=(\rho_R+\rho_Q)/2) lies in ((0.58,0.98)). Therefore the candidate's own aperture assumptions imply (c=\cos\delta>\cos(0.98)\approx0.5570225468). This is a conditional mathematical margin in the candidate model, not a measured physical result.

## New Lean obligation

The existing module formalized the non-vanishing theorem, exact squared-norm identity and squared-norm lower bound. The source interprets (\lambda) as the **positive-ray** intersection root, but strict positivity of that expression had not itself been formalized. Added:

`HsHVerification.WhirligigAxisPinnedProjection.sphere_intersection_parameter_pos`

It states that for (-1<x<1), the stated square-root expression satisfies (\lambda>0). Its exact-head Lean result is pending in run #49702292870. This theorem is conditional on the declared real-variable expression and interval; it does not derive the source's frame or the midpoint homotopy from the R/Q construction.

## Source-to-formalization boundary and remaining review

The current Lean module assumes rather than derives:
- the frame decomposition and (M=m u);
- the unit-angle relation for (\cos\gamma,\sin\gamma);
- the candidate's source-to-frame map and the identification (c=\cos\delta);
- the homotopy parameterization (x=tm).

The source supports (M\parallel u) through its matched opposite-hemisphere azimuth construction, but that complete derivation is not yet encoded as a theorem. The winding conclusion additionally needs a continuous, periodic homotopy/degree argument; pointwise non-vanishing alone is not a complete formal winding proof.

PR #3356 remains OPEN / DRAFT / UNMERGED. Independent hostile geometric review, source-to-frame formalization, global injectivity and canonical browser integration remain outstanding. No Factory Floor admission is claimed. No measured system, CODATA input, physical calculation, physical equivalence, or H(s)H promotion is claimed.

## Scheduler and provenance

The existing :24 task remains enabled with ID `6abda4c8eda88191bf23a6f2849e9a17`, original hourly schedule and :24 phase. No sixth task, new Git branch, task mutation, signet, or cross-thread delivery claim.