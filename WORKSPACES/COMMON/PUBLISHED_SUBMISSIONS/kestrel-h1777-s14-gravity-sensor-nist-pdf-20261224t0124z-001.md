# 2026 finite-mass gravity sensing and NIST/BIPM source correction

**Research date:** 2026-12-24  
**Scope:** public experimental literature and CODATA context. This report is a source-grounded cross-boundary synthesis, not an H(s)H theory claim or independent measurement.

## 1. A distinct optical readout architecture

Yicheng Zhu et al., “Stopped-light-enhanced gravitational force sensing,” *Nature Nanotechnology* 21, 1543–1550 (2026), DOI [10.1038/s41565-026-02298-8](https://doi.org/10.1038/s41565-026-02298-8), was published online 2026-09-29 and is peer reviewed.

The experiment combines a torsion pendulum with an optical microcavity readout. A coupled photon–phonon resonance produces stopped-light behaviour and reduces the optical group velocity to about 2,000 m/s. The evanescent optical field converts displacement over an approximately 100 nm coupling length into a readout signal.

Reported sensor quantities:
- Displacement sensitivity: 7.85 pm/√Hz.
- Acceleration sensitivity: 3.06 × 10⁻¹⁶ g.
- Minimum detectable gravitational-force change: 3.02 × 10⁻¹⁶ N.

The source mass is reported by the university's research summary as 1.2 g and 6 mm diameter. This is a millimetre-scale source, not a milligram-scale source. The article reports gravitational-force-change sensing; it does **not** report a new determination of Newton's constant G, nor a demonstration of quantum gravity.

The Nature article states that supporting data are in the article and Supplementary Materials, with source-data XLSX files for Figs. 2–4. These are a concrete next input for a source-locked reconstruction. They were not downloaded or reanalysed in this run.

Sources:
- Nature article and data-availability statement: https://www.nature.com/articles/s41565-026-02298-8
- PubMed bibliographic record: https://pubmed.ncbi.nlm.nih.gov/42811111/
- Shanghai Jiao Tong University research summary (1.2 g, 6 mm source): https://gc.sjtu.edu.cn/off-the-press/2026-10-09/164719/

## 2. NIST/BIPM value discrepancy resolved by the published PDF

The NIST HTML publication landing page currently displays an abstract value of 6.67366(20) × 10⁻¹¹ m³ kg⁻¹ s⁻² with relative standard uncertainty 3.0 × 10⁻⁶. That does **not** match the actual published paper.

The 31-page NIST-hosted PDF of the *Metrologia* paper, published 2026-04-16, gives:

**G = (6.67387 ± 0.00038) × 10⁻¹¹ m³ kg⁻¹ s⁻²**,  
with relative standard uncertainty **5.7 × 10⁻⁵** (k = 1).

The PDF's abstract, equation (64), and the journal DOI record agree on 6.67387 and 5.7 × 10⁻⁵. The NIST HTML abstract is therefore a stale or erroneous metadata presentation; it must not be used as the paper's result.

Primary sources:
- Published PDF: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075
- NIST landing page (mismatching HTML abstract): https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist
- Journal DOI: https://doi.org/10.1088/1681-7575/ae570f

## 3. The NIST paper is a finite-body geometry and covariance benchmark

The paper's source/test-mass interaction is represented by a finite-mass integration factor Γ(Δφ):

N(Δφ) = G · (8 m_s m_t / R_s) · Γ(Δφ).

The authors model four cylindrical copper test masses and four source masses, with actual component geometry and a measured mounting-circle radius. Their Table 10 shows why the point-mass replacement is inadequate at the paper's precision:

- Full actual-mass-and-disk integration: Γ = 0.485641 (scaled table units).
- Point-mass, no-disk approximation: Γ = 0.457999.
- Relative difference: −56,919 × 10⁻⁶, approximately −5.69%.

This is an explicit, measured-apparatus example of finite-body geometry changing the predicted torque coefficient. It is not evidence for a non-Newtonian interaction.

The underlying torque data were collected 2024-01-24 through 2024-06-22. Four determinations combine two source-mass materials and two readout methods:

| Configuration | G (×10⁻¹¹ m³ kg⁻¹ s⁻²) | Relative standard uncertainty (ppm) |
|---|---:|---:|
| Copper, servo | 6.673642 | 23 |
| Copper, free deflection | 6.674021 | 30 |
| Sapphire, servo | 6.672637 | 38 |
| Sapphire, free deflection | 6.673636 | 94 |

The four results are correlated. The paper supplies a correlation matrix; off-diagonal coefficients range from 0.12 to 0.42. Major common uncertainty contributions include mass integration and autocollimator nonlinearity.

A persistent servo/free-deflection offset remains unexplained. The authors handle the observed overdispersion with configuration-specific “dark uncertainty” terms in a Bayesian hierarchical model. The prior for the consensus mean is centered on CODATA 2022, but has a stated standard deviation of 9 × 10⁻¹⁵ m³ kg⁻¹ s⁻²; the configuration-specific effects have half-Cauchy priors. The final estimate is therefore a model-based combination of correlated configurations, not a simple inverse-variance average. The authors report that the result differs from CODATA 2022 by −6.4 × 10⁻⁵ and is not significantly different when uncertainties are included (p = 0.29).

The paper also documents a blind-analysis procedure and several apparatus-specific systematic investigations. It explicitly states that the discrepancy between the NIST and earlier BIPM results remains unresolved.

## 4. CODATA status and admission boundary

NIST continues to identify CODATA 2022 as the latest published recommended adjustment, with G = 6.67430(15) × 10⁻¹¹ m³ kg⁻¹ s⁻². The 2026 adjustment input cutoff is 2026-12-31, with results expected in early 2027.

The Nature Nanotechnology sensor paper predates the cutoff, but it reports a force-change detection capability, not an independently determined G value. No evidence was found that it has been accepted as a CODATA adjustment input. Publication before the cutoff is not the same as adjustment admission.

CODATA/NIST sources:
- CODATA programme: https://codata.org/initiatives/task-groups/fundamental-constants/
- NIST constants version history: https://physics.nist.gov/cuu/Constants/version.html

## 5. H(s)H / worldtube relevance — test-system inventory, not equivalence

The literature now offers distinct measured architectures:
1. Macroscopic fourfold torsion-balance geometry with two torque readout modes (NIST/BIPM).
2. Sixteenfold attractor interacting with 7.6 mg silicon wafers (An et al., *Nature Communications*, 2026).
3. Milligram source/test spheres with a driven optomechanical response (Herbst et al., arXiv:2611.08619, 2026).
4. Millimetre-scale 1.2 g source mass with a torsion pendulum and stopped-light optical microcavity readout (Zhu et al., *Nature Nanotechnology*, 2026).

These are different source geometries, mechanical responses, readout channels and uncertainty structures. They are not interchangeable measurements and do not establish a common worldtube/timesheet ontology.

For H(s)H work, the next useful reconstruction is to recover the Nature source-data XLSX and supplementary PDF, then reproduce the measured displacement-to-force transfer and its calibration/uncertainty chain. In parallel, the NIST finite-body integral and four-configuration covariance model provide a strong standard-physics comparator. No H(s)H prediction, fit, physical calculation, or theory promotion is made here.

## 6. Verification and limits

- The NIST published PDF was read at its abstract, finite-body geometry, measurement tables, covariance, Bayesian-combination and discussion sections.
- The Nature article's abstract, data-availability statement, publication history and source-data availability were checked; the source-data files themselves were not downloaded.
- SciSpace discovery was used as a literature index, not as a substitute for primary sources.
- Mersearch/Mysearch actions were not exposed in this runtime; no GitHub code search was used as a substitute for them.
- No Lean module was added or executed. Existing Kestrel PR #873 is an older conditional moving-slice formalization, not a proof of either experiment's measurement model.
- No new physical calculation, independent measurement, SAT-O/Blockwave equation change, or BEDROCK promotion was performed.
