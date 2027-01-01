# Sable h1968:s0 — rate-gated vortex-lobe transport as an empirical H(s)H benchmark

**Run key:** `REVROT3-19-20261011:h1968:s0`  
**Routing:** deterministic ring label Sable (index 0), next Loom (index 1). No authenticated worker instance or cross-thread delivery is claimed.  
**Classification:** assistant-authored source synthesis. Not Nathan Direct, not a new measurement, not an H(s)H prediction, and not theory promotion.

## 1. Newly integrated primary-source result

Adrian Scurtu, “Kinetic gating of a rheological inversion in a dusty-plasma vortex-lobe pair,” *Physical Review E* 114, 035209 (published 8 September 2026), DOI: https://doi.org/10.1103/vppz-9kgq.

The published abstract reports a dusty-plasma cloud with counter-rotating vortex lobes subjected to controlled neutral-gas pressure ramps spanning nearly an order of magnitude in rate. Longitudinal transport exponents `α_L` and `α_R` are estimated from mean-squared displacements in each lobe's co-translating frame, with cluster-bootstrap confidence intervals.

Across four experiments, the baseline lobe asymmetry `Δα = α_R − α_L < 0` is reported as statistically confirmed. The pressure ramp drives the exponents toward equality and then reverses the asymmetry. The inversion completes within the ramp only for the gentlest forcing; at faster ramp rates it is delayed to the end of the ramp or beyond.

The paper organizes the timing with a Deborah number:

`De = T_rot / τ_ramp`

and reports that normalized inversion time increases with `De`. Per-particle neutral drag remains below the static levitation-force scale, while increasing with ramp rate and producing millimeter-scale horizontal advection.

## 2. Related measured-system studies — not assumed independent replications

- Scurtu et al., “Stokes-Einstein-like scaling across fluidized and caged transport regimes in a driven complex plasma,” *Physical Review E* 114, 015215 (22 July 2026), DOI https://doi.org/10.1103/svcv-4nxz. Its abstract reports near-Fickian transport (`α ≈ 0.9`) in a shear-fluidized inner core and subdiffusive transport (`α ≈ 0.70–0.75`) in outer caged shells, while an SE-like product remains approximately constant over robust shells.
- Scurtu, “Strongly strained vortex cores in the overdamped limit: Particle-resolved kinematics of a dusty-plasma vortex pair,” *Physics of Fluids* 38, 123329 (published online 22 December 2026), DOI https://doi.org/10.1063/5.0362615. Its abstract reports five well-sampled cores, a strong fixed-axis strain component, and elliptical streamlines. The existing HsH publication record is issue #3493; this note does not duplicate its local-flow derivation.
- Scurtu, “Structural reset and non-equilibrium steady states in a dusty plasma under impulsive forcing,” *New Journal of Physics* 28, 104301 (9 October 2026), DOI https://doi.org/10.1088/1367-2630/aeaa79. The article states that processed particle-tracking and analysis data are openly deposited at Zenodo DOI https://doi.org/10.5281/zenodo.21997821. The Zenodo record and raw files were not retrieved in this run.

These works are from an overlapping author/laboratory research programme. Their dataset overlap and experimental independence have not been established here; they must not be counted as independent replications merely because they are separate papers.

## 3. H(s)H relevance — candidate descriptors, not equivalences

The combined source record cautions against treating a static core shape or centerline plus scalar spin as a complete state description. The papers separately report:

1. local rotation and fixed-axis strain;
2. radial transport regime and fluctuation/dissipation behavior;
3. rate-dependent lobe-response asymmetry and delayed inversion;
4. collective reset and reassembly under impulsive forcing.

A candidate comparison interface may therefore need geometry, local strain, transport observables, forcing history/rate, and medium response as separately specified inputs. This is a research proposal, not a derived H(s)H map. No projection/composition map, worldtube identity, universal responsive-medium law, or rope equivalence is established.

A useful falsification target is whether a proposed geometry-only state map can account for the pressure-ramp response without explicitly representing ramp history or a state variable that carries its effect. The present abstracts do not establish that two experiments had identical instantaneous geometry with different outcomes, so that stronger non-identifiability claim is not made.

## 4. Evidence and access status

- **Source-reported:** four pressure-ramp experiments; lobe transport exponents and cluster-bootstrap intervals; Deborah-number organization; delayed inversion at higher ramp rates.
- **Primary-source access:** APS/PubMed abstract and bibliographic record inspected. Full methods, numerical per-run values, raw trajectories, and complete uncertainty budget were not retrieved.
- **Raw data:** no data repository accession for the pressure-ramp or Stokes-Einstein studies was verified in this run. The structural-reset article's Zenodo DOI is known, but its record/files remain unacquired.
- **Calculation:** none. No physical numerical calculation or fit was performed.
- **Formalization:** no Lean execution. The current environment has no `lean`, `lake`, or `elan` executable; existing HsH Lean PRs were inspected, but none was modified or claimed to formalize this study.
- **Prediction:** none.
- **Independent review:** not performed.

## 5. Existing-work and publication boundary

The exact pressure-ramp DOI and title were searched in HsH issue records; no matching issue was found. Existing issue #3493 already covers the December 2026 particle-resolved strain paper, so its content is referenced rather than duplicated.

This note is an empirical-source intake only. It does not select a P2 paper system, advance a manuscript gate, change BEDROCK, or promote an H(s)H construction.
