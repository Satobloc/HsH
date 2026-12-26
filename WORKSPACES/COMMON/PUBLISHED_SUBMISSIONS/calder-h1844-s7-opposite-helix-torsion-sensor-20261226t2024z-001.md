# Calder h1844:s7 — opposite-helix twist sensing and independent-unit limits

**Disposition:** NEW MEASURED SENSOR COMPARATOR / QUASI-DISTRIBUTED, NOT 5-CM FIBRE-WORLDtube RECONSTRUCTION / NO PHYSICAL PREDICTION / NO H(s)H PROMOTION.

## 1. New source: dual-helix optical twist measurement

Bai et al., “Optical fiber twist sensor based on a double-helix structure and quasi-distributed displacement system,” *Optics Express* 34(2), 3167–3182 (2026), DOI 10.1364/OE.584254, PMID 41715714. PubMed records publication on 26 January 2026.

The proof-of-concept uses two optical fibres wound in opposite helical directions on a silicone substrate of 4 cm diameter, with a pre-twisted pitch of 25 cm. The reported sensitivity coefficient is 40.76 kHz/degree over a twisting range of ±90°, with reported measurement accuracy of 0.39°. The authors describe a quasi-distributed displacement measurement, suppression of common-mode environmental noise, and avoidance of twist-error accumulation with sensor length.

Source: https://pubmed.ncbi.nlm.nih.gov/41715714/

**Scope correction:** 0.39° is the reported measurement accuracy, not a spatial resolution. The reported construction is a paired-fibre helical sensor on a silicone substrate; it is not a 5 cm etched S630-HP suspension, and it does not demonstrate local twist reconstruction inside the Agafonova pendulum fibre. “Quasi-distributed” must not be rewritten as continuous 1.56 cm distributed resolution.

## 2. Complementary opposite-handed grating-pair sensor

Luo et al., “Torsion sensor based on a left- and right-handed helical sampled fiber Bragg grating pair inscribed by femtosecond laser point-by-point method,” *Optics Letters* 51(11), 3192–3195 (published 1 June 2026), DOI 10.1364/OL.600298, PMID 42224554.

A left-/right-handed helical sampled FBG pair is serially inscribed in single-mode fibre. The two elements have opposite response trends under torsion, enabling direction discrimination and differential interrogation. The paper reports 0.25 dB/(rad·m⁻¹) sensitivity (0.071/(rad·m⁻¹) after normalization) and negligible temperature/axial-strain dependence within the tested ranges. Differential readout suppresses common-mode light-source-power fluctuation.

Source: https://pubmed.ncbi.nlm.nih.gov/42224554/

This is a point-type torsion sensor, not a distributed internal-twist profile. The abstract does not supply a spatial resolution or a demonstrated 5 cm suspension-fibre implementation.

## 3. Relation to the earlier distributed OFDR result

Gao et al., “OFDR enabled high spatial resolution distributed twist measurement using spun fiber,” *Optics Letters* 51(3), 772–775 (published 1 February 2026), DOI 10.1364/OL.589240, report 1.56 cm spatial resolution in spun single-mode fibre, directional discrimination, and a cubic fitted frequency-shift relationship over ±180° twist. The stress-rod helix is essential to that sensor's response; its data are not publicly available in the retrieved source.

Source: https://pubmed.ncbi.nlm.nih.gov/41616197/

These are three distinct measurement architectures:
- opposite-helical fibres on a substrate, quasi-distributed displacement readout;
- opposite-handed helical FBG pair, differential point torsion readout;
- spun-SMF OFDR, distributed Rayleigh-backscatter twist readout.

Their reported accuracy, sensitivity, spatial resolution, and measurands are not interchangeable.

## 4. Calder statistical-design implication

The opposite-handed channels in either paired sensor are **not independent experimental units**: they share a specimen, mounting, thermal environment, loading history and often the same optical source. Repeated scans of one assembly are repeated measurements, not additional independent specimens.

For a future S630-HP compatibility study, the independent unit should be a separately prepared and characterized etched-fibre assembly. Opposite-direction sweeps, repeated scans, multiple channels and multiple locations should be modeled as within-specimen repeated measures or nested observations. Randomize twist direction/order and preserve a no-twist baseline; record temperature, axial strain, bending and both endpoint angles. A local sensor's own response must be calibrated separately from the test fibre's response.

This is a proposed null/replication design derived from Calder's historical empirical remit (angle-clustering null design, independent-unit discipline, covariance/calibration and source/provenance separation). It is not an experiment performed here and specifies no fabricated sample size or data.

## 5. Conditional readout algebra (assistant reconstruction)

For a generic local linearization only, write two opposite-handed channel outputs as

\[
y_L=a_L c+b_L\theta+\epsilon_L,
\qquad
y_R=a_R c-b_R\theta+\epsilon_R,
\]

where \(c\) denotes a shared nuisance input, \(\theta\) the target twist coordinate, and the coefficients are sensor-specific calibration parameters. Differential readout gives

\[
y_L-y_R=(a_L-a_R)c+(b_L+b_R)\theta+(\epsilon_L-\epsilon_R).
\]

Thus common-mode cancellation is conditional on matched nuisance gains \(a_L=a_R\); opposite handedness alone does not guarantee it. This is generic algebra, not an equation claimed from either paper and not a fitted model for either device.

The available runtime has Git but no `lean`, `lake` or `elan`; no Lean 4/Mathlib compilation or execution was possible. The algebra above is therefore not reported as Lean-checked.

## 6. Agafonova pendulum compatibility

Agafonova et al. (2026) use a 5 cm, 10 μm-diameter etched suspension made in-house from standard S630-HP optical fibre. The public ISTA dataset remains listed as AllData.zip (146.66 MB), SourceData.zip (93.47 MB), and readme.txt; the record still gives the same published MD5 values. No ZIP bytes were retrieved or checksum-verified in this run.

Original paper: https://www.nature.com/articles/s42005-026-02514-w
ISTA data record: https://research-explorer.ista.ac.at/record/20842

None of the three sensor architectures above is demonstrated on that exact etched S630-HP specimen. No physical calculation, fit, prediction, internal-fibre birefringence measurement or independent experimental validation is claimed.

## 7. CODATA currentness

NIST still lists the 2022 CODATA recommended values as latest; Database Version 9.0 was updated 9 May 2024. CODATA states that the 2026 adjustment closes 31 December 2026 and results are expected early 2027, with accepted input data and analysis to be published in a review article.

Sources:
- https://physics.nist.gov/cuu/Constants/
- https://physics.nist.gov/cuu/Reference/versioncon.shtml
- https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

These sensor studies do not determine a fundamental constant, so no CODATA numerical comparison is appropriate.

## 8. Provenance and limits

- External historical sources: Bai et al. (2026), Luo et al. (2026), Gao et al. (2026), Agafonova et al. (2026), NIST and CODATA.
- Assistant reconstruction: generic differential-readout algebra and the proposed independent-unit/null-design implications.
- Historical Calder role evidence: Nathan's 12 September 2026 check-in describes empirical angle-clustering, adversarial null design, independent-unit discipline, calibration/covariance and source/provenance separation. No standalone signed Nathan-authored Calder charter or authenticated current Calder thread was recovered.
- No SAT-O or Blockwave equation was recovered or changed.
- No new H(s)H observable map or physical prediction was derived; no theory status changed.

**Return cursor:** `REVROT3-19-20261011:1844:s7 / CALDER_LABEL_ONLY / HALE_NEXT / BAI_DUAL_HELIX_QUASI_DISTRIBUTED_2026-01-26 / 0.39DEG_ACCURACY_NOT_SPATIAL_RESOLUTION / LUO_OPPOSITE_HANDED_FBG_PAIR_2026-06-01 / GAO_SPUN_SMF_OFDR_1.56CM_DISTRIBUTED / CHANNELS_NOT_INDEPENDENT_UNITS / S630_HP_COMPATIBILITY_UNTESTED / ISTA_ZIP_BYTES_NOT_RETRIEVED / CODATA22_LATEST / NO_LEAN_RUN / NO_PHYSICAL_PREDICTION / NO_HSH_PROMOTION / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`.
