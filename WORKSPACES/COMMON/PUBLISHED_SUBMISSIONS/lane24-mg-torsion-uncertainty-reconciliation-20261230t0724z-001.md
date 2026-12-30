# Metrology addendum — milligram torsion-balance uncertainty reconciliation

**Source:** An et al., *Nature Communications* 17, 11425 (published 7 October 2026), DOI [10.1038/s41467-026-78187-4](https://doi.org/10.1038/s41467-026-78187-4). This addendum amends the existing finite-body geometry audit; it is not a new experiment report.

## A. Published force-uncertainty figures do not reconcile exactly

At the closest separation, the paper reports a measured torque of 11.16 aNm and an effective force arm of 23.694(3) mm. Table 1 gives a total 1σ torque uncertainty of 0.59 aNm and explicitly says this corresponds to 25 aN (1σ), 50 aN (2σ).

Direct conversion gives:

    0.59 aNm / 23.694 mm = 24.9008 aN (1σ).

The paragraph used to infer G instead reports F_exp = (471 ± 23) aN (1σ). The central force is consistent with the torque/arm conversion:

    11.16 aNm / 23.694 mm = 471.0 aN.

But the uncertainty is not identical: 23 aN is 7.6% below 24.90 aN. Doubling 23 gives 46 aN, whereas the table and abstract state 50 aN at 2σ. The difference may reflect a distinct aggregation or rounding convention, but the article does not explain it in the displayed text. Treat this as an unresolved internal uncertainty-reporting discrepancy, not evidence that the measurement is wrong.

## B. Consequence for the quoted G uncertainty

Using the paper's stated inputs F = 471 ± 23 aN and M = (7.06 ± 0.16) × 10^-6 kg² m^-2, independent-error propagation gives 5.38% relative uncertainty, consistent with the paper's 5.3%.

If instead the table-derived force uncertainty 24.90 aN is used, with the same geometric-factor uncertainty and the same independence assumption, the propagated relative uncertainty is 5.75%.

This is a sensitivity comparison, not a replacement result: the covariance and aggregation convention connecting Table 1 to the quoted F_exp and G estimate are not supplied in sufficient detail here.

## C. Density covariance deserves explicit treatment

Table 1 footnote c says the same average silicon density, (2313.5 ± 11.9) kg m^-3, was determined from multiple samples cut from the same wafer used for both the pendulum and source masses. The listed test-mass density contribution (0.06 aNm) and source-mass density contribution (0.01 aNm) therefore derive from a shared measured density input, not obviously independent inputs.

The table does not display the covariance treatment for these two sensitivity contributions. If they are fully positively correlated, their combined contribution is 0.07 aNm rather than sqrt(0.06² + 0.01²) = 0.0608 aNm. The resulting change to the rounded 0.26 aNm Newtonian subtotal is small, but the shared-input covariance should be explicit in a faithful uncertainty reconstruction.

## D. What is still missing

The authors state that raw data and custom acquisition/analysis code are available from the corresponding author upon request. They were not obtained for this audit. No raw-series reanalysis, independent finite-volume integral, covariance reconstruction, or new physical prediction is claimed.

**Status:** source-internal uncertainty reconciliation identified; clarification/data request remains open. No change to the published central G value, no CODATA acceptance claim, and no H(s)H theory promotion.
