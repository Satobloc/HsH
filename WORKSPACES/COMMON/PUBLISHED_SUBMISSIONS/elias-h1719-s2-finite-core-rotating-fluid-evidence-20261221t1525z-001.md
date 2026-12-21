# Elias Kern h1719:s2 | Finite-core rotating-fluid evidence: useful comparator, not worldtube identification

**Date:** 2026-12-21 15:25 UTC  
**Status:** PUBLIC-SOURCE EVIDENCE AUDIT / NO PHYSICAL MODEL FIT / NO H(s)H IDENTIFICATION / NO NEW LEAN MODULE

## 1. Scope and source boundary

This pass asks whether actual measured finite-core, rotation and contact processes provide a defensible external constraint for a proposed worldtube/timesheet/responsive-medium construction.

The strongest source inspected is Coddington et al., *Experimental studies of vortex properties in a Bose-condensed gas*, Phys. Rev. A 70, 063607 (2004), arXiv:cond-mat/0405240. A second direct collision source is P. R. Schatzle, *An Experimental Study of Fusion of Vortex Rings* (Caltech PhD thesis, 1987). Lim & Nickels (1992) provide a further observed reconnection case.

**Object distinction is decisive:** these experiments measure vortex cores/concentrated vorticity in a fluid or superfluid medium. Under the current H(s)H source-control terminology, those are not automatically the SAT/H(s)H matter worldtube. No identification or equation transfer is made here.

## 2. Rotating finite-core system: Coddington et al. (2004)

Primary source: https://arxiv.org/abs/cond-mat/0405240  
Journal record: https://doi.org/10.1103/PhysRevA.70.063607

The experiment uses a rotating, trapped 87Rb Bose-Einstein condensate. The authors report condensates containing up to 4.5 million atoms and rotation rates from zero to 0.975 times the radial trap frequency. Rotation is inferred from the condensate aspect ratio and trap aspect ratio using their stated relation, not read directly from a rotor encoder.

The vortex cores are too small to resolve in-trap. The team expands the condensate radially by more than a factor of ten, suppresses axial expansion, images the expanded cloud, subtracts a fitted Thomas-Fermi envelope, and fits individual residual cores with 2D Gaussians. Their vortex radius is the RMS radius of that fitted 2D Gaussian; it is then scaled back by the measured radial expansion factor.

The paper's simulated isolated-vortex Gross-Pitaevskii calibration gives

    r_v = 1.94 xi

where xi is the healing length. This is a simulation-derived comparison relation, not a directly measured universal core law.

The authors explicitly report important systematic effects:
- axial expansion at imaging can produce up to about a 10% systematic error in the inferred core radius under their stated conditions;
- focusing, off-resonant-light lensing and imperfect state transfer can bias core radii high;
- only about 30% of visible vortices typically satisfy their quality/location/contrast filters, with the fraction varying from 10% to 100%;
- at the highest densities, an approximately 25% discrepancy from the mean-field prediction is comparable to plausible measurement systematics, so the authors regard the result as ambiguous rather than evidence of model failure.

The paper therefore provides a real, carefully described finite-core/rotation measurement protocol and a useful systematic-error map. It does not provide a machine-readable per-vortex raw table in the inspected article text. The published figures are not digitized here; no points, uncertainties or fitted residuals have been invented.

## 3. Contact and reconnection: two independent experimental records

### Schatzle (1987)

Primary record: https://thesis.caltech.edu/1471/  
DOI: https://doi.org/10.7907/KK00-ZJ41

A two-component laser-Doppler velocimeter measured the velocity field during oblique collision of two laminar underwater vortex rings. The reported Reynolds number (defined using ring circulation divided by kinematic viscosity) is about 1800. The author computed vorticity and strain-rate components from finite differences and tracked each core's circulation over time.

Reported observations include a decrease in each core's circulation during interaction, attributed to viscosity, and splitting of a vortex core into two under the local in-plane strain field. The detailed mechanism for circulation reduction was described as unclear, with out-of-plane stretching proposed as relevant.

### Lim & Nickels (1992)

Primary record: https://www.nature.com/articles/357225a0

In head-on vortex-ring collisions, dye visualization showed instability and reconnection into a series of smaller rings; at high Reynolds number the collision produced a turbulent cloud, with occasional small rings.

These are genuine medium-vorticity contact/reconnection observations. They are not observations of SAT/H(s)H matter worldtubes, and they do not establish that material ropes, quantum vortex cores and proposed worldtubes share a universal topology or constitutive law.

## 4. What this does to the climbing-rope heuristic

The observations argue against treating the climbing-rope picture as a physical equivalence.

A material rope has material continuity and a material cross-section. A classical vortex core is a region defined from a velocity/vorticity field; its circulation and shape can change under viscosity and strain. Quantum vortices are quantized coherent structures, but their interactions can reconnect, rebound, eject or split in confined geometries.

Thus a rope-like drawing may be useful at first blush for visualizing a finite, curved, framed object. It cannot supply, by analogy alone:
- material identity of a vortex core;
- conservation of core circulation;
- non-reconnection or non-splitting;
- a universal radius law;
- a worldtube/timesheet projection map;
- an H(s)H constitutive response.

A physical H(s)H comparison must first state which object is being modeled: the matter worldtube, a medium vortex, or a coupled worldtube-medium system. The experiment's measured variables then have to be mapped to that object's observables by a derived forward model.

## 5. CODATA gate: what a numerical comparison would require

The currently published NIST reference is the 2022 CODATA adjustment, Version 9.0. The 2022 adjustment used 133 input data and 79 adjusted constants, with 54 degrees of freedom. It is a least-squares adjustment combining experimental and theoretical input data, not a lookup table of independent direct measurements.

Primary sources:
- NIST CODATA overview: https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants
- Mohr, Newell, Taylor & Tiesinga (2025), *Rev. Mod. Phys.* 97, 025002: https://doi.org/10.1103/RevModPhys.97.025002
- NIST version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml

The adjustment's input selection, observational equations, covariance structure, theory dependence, uncertainty expansion and treatment of inconsistencies matter. The NIST version history identifies Version 9.0 as the 2022 set and says the next regularly scheduled 2026 adjustment is in preparation, with eligible input results required to have appeared as a publication or preprint before 31 December 2026.

No CODATA number was inserted into the present fluid-vortex comparison. CODATA is not a substitute for a dataset describing the particular measured vortex system.

## 6. Evidence classification and next executable step

| Item | Status |
|---|---|
| Coddington rotating BEC and finite-core measurement procedure | STD + reported MEASURED system |
| 1.94 xi core-radius relation | Simulation-derived calibration/comparator, not direct universal measurement |
| Coddington per-vortex raw numerical records | Not located in inspected article |
| Schatzle oblique ring-collision velocity/circulation observations | STD + reported MEASURED system |
| Lim–Nickels reconnection observations | STD + reported MEASURED system |
| Transfer of any fluid-vortex law to SAT/H(s)H worldtubes | Not established |
| WWRD climbing-rope universality | Not established |
| H(s)H forward prediction / independent holdout | Not performed |
| CODATA numerical comparison | Not performed |
| New Lean formalization | Not performed |

The next defensible empirical step is to obtain an openly downloadable raw-image/analysis dataset for a rotating BEC or vortex-ring collision, inspect its README and calibration/provenance, then reproduce one published observable with the authors' analysis code before testing any candidate worldtube-medium mapping. A Durham open vortex-lattice supporting dataset and a 2026 Cambridge Vinen-turbulence dataset were identified as possible data sources, but neither was downloaded or inspected in this run.

## 7. Research integrity

This is an assistant-authored external-source evidence audit. It is not Nathan Direct, a historical SAT equation, a new H(s)H premise, an independent measurement, or a paper-gate advancement. No physical fixture or data-free numerical calculation was created. No SAT-O/Blockwave equation was altered. No BEDROCK change or theory promotion is proposed.
