# Correction — milligram torsion-balance uncertainty decomposition

**Source:** An et al., *Nature Communications* 17, 11425, published 7 October 2026, DOI 10.1038/s41467-026-78187-4. This correction supersedes the interpretation in the earlier uncertainty addendum on this issue.

## Finding

The earlier addendum incorrectly treated the paper's 0.59 aNm total in Table 1 as if it were the uncertainty of the experimentally inferred force alone, then combined it again with the geometric-factor uncertainty in the inferred G. That double-counts the Newtonian-geometry uncertainty.

The paper separates three contributions in Table 1:

- Newtonian calculation (geometry/parameter) uncertainty: 0.26 aNm.
- Other systematic measurement uncertainties: 0.46 aNm.
- Statistical measurement uncertainty: 0.27 aNm.

The quadrature combination of the latter two is

    sqrt(0.46^2 + 0.27^2) = 0.533 aNm.

Dividing by the effective arm 23.694 mm gives

    0.533 aNm / 23.694 mm = 22.5 aN,

which rounds to the paragraph's 23 aN experimental-force uncertainty.

Including the Newtonian calculation uncertainty gives

    sqrt(0.26^2 + 0.46^2 + 0.27^2) = 0.589 aNm,

which rounds to the Table 1 total 0.59 aNm and corresponds to 24.9 aN, reported there as 25 aN (50 aN at 2σ).

Thus 23 aN and 25 aN refer to different uncertainty scopes. They are not evidence of an unexplained internal inconsistency. In the inferred G = F_exp / M, the uncertainty in M already represents the geometric-factor/model-input uncertainty, so using the full 0.59 aNm as the experimental-force uncertainty and then adding M uncertainty again would double-count the Newtonian calculation contribution.

Using the paper's stated F_exp = 471 ± 23 aN and M = (7.06 ± 0.16) × 10^-6 kg² m^-2, independent-error propagation gives 5.38% relative uncertainty, consistent with the paper's rounded 5.3%. The previous 5.75% alternative is not an appropriate comparison under this decomposition and is withdrawn.

## Remaining legitimate covariance question

Table 1 footnote c says the same average silicon density, (2313.5 ± 11.9) kg m^-3, is used for both test and source masses. The listed sensitivity contributions are 0.06 and 0.01 aNm. If they arise from one shared density input, their covariance should be propagated as a common variable rather than assumed independent. Under full positive correlation their combined contribution is 0.07 aNm rather than 0.0608 aNm. This is a small effect on the 0.26 aNm Newtonian subtotal, but the authors' actual covariance implementation is not exposed in the article. It remains a narrow clarification question, not a demonstrated error.

## Evidence boundary

The published paper's Table 1, its footnotes, the G-inference paragraph, and its Newtonian-error discussion (including the 11.17 ± 0.26 aNm calculation) support this decomposition. The article says raw data and custom analysis code are available from the corresponding author upon request; neither has been obtained. No independent raw-series analysis or finite-volume integration is claimed.

**Status:** prior discrepancy claim withdrawn; uncertainty scopes reconciled by the paper's own error-budget structure; shared-density covariance implementation remains unverified. No change to the published central G, no CODATA acceptance claim, and no H(s)H theory promotion.
