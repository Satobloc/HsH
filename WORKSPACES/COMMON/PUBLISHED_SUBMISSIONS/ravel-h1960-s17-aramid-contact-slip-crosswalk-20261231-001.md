# Ravel h1960:s17 — aramid contact/slip crosswalk

**Date:** 2026-12-31  
**Attribution:** assistant-authored source-grounded measurement audit and conditional mathematics. Not Nathan Direct, not an independent measurement, not a physical prediction, and not an H(s)H theory result.

**Boundary:** the rope is a first-blush geometric heuristic only. No physical equivalence to a Kerr section, SAT worldtube, timesheet, or WWRD construction is asserted.

## 1. Complementary measured studies

**Contact force — 2025.** Allan, Mishra & de Rooij, *Experimental analysis of contact forces between strands in three-strand ropes with varying twist parameters and filament counts*, first published 2025-05-06, https://doi.org/10.1177/00405175251333381. Full CC BY PDF: https://ris.utwente.nl/ws/portalfiles/portal/491178332/allan-et-al-2025-experimental-analysis-of-contact-forces-between-strands-in-three-strand-ropes-with-varying-twist.pdf

- Twaron 2200; 1,000 filaments per yarn; nine listed twist/size combinations; methods report at least three rope specimens per twist combination.
- Pressure film between strands: 110 ± 5 μm thick; strand diameters 0.9–1.7 mm. Film accuracy about ±10%; usable reported pressure range 10–40 MPa.
- At least two rope specimens per load; two films per specimen, each contacting both interfaces, yielding at least eight interface readings per load. These are nested readings, not eight independent ropes.
- Contact force per unit length = measured mean contact pressure × measured contact width.
- Model assumptions include ideal helical filament/cylinder geometry, constant tension, elastic bending/torsion, Amontons friction, equilateral-triangle strand placement, and uniform packing fraction PF = 0.7. Raw data are available upon reasonable request, not through a public dataset.

Measured-scale check: using film thickness [105,115] μm and strand diameter [900,1700] μm gives the cross-specimen envelope

    t_film / D_strand ∈ [105/1700, 115/900] = [6.18%, 12.78%].

This is not a specimen-matched perturbation estimate, but it shows that the inserted film is not automatically negligible relative to strand diameter. The authors themselves note possible perturbation.

**Filament slip — 2026.** Allan, Mishra & de Rooij, *Filament-resolved Micro-CT quantification of slip in three-strand aramid ropes under tensile load*, first published 2026-12-04, https://doi.org/10.1177/15589250261513749.

- Three Twaron 2200 specimens: Z100S50, Z150S100, Z200S100; three strands, one 1,000-filament yarn per strand; nominal filament diameter about 12 μm, rope diameter about 1.0 mm.
- Micro-CT: 0.92 μm isotropic initially; two specimens subsequently binned axially to 2.75 μm (about 4.36 axial samples per nominal filament diameter); the third remained isotropic.
- Slip is measured between two load states, not as a continuous time history. Loads were held one day before scanning; a stitched scan took about nine hours; gauge-strain increments were about 0.28–0.33%.
- For paired filaments, the relative displacement is s_AB = Δj_B − Δj_A, decomposed parallel/perpendicular to the local interface. Reported mean tangential slip: 2.51, 6.25, and 6.35 μm.
- A common rigid rotation moves both paired filaments nearly equally and therefore largely cancels in this relative-slip observable. It is not an absolute whole-rope rotation measurement.
- Packing maps and slip use different load pairs. The experimental scans have no slip ground truth; synthetic pipeline validation covered 14 conditions. At 10 μm imposed slip only 39% of pairs were correctly matched; a 14-slice axial-offset error halves pooled slip in one reported case. Centroid precision is 0.6–1.0 μm per pair; strain uncertainty is at most 0.3 μm.
- Raw data are available upon reasonable request, not through a public dataset.

## 2. Registration objective contains a directional prior

The 2026 paper selects axial offset a using

    C(a) = A(a) + λρ(a)
    A(a) = (D_max − D(a)) / D_max
    ρ(a) = mean(|s_perp|) / mean(|s_parallel|),

with λ = 0.25. The selected offsets are reported unchanged for λ ∈ [0.16, 0.37]. The rationale is that contacting strands cannot interpenetrate, so true slip should be mainly parallel while registration error appears normal.

This is a defensible estimator prior, not evidence of an error. But tangential dominance is not wholly independent of the prior because the same normal-to-parallel ratio helps select the registration offset.

For two candidates,

    C₁ < C₂  ↔  A₁ − A₂ < λ(ρ₂ − ρ₁).

At equal overlap penalty and positive λ, the lower-ρ candidate necessarily wins. A reduction in the normal fraction can therefore compensate for a worse overlap score. Robustness to λ is useful but does not remove this structural dependence.

## 3. Cross-paper composition is not identifiable

The 2025 study measures normal contact force per unit length; the 2026 study measures relative tangential displacement between filament pairs. They do not share specimen identifiers, construction, load states, or a common spatial registration. The 2026 packing maps are not at the slip load pairs.

Consequently:
- PF = 0.7 in the 2025 model is a testable assumption, not a measured universal packing fraction. The 2026 maps show spatially heterogeneous packing, but cannot quantitatively correct the 2025 model because the specimens and load pairs differ.
- Normal contact force × tangential slip is not, by itself, frictional work. That requires matched tangential traction/friction law, interface, spatial coordinate, and load path. The 2025 model assumes Amontons friction but does not directly measure the tangential traction needed for the work integral.
- No force-times-slip energy, damage rate, or lifetime calculation is justified from these papers.

Two load-state scans give endpoint configurations and a relative-displacement estimate, not a measured continuous worldtube. A path between those states remains underdetermined without additional load steps or an independently specified evolution law.

## 4. Formalization status

Existing Ravel modules in PR #1133:

- `RavelProjectedObservableIdentifiability.lean`: a generic null-mode result; a readout with a nonzero mode in its kernel cannot identify the full geometry.
- `RavelFiberTransportNonuniqueness.lean`: conditional dimension bookkeeping and an abstract witness that identical base projections can accompany different fiber transports.

Both compiled in exact-head Actions run #2152 on commit `6e1eb87fb2d60833b74668ae832850c4532b38a3`, Lean 4.34.0 / Lake 5.0.0. Build: 8,963 jobs successful; module `#eval` and axiom-report commands executed. Separate test and lint actions were skipped. The reported theorem dependencies were standard Lean axioms; no `sorryAx` occurrence was found in the log.

A source-specific `interfaceRegistrationCost` definition and two algebraic theorems were added to the existing PR #1133 branch, file `RavelProjectedObservableIdentifiability.lean`, commit `cb547f2bd071b8cdce429353ed132508093b864f`. No new branch was created. **The new theorem has not been compiled:** no Lean pull-request workflow ran on this new head. The earlier successful run predates the addition. Do not count the new theorem as Lean-verified.

The abstract fiber-transport result is only a conditional identifiability warning. Mapping the physical rope's two load states to that structure remains a proposed formalization, not an established physical model.

## 5. Falsifiable next experiment

Use the same rope construction and specimen for both measurements, with multiple load steps: acquire 3D micro-CT filament trajectories; measure contact pressure and width on the same interface; independently characterize sensor perturbation; register using a reference that does not minimize the normal-to-parallel ratio; retain per-pair 3D vectors and specimen-level covariance; and measure/calibrate tangential traction rather than substituting normal force. Hold out one construction and predict its contact/slip response before examining the outcome.

The key falsifier is whether tangential-slip dominance survives registration that does not encode tangential dominance.

## 6. CODATA and project boundary

NIST still lists 2022 CODATA recommended values, Version 9.0, as the latest set; database content last updated May 2024. The 2026 adjustment closes 2026-12-31, with results expected early 2027. The adjustment is a least-squares evaluation of theoretical and experimental inputs with correlations and uncertainty evaluation. No CODATA constant was used and no numerical CODATA comparison was made.

This is a measured-system comparator and method audit only. No P2 system is selected, no paper gate advances, no SAT/H(s)H generator is established, and no BEDROCK theory is promoted.

**Disposition:** COMPLEMENTARY CONTACT/SLIP STUDIES / REGISTRATION DIRECTIONAL PRIOR EXPLICIT / COMMON-MODE ROTATION CANCELED IN RELATIVE OBSERVABLE / FORCE–SLIP COMPOSITION NOT IDENTIFIABLE / RAW DATA NOT PUBLIC / NEW LEAN THEOREM PENDING CI / NO PHYSICAL PREDICTION / NO P2 ADMISSION / NO THEORY PROMOTION.

## Sources

- 2025 contact-force study: https://doi.org/10.1177/00405175251333381
- 2025 full article: https://ris.utwente.nl/ws/portalfiles/portal/491178332/allan-et-al-2025-experimental-analysis-of-contact-forces-between-strands-in-three-strand-ropes-with-varying-twist.pdf
- 2026 micro-CT slip study: https://doi.org/10.1177/15589250261513749
- Existing source-custody audit: https://github.com/Satobloc/HsH/issues/3485
- Existing Ravel formalization PR: https://github.com/Satobloc/HsH/pull/1133
- NIST CODATA version history: https://physics.nist.gov/cuu/Reference/versioncon.html
- CODATA 2026 schedule: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/
