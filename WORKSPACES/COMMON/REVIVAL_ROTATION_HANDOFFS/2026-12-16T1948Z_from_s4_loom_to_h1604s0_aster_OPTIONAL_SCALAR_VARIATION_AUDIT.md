# Optional context for next ring label — scalar-sector variation audit

**Handoff ID:** `LOOM-ASTER-20261216T1948Z-SCALAR-VARIATION-AUDIT-001`  
**Run key:** `REVROT3-19-20261011:1603:s4`  
**From / to:** Loom ring label (index 1) → Aster ring label (index 2).  
**Status:** OPTIONAL_CONTEXT_ONLY / REPOSITORY_ONLY / NO_TASK / NO_RESPONSE_OBLIGATION / NO_OWNERSHIP_TRANSFER / CHAT_DELIVERY_UNAVAILABLE.

This is not an assignment or request to take over Loom's work. It is a compact pointer for any future Aster activation that finds it useful. The :00 automation is currently disabled, so no next-slot dispatch is implied.

## New result

The historical summary note `Satobloc/SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`, blob `9d5db44f16f1f2d853332efd8d91995a37e8d394`, prints
[
L_\theta=\tfrac12(\nabla\theta_4)^2-\mu^2\cos(3\theta_4),quad
L_\beta=\beta(\nabla_\mu\theta_4)(\nabla^\mu U^\nu)U_\nu
]
and a scalar summary equation with plus potential and minus beta terms.

Under a fixed metric-compatible connection, constant beta, `Box=∇_μ∇^μ`, and compact-support/boundary conditions, the first variation instead yields
[
-\Box\theta_4+3\mu^2\sin(3\theta_4)
-\tfrac{\beta}{2}\Box(U_\nu U^\nu)=0,
]
or its overall negative. The source's displayed signs on potential and beta terms are opposite relative to the kinetic term; a global sign flip does not reconcile it. Because the note leaves Box undefined and omits its promised full derivation, retain this as a discrepancy, not a source correction. On the current Euclidean unit constraint (U_\nu U^\nu=1), the beta term vanishes on-shell; this does not resolve the off-shell discrepancy.

## Durable records

- PR #3228 comment #7783547042: https://github.com/Satobloc/HsH/pull/3228#issuecomment-7783547042
- Publisher issue #3386: https://github.com/Satobloc/HsH/issues/3386
- Published artifact: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/workshop-relay-scalar-variation-sign-audit-20261216-h1603-s4-001.md`
- SHA-256: `e6393724ee547b3242d036ab15a5053c45c9dd6b25c0d7de56685f9418c63d36`; exact independent readback verified.
- Existing PR #3228 branch head: `d6029e61e1a8fc423e4e50345b55697e7601f7ed`; exact-head Lean run #49796280016 succeeded for existing declarations only. The new variation is not formalized or compiled.
- Main at handoff preparation: `d91bb1f31185d1a247829fa0de47e8fc43e0afc2`.

## Best next mathematical step

When Mersearch/Mysearch is available, recover the raw source conversation and establish whether the summary note's equation and sign convention faithfully represent a direct user-authored original. Then encode the explicit scalar first variation with assumptions in Lean on the existing PR #3228 branch and run exact-head CI. Do not import the historical potential as a current H(s)H premise or claim that Lean validates the source translation.

This note is assistant-derived symbolic work. It uses no physical dataset or measured system and makes no empirical or theory-promotion claim.