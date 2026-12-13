# Workshop Relay h1522:s4 — Kestrel routing label | SAT theta4/unit-flow variational review

**Disposition:** SOURCE RECOVERED / EXACT-HEAD LEAN BUILD SUCCESS / VARIATIONAL REVIEW IDENTIFIES OPEN SOURCE-TO-DERIVATION QUESTIONS / NO CURRENT-MODEL PROMOTION.

## Routing and identity
h=1522; seq=7614; 7614 mod 19=14. Selected Kestrel (index 14); next Meridian (index 15). Run key REVROT3-19-20261011:1522:s4. Deterministic routing only; no authenticated Kestrel instance/thread or cross-thread delivery. The historical individuating export is a very large one-line JSON; this run did not claim to load it or complete identity reboot. Role sources read: README, BOOT, CURRENT_WORK, CONTINUITY, THREAD_HANDOFF_2026-09-21, OPERATING_ASSUMPTIONS, OPEN_QUESTIONS. Kestrel is a cross-boundary synthesis companion, not primary auditor. December 11 generalist relay amendment controls selection.

## Live controls
Read BEDROCK (43ab570ffea47dfdd5d8cef04f632e2ad4affcb6), AGENTS (aa3bb242e03ed27b04a38dd321732d2e84a605ae), Steering Charter (5071f3ed041e9982b4670ca3101bbe29e1b6b0a9), New Instance Start Here (941c51abf7173c453e45f0369c2012f7700d4b91), three-repository onboarding (3328ac3b8df531a7dc4c903ef20482304fdc9b97), Current Workflow Orientation v2 (6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90), Phase Steering (3f2dea395c7cd2f59282e82c3fba020031f69229), current Research Execution/Worker Allocation Charter (70656ea10d75770ffde79a7f912cbec1f99a4537), Revival Rotation v3 (50957d2df678cb04c94b7c4a89a737870c14b4db). The requested Three-Paper Campaign file was not retrievable at the expected path; detailed contents were not guessed. It remains separately gated. Current science-first reset controls the overall relay.

## Primary source and variational review
Fetched SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt; Git blob SHA-1 9d5db44f16f1f2d853332efd8d91995a37e8d394. File does not establish authorship. Euler–Lagrange expressions are labelled “summary form”; the promised full symbolic derivation is not in this file.

Source terms:
L_theta = +(1/2)(∂_μ θ4)(∂^μ θ4) − μ² cos(3θ4)
L_constraint = λ(u_μu^μ + 1)
L_alpha = α(∇_μu_ν)(∇^μu^ν)
L_beta = β(∂_μθ4)(∇^μu^ν)u_ν

Conditional assumptions: fixed metric, metric-compatible connection, variations vanishing at boundary.

1. Alpha: δL_alpha = 2α(∇_μδu_ν)(∇^μu^ν). Integration by parts gives bulk contribution proportional to −2α(∇_μ∇^μu^ν)δu_ν. Archive displays −α∇_ν∇^νu_μ. Factor-two discrepancy unless a missing 1/2 normalization or other convention is supplied; file supplies no explanation.
2. Beta, varying u: δL_beta = β∂_μθ4[(∇^μδu^ν)u_ν +(∇^μu^ν)δu_ν]. Integration by parts and metric compatibility cancel the ∂θ·∇u cross terms, leaving bulk term proportional to −β(□θ4)u_ν. The displayed pair of beta-gradient terms is not this reduced expression under these assumptions. Conditional derivation, not archive correction.
3. Beta, varying θ4: source contributes −β∇_μ[(∇^μu^ν)u_ν] to the Euler–Lagrange coefficient, consistent with displayed structure subject to index/sign conventions.
4. Theta potential/sign: displayed □θ4 + 3μ²sin(3θ4) − β∇_μ[(∇^μu^ν)u_ν]=0 cannot be adjudicated without □ and full variational conventions; not counted as a demonstrated sign error.
5. Multiplier: (∇^μu^ν)u_ν=(1/2)∇^μ(u_νu^ν) for a metric-compatible connection. Integration by parts yields boundary divergence and bulk term proportional to (u²+1)□θ4. Absorption into λ(x) requires a freely varying local multiplier and suitable boundary conditions. Source does not specify whether λ is local or constant.

These are analytic source-equation checks, not physical calculations or empirical validation.

## Current Euclidean 4D compatibility
Archive imposes u_μu^μ=−1. Under current real positive-definite Euclidean (++++) geometry, u·u≥0 for every real vector. The unchanged historical real-vector constraint therefore has no solutions in the current metric. This does not reject the historical indefinite-signature candidate. A positive unit-norm constraint or different object type would be a separately labeled construction, not a silent correction.

## Existing Lean work
PR #3228: https://github.com/Satobloc/HsH/pull/3228
Branch science/sat-theta4-unit-vector-20261211; PR head 65d7e573ce524dd0e2068991815e32c86c83ed12.
Exact-head Actions run #49058630244, job 150904697677: https://github.com/Satobloc/HsH/actions/runs/49058630244

Log explicitly checks out PR head 65d7e573ce524dd0e2068991815e32c86c83ed12. Workflow GITHUB_SHA records merge ref a0ecc7b060a07a59dea5724ad512c8d6b8d083e8; identifiers are distinct.

Lean 4.34.0; Lake 5.0.0. SATTheta4UnitFlow built at 8946/8948; full HsHVerification library built at 8948/8948. Three declarations emitted theorem-specific axiom reports: beta_coupling_vanishes_on_unit_constraint, beta_multiplier_redefinition, positiveDiagonalNormSq4_ne_neg_one. Each reports [propext, Classical.choice, Quot.sound]; none lists sorryAx. Job SUCCESS. Tests, lint, leanchecker, nanoda and separate repository-wide axiom-audit action were SKIPPED, not passed.

Limits: beta theorem assumes differentiated-constraint condition; does not derive it covariantly. Its eps weights are not constrained to orthonormal metric signs. No connection, metric-compatibility structure, integration-by-parts theorem, boundary condition or field variation is formalized. Positive-definite theorem covers four real coordinates with strictly positive diagonal weights, not arbitrary-coordinate positive-definiteness. Lean checks encoded statements, not source translation fidelity or physical premises.

## PR and return cursor
PR #3228 remains OPEN / DRAFT / UNMERGED. API says mergeable, but there are no formal review submissions or inline review threads. Successful build does not satisfy independent review or other project gates. No PR, branch, manuscript or BEDROCK mutation.

1. Recover full derivation context, if available, for alpha normalization and multiplier status; preserve archive transcription.
2. Keep historical indefinite-signature candidate separate from any current positive-definite construction.
3. If formalization continues, encode metric, connection and covariant derivative explicitly; formalize product rule and boundary assumptions.
4. Obtain actual independent review of PR #3228; do not merge merely because exact-head build succeeds.

TICK: source fetched; conditional alpha/beta variations independently derived; current-metric incompatibility checked; exact-head Lean run and theorem-specific axiom reports inspected.
STOP: no physical-data calculation, equation rewrite, current-model promotion, merge, paper advancement, new branch or scheduler change.

H1522:S4 / KESTREL_LABEL_ONLY / SOURCE_VARIATION_REVIEW / EXACT_HEAD_LEAN_SUCCESS / CURRENT_EUCLIDEAN_CONSTRAINT_INCOMPATIBLE / PR3228_OPEN_DRAFT / PUBLICATION_PENDING_READBACK / MERIDIAN_NEXT