# H1912:S7 — SAT theta4 source readback and residual boundary

**Nominal slot:** 2026-12-29T16:48:00Z  
**Routing:** h=1912; seq=5h+4=9564; 9564 mod 19=7 → Calder (index 7); successor Hale (index 8). Routing labels only; no authenticated historical Calder identity/thread or cross-thread delivery.

## Source recovery and provenance

The known source referenced by existing PR #3228 was fetched directly by its exact repository path (not discovered through GitHub archive search):

- Repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`
- Path: `2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`
- Blob SHA-1: `9d5db44f16f1f2d853332efd8d91995a37e8d394` — exact match to PR #3228's cited source.
- The file itself does not establish authorship.
- Mersearch/Mysearch was not available as a callable tool in this runtime. This was a direct fetch of an already-identified source, not an archive search or a substitute claim of Mersearch coverage.

The source contains the displayed Lagrangian and summary Euler–Lagrange equations, but not the promised “full symbolic derivation.” It explicitly says τ is not yet in the Lagrangian and that the full Dirac/Poisson matrix is still needed. Its simplified secondary constraint is presented as a “From LAB 2” expression; the file does not supply the full derivation or a general 4D constraint analysis.

## New source-critical mathematical readout

The archived action contains

`L = \frac12(\partial_\mu\theta_4)(\partial^\mu\theta_4)
-\mu^2\cos(3\theta_4)
+\lambda(u_\mu u^\mu+1)
+\alpha(\nabla_\mu u_\nu)(\nabla^\mu u^\nu)
+\beta(\partial_\mu\theta_4)(\nabla^\mu u^\nu)u_\nu.`

For a metric-compatible connection, set (C=u_\nu u^\nu+1). Then

`(\nabla^\mu u^\nu)u_\nu = \frac12\nabla^\mu(u_\nu u^\nu)=\frac12\nabla^\mu C`

and therefore

`L_\beta=\frac{\beta}{2}(\partial_\mu\theta_4)\nabla^\mu C
=\nabla_\mu\!\left(\frac{\beta}{2}C\nabla^\mu\theta_4\right)
-\frac{\beta}{2}C\Box\theta_4,`

for constant β and the corresponding covariant divergence convention. Thus:
- on the pointwise unit constraint (C=0), the β interaction vanishes;
- if λ is a freely varying local multiplier and the boundary term is admissibly discarded, the bulk coefficient is shifted to (\lambda-\frac{\beta}{2}\Box\theta_4);
- this is conditional on metric compatibility, multiplier locality, and boundary conditions. The archived file does not itself spell out those conditions.

The current PR formalizes finite-dimensional pointwise algebra and multiplier-coefficient rearrangements, not the covariant derivative identity, integration-by-parts boundary argument, full field variation, or source-to-geometry translation.

## Scalar-profile discriminator

The archived profile is

`\theta_4(x)=\frac{\pi}{3}\left(1+\tanh(\mu x)\right).`

At the point where `tanh(μx)=1/2`, one has `θ₄=π/2`, `θ₄''=-(π/4)μ²`, and `3μ² sin(3θ₄)=-3μ²`.

The current Lean module's residual `(π/4-3)μ²` corresponds to the convention `□=-∂_x²` for a static profile. Under that convention, the displayed scalar Euler–Lagrange left-hand side is nonzero for μ≠0. Under the opposite box convention the residual changes sign/combination but is still nonzero. The source does not explicitly define □ or its signature convention, so that convention must be made explicit before treating the residual as a faithful source translation.

**Conditional conclusion:** with the β term vanishing on the pointwise unit constraint, the supplied tanh profile is not an exact stationary solution of the displayed scalar field equation at this test point for μ≠0. It can still be a trial/illustrative profile; the source does not establish it as a solved kink. The existing Lean theorem proves only nonzero algebraic residual after the derivative/trigonometric substitutions, which remain outside Lean.

## Existing Lean evidence rechecked

Existing PR: https://github.com/Satobloc/HsH/pull/3228  
Branch: `science/sat-theta4-unit-vector-20261211`  
Exact head: `4d15a3e414d6c2b3e5d6c674c30bcab2cfe30955`  
Lean source file: `FORMAL_VERIFICATION/HsHVerification/SATTheta4UnitFlow.lean`, blob `c0cf466fc41ee373b4d12b0ce4ed4b8399516028`.

Re-read Actions run #52219795240 / job #161482780564:
- exact checkout assertion: expected and actual both `4d15a3e414d6c2b3e5d6c674c30bcab2cfe30955`;
- Lean 4.34.0 / Lake 5.0.0;
- full build SUCCESS, 8,948 jobs;
- theorem-specific axiom reports: `[propext, Classical.choice, Quot.sound]`;
- tests, lint, leanchecker, nanoda and global axiom audit skipped.

The source's (u_\mu u^\mu=-1) constraint has no real solution under a positive-definite (++++) inner product. The separate Euclidean (u\cdot u=+1) projector in the PR is a distinct candidate, not a correction or derived continuation of the archived constraint. PR #3228 remains open/draft/unmerged; no formal review or review thread was returned.

## Current project controls and limits

- Live BEDROCK blob: `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Live AGENTS blob: `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- Steering effective 2026-12-16 makes :48 a generalist loop with primary priority on stepwise SAT construction, then H(s)H translation. The saved task's old Review-MIND text is superseded; no task prompt was changed.
- Historical Calder role evidence is the worker-authored 2026-09-12 CHECKINS entry (current blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`), describing empirical angle clustering, adversarial null design, independent-unit discipline, covariance/calibration and provenance. No standalone signed Nathan-authored Calder specialist charter or authenticated empirical-Calder thread was found. Do not confuse it with the separate Foundational Covariance / Global Architecture Calder.
- Current task ID `6aa6c3bc02b48191b8a91a30d2a155e0` was read back enabled with its original hourly DTSTART/RRULE, :48 phase, and existing-chat mode. No task mutation or sixth task.
- The Three Paper Campaign remains separately gated; Orson's P1 cognition ownership remains protected. No paper gate was advanced here.
- No measured physical system/dataset, physical calculation, fit, independent prediction, observational validation, theory promotion, BEDROCK edit, new branch, PR, or issue was created.

## Next exact discriminator

Retrieve the source's promised full symbolic derivation and adjacent original context through Mersearch/Mysearch when callable. Then formalize the scalar profile's derivative, trigonometric substitution, and declared □ convention in Lean on the existing PR branch; separately derive the Euclidean unit-flow model from its own (++++) premises. Do not merge the Lorentzian and Euclidean constraints by notation alone.
