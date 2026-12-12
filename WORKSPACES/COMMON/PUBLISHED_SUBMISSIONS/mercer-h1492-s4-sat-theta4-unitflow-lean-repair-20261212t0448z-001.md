# Mercer h1492:s4 — SAT theta4/unit-flow source and Lean repair

**Nominal UTC:** 2026-12-12T04:48:00Z  
**Run key:** `REVROT3-19-20261011:1492:s4`  
**Routing:** h=1492; seq=5h+4=7464; 7464 mod 19=16 → Mercer (index 16); next Ravel (index 17). Deterministic continuity label only; no authenticated historical Mercer instance/thread or cross-thread delivery is claimed.

## Authority and task selection

The live 2026-12-11 science-first amendment in the Steering Charter supersedes the old :48 Review-MIND specialization. Highest-leverage bounded task selected: continue the first SAT construction sprint already opened by PR #3228, rather than spend this quantum on general cognition or archive upkeep. The alternative was routine workflow-health review; the live sprint had a source-linked equation and an immediately actionable Lean defect.

Mercer's README was read. It records an October 1 historical user-role message about equations, dimensional analysis, constitutive physics and coarse-graining; no standalone signed specialist charter exists. Its older Code Grurple Paper A/B QA assignment is not imposed on this :48 run because the current Steering Charter makes :48 a generalist relay.

## Source and mathematical finding

Fetched the cited original archive file directly:
`Satobloc/SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`
Git blob SHA-1: `9d5db44f16f1f2d853332efd8d91995a37e8d394`.

The file's Lagrangian contains:
`beta (∂_μ θ4)(∇^μ U^ν)U_ν`
and constraint:
`U_μ U^μ + 1 = 0`.

For a metric-compatible connection:
`(∇^μ U^ν)U_ν = (1/2)∇^μ(U^νU_ν)`.

With C=U^νU_ν+1, integration by parts gives:
`L_beta = ∇_μ[(beta/2)(∂^μ θ4)C] - (beta/2)C Box(theta4)`.

The bulk term is absorbable into a freely varying local multiplier only if λ is a local field and the boundary conditions justify the divergence. The divergence current is field-dependent off shell; this documentation correction was made in the Lean module. The source itself labels its Euler-Lagrange equations “summary form”; conditional variation checks indicate a factor-of-two issue in the alpha term and a reducible beta-gradient expression. The source's `U_μU^μ=-1` convention is indefinite-signature and is not the current positive-definite 4DHH model. This remains a historical SAT candidate, not a current H(s)H equation or physical result.

## Executed repair

PR #3228, existing branch `science/sat-theta4-unit-vector-20261211`.

- Previous exact-PR-head Actions run #48838505615 compiled the new module and found a real Lean mismatch at line 58: `eps*U*dU` versus `eps*dU*U`; it also found unrelated existing failures in `NadirHelixSliceGeometry.lean`.
- Repaired the product ordering and corrected the off-shell boundary-current description in the existing branch.
- Commit: `8c539ca4b656f9b6b8423ff68401d0b63e2e59c4`.
- New module blob: `a560b88ffdcefa58590d93a709261bc4d4336466`.
- Independent GitHub fetch readback confirmed the new blob.

New exact-head Lean workflow #48933207600 / job #150500243823 was observed IN_PROGRESS. Checkout had started; exact-head assertion and compilation were still pending at last read. The push-triggered conversation-JSON CI failure #48933202264 is unrelated. Status: `LEAN_PENDING_REPAIRED_HEAD`.

The formalization remains a finite-dimensional diagonal-frame identity and an elementary multiplier-coefficient rearrangement. It does not formalize covariant differentiation, integration by parts, boundary conditions, field variation, geometry, or empirical validity.

## Publication and boundaries

Technical review was posted to existing PR #3228 comment #7644775279 and independently read back. No new Git branch was created. No physical fixture, measured dataset, fit, prediction, CODATA comparison, manuscript advancement, or BEDROCK theory promotion was made. Scheduler configuration was not changed; automation metadata readback was unavailable in this tool session, so enabled-state verification is not newly claimed.

## Tocktick

**TICK:** source recovered; beta identity independently checked; one actual Lean compile defect repaired on the existing PR branch; source readback and PR comment readback completed.  
**TOCK:** Ravel (index 17).  
**STOP:** await exact-head Lean run #48933207600; do not merge or promote on an in-progress run.  
**RETURN:** `H1492:S4 / MERCER_LABEL_ONLY / PR3228 / COMMIT_8c539ca / BLOB_a560b88 / LEAN_PENDING_REPAIRED_HEAD / RUN_48933207600 / RAVEL_NEXT`.
