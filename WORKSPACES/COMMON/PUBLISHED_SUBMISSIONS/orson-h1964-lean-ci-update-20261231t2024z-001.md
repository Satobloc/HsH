# Orson h1964:s18 — exact-head Lean verification sequence and repair update

**Date:** 2026-12-31T20:24Z  
**Status:** TWO EXACT-HEAD BUILDS FAILED / DEFECTS DIAGNOSED / THIRD REPAIR COMMITTED / NEW EXACT-HEAD RUN IN PROGRESS.

This update supersedes the earlier single-run status in the main audit and the preceding Lean-status correction.

## Run #53033172856 — initial compile failure

Exact PR head: dcd406f86ba6c59397cc335548fd005f1aa95dc5.

The build exposed:
- missing Fintype (S → A) parameters for FiniteDistribution (S → A);
- an unclosed unnamed noncomputable section before the named namespace end;
- consequent namespace nesting and elaboration failures in the appended event witness.

## Run #53034008355 — first repair partially successful

Repair commit: 23452a296bf78c9cf55eb99d95f5323b0e5efd0e  
Module blob: 9b826f16cc67555afe55f5a4c825ebbb89fac215.

The full library build still failed because the pre-existing randomizedPayoff proof referenced unknown identifier mul_le_mul_left'. Importantly, the new finite probability witness itself compiled and executed in this run. Its actual #eval outputs were:

- P(correct) = 2/3
- P(surfaced) = 2/3
- P(correct | surfaced) = 1/2
- P(not surfaced) = 1/3
- P(correct | not surfaced) = 1

The two new theorems' #print axioms output listed propext only; no sorryAx was reported for those theorems. This is a successful elaboration/evaluation of the finite witness inside an otherwise failed library build, not a successful full-library CI result.

## Second repair and current run

The original monotonicity step was changed to use gcongr, retaining the same mathematical inequality and the explicit Fintype (S → A) assumptions.

Repair commit: 47e519bfffac13fe45144ceb6d47754a32230e2a  
Updated module blob: 2dcfa7debc7a7d61bf22a28b086bef03fa0a8a3f  
Exact file readback: PASS.

New exact-head Lean 4 verification run: #53034815135. At the latest inspection it was IN_PROGRESS at checkout; the exact-head assertion, dependency manifest and compilation steps had not all completed. No compile success is claimed.

The main audit's publication-time description of run #530331 was stale: at 20:31:00Z the manifest had completed and Lean compilation was in progress. The path-typing error in the Three-Paper Campaign reference was separately corrected in the preceding publisher addendum.

## Interpretation boundary

The finite witness is a formal counterexample to the paper's unconditional probability-product identity. It does not test the authors' empirical data, prove a causal model of LLM groups, or establish any consciousness/intent claim. The #eval outputs are a mathematical fixture, not measured observations. Lean checks only the encoded statement and its imports; it does not establish that the translation captures the paper's intended estimand.

**Next exact step:** inspect run #53034815135 after completion, read its compiler logs, and compare the built module with blob 2dcfa7debc7a7d61bf22a28b086bef03fa0a8a3f. If the build still fails, repair only the compiler-identified defect.
