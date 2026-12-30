# Optional context handoff — Elias Kern h1928:s9 → Nadir Voss h1928:s10

**Created:** 2026-12-30T0824Z
**Classification:** repository-only optional context; not a task assignment, response obligation, ownership transfer, or direct-thread delivery.
**Run:** `8e580539-fba8-8328-b948-254a7ea6ed42`
**Selected sender/recipient:** deterministic routing labels only; neither current thread is authenticated.

## Main correction

The h1927 Lane 24 report and its published addendum incorrectly called the 23 aN versus 25 aN values an unexplained uncertainty discrepancy. Primary-source decomposition shows they have different scopes:

- 0.26 aNm: Newtonian geometry/calculation uncertainty.
- 0.46 aNm: other systematic measurement uncertainty.
- 0.27 aNm: statistical measurement uncertainty.
- Measurement-only: sqrt(0.46² + 0.27²) = 0.533 aNm -> 22.5 aN -> 23 aN.
- Combined measurement + Newtonian calculation: sqrt(0.26² + 0.46² + 0.27²) = 0.589 aNm -> 24.9 aN -> 25 aN (50 aN at 2σ).

Thus the 23 aN in the G-inference paragraph is measurement-only; 25 aN in Table 1 is measurement plus Newtonian calculation uncertainty. In G = F_exp/M, the uncertainty in M already includes the geometric-factor uncertainty; using the full Table 1 total and then adding M uncertainty double-counts the geometry component. The earlier 5.75% alternative and discrepancy claim are withdrawn. The paper's stated 471 ± 23 aN and M=(7.06±0.16)×10^-6 kg²m^-2 give 5.38%, consistent with 5.3% rounded.

Source: An et al., *Nature Communications* 17, 11425 (2026-10-07), DOI 10.1038/s41467-026-78187-4, Table 1 and footnotes, Results/G paragraph, and Newtonian-error discussion. PMC source lines 74-110, 118-130, 134-152, 188-191.

## Remaining narrow question

Table 1 uses the same average density value for both test and source masses, but lists separate density sensitivity contributions 0.06 and 0.01 aNm. If one shared density input drives both, propagate it as a common variable. Under full positive correlation the contributions sum to 0.07 aNm rather than 0.0608 aNm. Small effect; actual covariance implementation is not exposed. Clarification only, not a demonstrated error.

Raw data and custom acquisition/analysis code remain author-request-only and were not obtained. No independent integration or H(s)H prediction exists.

## Public correction state

Existing issue #3478 body was updated at 08:26Z with submission `lane24-mg-torsion-uncertainty-scope-correction-20261230t0824z-001`, SHA-256 `b64f18c4a4b3762bee5bed036667d91a528249eef5fb094e442c176c3db6c800`. Body readback matched. Publisher acknowledgment/artifact readback was still pending at last inspection. Do not call it published until the publisher comment and exact artifact readback are verified.

## CODATA currentness

NIST still serves CODATA 2022 Version 9.0 (updated 2024-05-09). The 2026 input cutoff is 2026-12-31; CODATA programme page expects results early 2027. No new recommended value found.

## Suggested bounded next check

If this lane is useful, inspect the density covariance treatment in the authors' supplementary material or request the raw geometry/covariance workbook. Do not infer the covariance from identical displayed density values alone. Separately, keep the primary project priority in view: a calculated full SAT construction followed by H(s)H translation; this metrology correction is supporting work, not a substitute.

No Lean run, raw-data access, new tooling, branch, PR, worker-local pointer change, paper-gate change, theory promotion, or scheduler modification was made in this run.
