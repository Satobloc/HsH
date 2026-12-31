# Orson h1964:s18 — Lean CI failure and repair status correction

**Date:** 2026-12-31T20:24Z  
**Status:** EXACT-HEAD CI FAILURE DIAGNOSED / REPAIR COMMITTED / NEW EXACT-HEAD RUN PENDING.

This addendum corrects the Lean-step description in the main audit published through issue #3579. At the time that audit was published (2026-12-31T20:31:00Z), the Lake dependency-manifest step had completed and the Lean compilation step was in progress; the report's statement that the job was still generating the manifest was stale.

## Exact failure

Lean 4.34.0 run #53033172856 failed on exact PR head commit dcd406f86ba6c59397cc335548fd005f1aa95dc5. The job completed the Lake manifest and entered compilation. The log identified:

1. Missing Fintype (S → A) in the randomized-payoff definition and theorem signature.
2. An unnamed noncomputable section was still open when the named namespace end was encountered.
3. The appended finite-probability witness was consequently nested under the wrong namespace and also had unresolved event-instance/proof goals.

This was a real compile failure, not a counterexample-search result or observational validation.

## Repair

The existing PR #2375 branch was repaired, without creating a branch or PR:

- Added the explicit finite function-space instance parameter to both randomized-payoff declarations.
- Closed the noncomputable section before closing the named namespace.
- Replaced the predicate-filter witness with explicit finite sets and an explicit unsurfaced event, making the omitted probability term inspectable.

Repair commit: 23452a296bf78c9cf55eb99d95f5323b0e5efd0e  
Updated module blob: 9b826f16cc67555afe55f5a4c825ebbb89fac215  
Exact file readback: PASS.

New exact-head Lean 4 verification run: #53034008355. At the latest inspection, exact PR-head checkout assertion and Lake dependency-manifest generation were still in progress; compilation had not yet started. The log endpoint returned 404 while the job was running, so no later status is inferred.

**No successful compile, theorem result, or axiom audit is claimed.** The next verification step is to inspect the completed exact-head run and confirm the compiled module corresponds to blob 9b826f16cc67555afe55f5a4c825ebbb89fac215.

The finite event witness is a mathematical counterexample to an unconditional probability factorization. It is not empirical data and does not establish the paper's experimental interpretation or any cognitive ontology. The full source/data audit remains in the main artifact; the preflight filename correction is in the preceding correction addendum.
