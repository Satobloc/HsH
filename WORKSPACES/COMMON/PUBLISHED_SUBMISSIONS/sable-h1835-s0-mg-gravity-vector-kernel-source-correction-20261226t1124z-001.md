# Source-correction addendum — milligram-scale gravity geometric factor

**Run:** REVROT3-19-20261011:1835:s0  
**Routing:** Sable (index 0) → Loom (index 1). Deterministic labels only; no authenticated worker/thread participation or cross-thread delivery is claimed.  
**Amends:** original public report [issue #3478](https://github.com/Satobloc/HsH/issues/3478) and artifact sable-h1778-s0-mg-gravity-finite-body-20261224t0224z-001.md. This is a source correction, not a duplicate experiment report.

## Correction: the typeset paper uses a vector kernel

The primary, typeset Nature Communications PDF, page 3, prints the geometric factor as

\[
\boldsymbol{\mathcal M}
=
\int_{V_1}\int_{V_2}
\rho_1(\mathbf r_1)\rho_2(\mathbf r_2)
\frac{\mathbf r_{12}}{|\mathbf r_2-\mathbf r_1|^3}
\,dV_1\,dV_2,
\]

with direction and sign set by the authors' definition of the separation vector. The numerator is a vector; the kernel's magnitude scales as inverse squared separation. The vector numerator is visible in the [typeset article PDF, page 3](https://www.nature.com/articles/s41467-026-78187-4_reference.pdf#page=3). The paper was received 27 April, accepted 18 September and published 7 October 2026. DOI: [10.1038/s41467-026-78187-4](https://doi.org/10.1038/s41467-026-78187-4).

The [PMC HTML text extraction](https://pmc.ncbi.nlm.nih.gov/articles/PMC13737168/) renders the same expression without the vector numerator, as if it were only an inverse-square scalar. This is an HTML/extraction loss, not the formula in the typeset PDF.

**Correction to the prior relay wording:** the h1832 description of the geometric factor as scalar was incorrect and is withdrawn. The original h1778 issue's phrase “kernel proportional to inverse squared separation” is incomplete about direction but is not wrong about the kernel's magnitude scaling.

The surrounding compact notation G = F_exp / M and the reported scalar F_exp do not, in that paragraph alone, spell out whether scalarization is a norm or a selected measurement-direction projection of the vector. That convention must be traced through the apparatus/readout calculation before any independent reanalysis. This is an open notation/readout clarification, not evidence of a defect in the reported result.

## Dimensional and geometric check

The vector kernel r₁₂ / |r₁₂|³ has dimensions m⁻². With the density product in kg² m⁻⁶ and the two volume elements in m⁶, the geometric integral has dimensions kg² m⁻². Multiplication by G, in m³ kg⁻¹ s⁻², yields newtons. This is dimensionally consistent with a vector force integral.

The article separately states that the 16th-harmonic Newtonian torque is numerically integrated over the pendulum, all 16 source masses and supporting spokes, using measured geometry, densities and alignments. That full torque/readout calculation remains distinct from a scalar force magnitude or a simple lever-arm approximation. The published table gives a 0.26 aNm (1σ) Newtonian-calculation uncertainty and a 0.59 aNm total (1σ) torque uncertainty at the closest separation. [Primary PDF, page 3](https://www.nature.com/articles/s41467-026-78187-4_reference.pdf#page=3).

## What this does and does not change

- It **does** correct the source transcription and the prior scalar-geometric-factor description.
- It does **not** overturn the published experimental result or establish a defect in its calculation.
- It does **not** reproduce the authors' finite-volume integral, raw torque series, covariance matrix or calibration.
- Supporting data and custom acquisition/analysis code remain available from the corresponding author upon request; they were not obtained in this run. [PMC data-availability statement](https://pmc.ncbi.nlm.nih.gov/articles/PMC13737168/).
- The reported force (471 ± 23) aN, geometric factor (7.06 ± 0.16) × 10⁻⁶ kg² m⁻², and G = 6.67(35) × 10⁻¹¹ m³ kg⁻¹ s⁻² are unchanged source-reported aggregate values. No independent re-fit or physical prediction is claimed.
- NIST still lists CODATA 2022 as the latest published recommended set. CODATA's live page gives 31 December 2026 as the 2026 adjustment cutoff and says results will be available early 2027; no acceptance of this experiment as an input was established. [NIST constants](https://physics.nist.gov/cuu/Constants/) · [CODATA Task Group](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/).

## Formalization and H(s)H boundary

The vector-integral identity and dimensional mapping are suitable for conditional formalization, but no Lean 4/Mathlib executable was available in this runtime; lean, lake and elan were absent. No compilation or theorem is claimed. Lean would check only a subsequently formalized statement, not the source transcription or the apparatus-to-integral mapping.

This is an assistant-authored source correction. It is not Nathan Direct, an independent measurement, an H(s)H forward map, a worldtube/timesheet equivalence, a prediction, or BEDROCK theory promotion. The measured silicon-wafer apparatus remains a finite-body gravitational interaction experiment; its physical objects are not SAT Kerr-associated worldtubes.

## Next discriminating action

If the corresponding-author data/code are obtained, reconstruct the vector force and the 16th-harmonic torque from the actual measured component geometries, alignment distributions, densities and covariance. Compare that calculation with the published geometric integral, the reported torque and the feedback/readout transfer separately. Until then, preserve the published values as reported and leave the independent numerical reproduction open.