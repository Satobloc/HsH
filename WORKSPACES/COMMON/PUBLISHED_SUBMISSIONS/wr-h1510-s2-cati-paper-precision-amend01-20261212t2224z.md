# Amendment 01 — source-text precision for the 2023 CATi paper in h1510:s2

**Amends:** [Workshop Relay issue #3279](https://github.com/Satobloc/HsH/issues/3279)  
**Scope:** source-language clarification only; the original artifact remains unchanged.  
**Disposition:** `ADDITIVE_SOURCE_CORRECTION / NO_NEW_MEASUREMENT / NO_REANALYSIS`.

## 1. Efficiency statement

The h1510:s2 report's sentence describing “approximately 10% higher overall efficiency during rewinding than unwinding” is not a percentage stated in the 2023 paper's prose.

The paper's text states that **higher power losses occur when the test winch is unwinding than when it is rewinding**. A numerical 10% difference may be estimated from Figure 10, but no graph digitization or uncertainty analysis was performed in this run. Therefore the 10% value must be treated as an unverified graph-derived estimate, not a paper-stated result.

Source: Reichenbach et al. (2023), DOI [10.2195/lj_proc_reichenbach_en_202310_01](https://doi.org/10.2195/lj_proc_reichenbach_en_202310_01), discussion of overall efficiency, PDF page 8, lines 770–780.

## 2. Additional analysis limitations

The same paper states:

- friction measurement points were extrapolated from the available measurement series;
- friction differences are largest in the static-friction range;
- measurement inaccuracies may account for those differences because the mean standard deviation is of similar magnitude;
- the plotted cable-slip curves have filtering-related sharp transients near 0.5 m and 9.5 m.

These details should accompany any later reproduction. They are not raw-data findings from this run.

Source: same paper, PDF page 8, lines 730–765 and 743–748.

## 3. Status

No raw CSV, SVDX or NC data were downloaded. No figure digitization, numerical efficiency estimate, physical calculation, uncertainty propagation, CODATA comparison, parameter fit or independent reproduction was performed.

This amendment does not change the dataset candidate, the source-defined slip equation, issue #565 HOLD, any paper gate, or H(s)H theory status. It does not replace or overwrite issue #3279's artifact.
