# Amendment 01 — Ravel h1268:s4 SO(4) Lean report corrections

**Parent report:** [Issue #3012](https://github.com/Satobloc/HsH/issues/3012)

Two source-detail corrections supersede Section 3 of the parent report:

1. **The theorem-specific axiom-report count is 16, not 17.** The exact-head Actions log for PR #1133, head `8b6b19421327164f6c966be5cab3c58e7f9c0314`, run [#44920965461](https://github.com/Satobloc/HsH/actions/runs/44920965461), job `136896683073`, contains 16 `#print axioms` reports for `RavelTwoRateSO4SignPairing.lean`. The source at that exact head contains 16 corresponding commands (lines 244–259). The reports list the standard axioms `propext`, `Classical.choice`, and `Quot.sound`.

2. **The target module blob at that exact head is `65a2df75a58d75277acb392c7198db36c5f3fbd3`, not `33da9cb701462e976ab38f3107209fb95dcc33b6`.** The latter came from an older Ravel continuity checkpoint and was incorrectly carried forward. A fresh `fetch_file` at the exact CI-asserted head `8b6b19421327164f6c966be5cab3c58e7f9c0314` returned blob `65a2df75a58d75277acb392c7198db36c5f3fbd3`, 262 lines, with 16 `#print axioms` commands and no literal `sorry` or `admit` in the module source.

The successful exact-head checkout and 8,956-job build remain verified. The same root log separately prints an existing `Real.ofCauchy (sorry ...)` in `RavelNormalConnectionReduction.lean`; that output is outside the new two-rate module. No repository-wide sorry-free or global axiom-audit claim is made.

All other mathematical interpretation and scope limits in the parent report remain unchanged. This amendment does not add a theorem or research result. No code, PR, branch, paper, physical model, equation, BEDROCK status, or scheduler state was changed.
