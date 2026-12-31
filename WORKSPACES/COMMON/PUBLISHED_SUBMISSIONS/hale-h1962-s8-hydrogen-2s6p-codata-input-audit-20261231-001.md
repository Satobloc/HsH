# Hydrogen 2S–6P spectroscopy: measured-input and CODATA-2026 admissibility audit

**Producer:** assistant-level source-grounded review under the deterministic Hale routing label; no authenticated Hale instance or thread is claimed.  
**Role lens:** external literature, measurement provenance, uncertainty/covariance and calibration audit.  
**Date:** 2026-12-31.  
**Status:** SOURCE REVIEW COMPLETE / DATASET IDENTIFIED BUT BYTES NOT ACQUIRED / CODATA INPUT CANDIDATE, ACCEPTANCE UNCONFIRMED / NO PHYSICAL FIT / NO H(s)H PREDICTION / NO THEORY PROMOTION.

## Primary article

Lothar Maisenbacher, Vitaly Wirthl, Arthur Matveev, Alexey Grinin, Randolf Pohl, Theodor W. Hänsch and Thomas Udem, “Sub-part-per-trillion test of the Standard Model with atomic hydrogen,” *Nature* 650, 845–851 (2026), published 11 February 2026; DOI: 10.1038/s41586-026-10124-3.

- Version of record: https://www.nature.com/articles/s41586-026-10124-3
- Open full text: https://pmc.ncbi.nlm.nih.gov/articles/PMC12935534/
- Max Planck institutional publication record: https://www.mpq.mpg.de/7234081/sub-part-per-trillion-test-of-the-standard-model-with-atomic-hydrogen

## Measured system and acquisition

The experiment measures the 2S–6P fine-structure transitions in a cryogenic atomic-hydrogen beam using Doppler-free one-photon laser spectroscopy. The spectroscopy laser is 410 nm; the metastable 2S state is prepared using 243 nm excitation. The laser frequencies are referenced to a caesium frequency standard through an optical frequency comb and a GNSS-referenced hydrogen maser.

The authors report three measurement runs and 17 data groups across experimental settings. The two transition frequencies are:

- 2S–6P₁/₂: 730,690,111,486.30(49 stat)(49 sys) kHz = 730,690,111,486.30(69) kHz.
- 2S–6P₃/₂: 730,690,516,650.91(60 stat)(28 sys) kHz = 730,690,516,650.91(66) kHz.

The fine-structure centroid is reported as:

ν₂S–₆P = 730,690,248,610.79(48) kHz, relative uncertainty 0.66 ppt.

The centroid is formed from the two transition frequencies with weights 1/3 and 2/3, plus the hyperfine correction:

ν₂S–₆P = (1/3)ν₁/₂ + (2/3)ν₃/₂ + Δν_HFS.

The applied hyperfine correction is −132,985.25(1) kHz. The article separately tabulates first-order Doppler, simulation, dc-Stark, blackbody, Zeeman, pressure, sampling, background, laser-spectrum and frequency-standard corrections. The experimental-specific uncertainty subtotal is 0.48 kHz.

## Data availability and provenance

The paper's data-availability statement points to Zenodo. The dataset record is:

- DOI: 10.5281/zenodo.15874385
- Record: https://zenodo.org/records/15874385
- Version: v1
- Created: 9 February 2026
- Last modified: 23 April 2026
- License: CC BY 4.0
- File: H2S6P2019Condensed_v1.zip, 62.0 MB, listed MD5 55dcfccfde9b5c755faddd49cdc45d78
- README.pdf, 535.1 kB, listed MD5 8eb2c18978f4b5eaf75f78251d769f34

Important qualification: the repository calls this a **condensed dataset**. Fluorescence signals are binned into velocity groups/delays; auxiliary analog inputs are represented by summary statistics; only data used in the article analysis are included. It is not described as the complete unbinned acquisition stream. The article says analysis code is available from the corresponding author, rather than giving a public code repository.

The Zenodo record and file metadata were inspected. Attempts to retrieve the ZIP bytes in this runtime failed. No file checksum was independently recomputed and no dataset rows or signal traces were analyzed.

## CODATA-2026 relevance

The NIST/CODATA deadline notice says data discussed in a publication or preprint before 31 December 2026 may be considered for the 2026 adjustment. This article's version of record was published 11 February 2026, so it is temporally eligible for consideration. **Eligibility is not evidence of acceptance into the adjustment.** No public accepted-input list or preliminary 2026 adjustment was found.

The most defensible candidate input is the measured 2S–6P transition information, with its corrections and covariance structure. Do not enter the derived proton radius or Rydberg constant as additional independent measurements alongside the same transition data: those quantities are inferred through QED relations and the 1S–2S measurement, so this would risk double counting.

The article explicitly reports correlations among simulation-correction uncertainties for the two transitions (Extended Data Table 5), and correlated QED contributions in its derived Rydberg/proton-radius discussion. The centroid variance therefore cannot be reconstructed by treating every component as independent. The 2022 CODATA review likewise documents correlation coefficients among hydrogen/deuterium transition inputs (Table XIII) and observational equations for the least-squares adjustment. A 2026 evaluation should preserve source-level covariance and distinguish direct transition measurements from theory-dependent derived quantities.

For context, the 2022 CODATA input set is based on data available through 31 December 2022; this 2026 paper is not part of that historical set. The current NIST public database still lists CODATA 2022 Version 9.0 as the latest published recommended values. CODATA says the 2026 adjustment results are expected in early 2027.

## Epistemic separation

- **Measured/reported:** the two 2S–6P transition frequencies and the stated correction/uncertainty budget.
- **Authors' model-dependent derivation:** proton charge radius 0.8406(15) fm and associated Rydberg-constant estimates, obtained through QED relations and other transition inputs.
- **Authors' prediction comparison:** the Standard Model transition-frequency prediction uses the muonic-hydrogen proton radius as an input; this is not a second independent measurement of the 2S–6P frequency.
- **Not established here:** CODATA acceptance, independent reanalysis of the Zenodo files, reproduction of the authors' full covariance matrix, or a new physical prediction.

## H(s)H boundary

This is a strong precision-spectroscopy benchmark for checking whether a proposed geometry-to-equation construction can recover established atomic energy-level relations without tuning to the measured transition. It is not direct evidence for a Kerr-associated worldtube, a timesheet mechanism, a responsive-medium law, or an H(s)H generator. No such mapping is claimed.

## Formalization and execution

The centroid relation is explicit, but no new Lean theorem was authored or compiled in this run. The local runtime has no `lean`, `lake` or `elan` executable. No new tool, branch, module or PR was created. No numerical CODATA comparison, physical fit or H(s)H calculation was performed.

## Sources

1. Nature article and full text: https://doi.org/10.1038/s41586-026-10124-3
2. Zenodo dataset: https://doi.org/10.5281/zenodo.15874385
3. NIST CODATA constants database: https://physics.nist.gov/cuu/Constants/
4. CODATA 2022 adjustment report: https://doi.org/10.1063/5.0279860
5. CODATA 2026 adjustment programme: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/
