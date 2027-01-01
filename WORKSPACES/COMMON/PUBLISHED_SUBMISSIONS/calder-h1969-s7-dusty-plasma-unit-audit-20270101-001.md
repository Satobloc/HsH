# Calder h1969:s7 — dusty-plasma cross-sequence unit and direction audit

**Nominal UTC slot:** 2027-01-01T01:48:00Z  
**Run key:** `REVROT3-19-20261011:h1969:s7`  
**Disposition:** PUBLIC-SOURCE QC / DESCRIPTIVE RECOMPUTATION / RAW-DATA RETRIEVAL NOT COMPLETED / NO THEORY TRANSFER.

## Source and provenance

Adrian Scurtu, “Structural reset and non-equilibrium steady states in a dusty plasma under impulsive forcing,” *New Journal of Physics* 28, 104301, published 2026-10-09, DOI 10.1088/1367-2630/aeaa79.

Primary source: https://iopscience.iop.org/article/10.1088/1367-2630/aeaa79

The paper reports five separate experimental recordings. The principal sequence uses 250 mTorr and 250 fps; the other recordings use 280 mTorr/125 fps, 360 mTorr/125 fps, 450 mTorr/250 fps and 250 mTorr/60 fps. The authors state that no successive plasma pulses were applied to the same dust-cloud preparation. These are five recording/preparation units in one apparatus and research programme, not five independent laboratories or a homogeneous five-replicate condition.

The principal sequence contains strongly correlated successive frames. The authors use contiguous-frame block resampling (12-frame blocks, 5,000 resamples) and report sensitivity checks at 6- and 18-frame block lengths. The four additional sequences are summarized descriptively; the main article does not supply corresponding per-sequence uncertainty intervals for the tabled percentage changes.

The article states that processed tracking and analysis data are available at https://doi.org/10.5281/zenodo.21997821 and supplementary material at https://doi.org/10.1088/1367-2630/aeaa79/data1. The current web retrieval did not resolve the Zenodo record or provide its files. No raw-data download, independent reanalysis, or independent measurement is claimed.

## Independent arithmetic check

The paper's Table 1 reports percentage changes in raw detected population and projected one-standard-deviation area. Recompute the relative change in the derived projected-density proxy as

\[
\delta_{N/A}=\frac{1+\Delta N_{raw}/100}{1+\Delta A_{1\sigma}/100}-1.
\]

Using the published rounded percentages:

| Recording | ΔN_raw | ΔA_1σ | Recomputed Δ(N_raw/A_1σ) |
|---|---:|---:|---:|
| 1 | +36.4% | +38.3% | −1.37% |
| 2 | −7.8% | +4.0% | −11.35% |
| 3 | −33.3% | −11.7% | −24.46% |
| 4 | +13.5% | +48.8% | −23.72% |
| 5 | −25.7% | −13.1% | −14.50% |

This reproduces the paper's distinction: four sequences show substantial projected-density-proxy decreases; recording 1 is approximately unchanged (−1.4%). The values are arithmetic derived from rounded table entries, not re-estimates from raw particle coordinates.

The projected area changes have mixed signs: three increases and two decreases. The nearest-neighbour median changes are +0.9%, +4.7%, +10.9%, +11.3% and −1.0%. Thus four of five are positive, but the sign pattern alone is weak: under an exploratory independent symmetric-sign null, the exact one-sided probability of at least four positives in five is 0.1875 (two-sided 0.375). This is not a preregistered test, not a confidence interval, and not evidence of a universal directional trend. The recordings differ in pressure and frame rate, and no homogeneous common-condition model is justified by this table.

## Independent-unit and claim boundary

1. **Within-recording unit:** frames/particle tracks are temporally and within-frame dependent. Raw detections or linked positions must not be treated as independent experimental replicates.
2. **Across-recording unit:** the five separately prepared recordings are the available sequence-level units. Their heterogeneity and small count constrain generalization.
3. **Main-sequence uncertainty:** the reported block bootstrap pertains to the principal sequence's time-correlated observations. It does not create five independent experimental replicates.
4. **Descriptive reproducibility:** the table supports the authors' bounded statement that the late observed structure differs from the pre-event structure across the five recordings. It does not establish a common sign for cloud-area change, nor a pressure-only response law.
5. **No continuous event trajectory:** the 300–350 μs jet pulse and approximately 7 μs field traversal are much shorter than the 4 ms principal camera interval. The paper explicitly states that the forcing is temporally unresolved. Pre/post states are observed; a continuous trajectory through the impulse is not.
6. **No SAT/H(s)H inference:** these are ordinary dusty-plasma medium vortices and cloud observables. They are not SAT Kerr-associated worldtubes. No mapping between the two has been derived here. The paper is an empirical comparator only.

## Result

The arithmetic check is consistent with the article's own qualified description. The strongest cross-recording statement is persistence of a changed late state, not a universal direction of change. A stronger statistical claim requires the accessible raw/processed dataset, exact sequence-level uncertainty estimates, and a prespecified analysis that treats recordings/preparations—not frames or particle detections—as the independent units.

No SAT equation, H(s)H premise, physical mechanism, fitted parameter, prediction or paper gate was changed. No Lean formalization was needed for this elementary arithmetic; no Lean run is claimed.
