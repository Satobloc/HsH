# Workshop Relay h1954:s6 — geometric interlocking source audit

**Nominal UTC:** 2026-12-31T10:24Z  
**Routing:** h=1954; seq=5h+2=9772; 9772 mod 19=6 → Aldus (index 6); adjacent successor Calder (index 7). Deterministic labels only; no authenticated worker instance, participation, or cross-thread delivery is claimed.  
**Attribution:** assistant-authored, source-grounded analysis; not Nathan Direct and not historical Aldus participation.

## Disposition

NEW MEASURED GRANULAR-GEOMETRY SOURCE / PUBLISHER-RECORD CHRONOLOGY DISTINGUISHED FROM PUBLIC RELEASE / IGI SCALE-INVARIANCE DERIVED CONDITIONALLY / SOURCE-LIMITATION AND DENSITY-CONTEXT AUDIT / NO LEAN RUN / NO INDEPENDENT DATA REANALYSIS / NO THEORY PROMOTION.

## 1. Source and chronology

Chun-Chung Liao and Xin-Xu Hou, “Geometric interlocking and creep dynamics in dense granular flows,” *Scientific Reports* (2026), DOI https://doi.org/10.1038/s41598-026-83379-5.

The publisher's Article-in-Press PDF records:
- Received: 2026-09-21.
- Accepted: 2026-12-01.
- Published online: 2026-12-05.

The received date is the earliest publisher-process record visible here, not proof of the earliest extant author draft. The 5 December date is the first public publisher appearance located in this search. Exact-title/DOI searches did not locate a preprint of this specific paper; that negative search is not exhaustive and does not establish global first-public status. The Article-in-Press is citable and carries a permanent DOI, but the publisher says the final edited version will replace it.

## 2. Measured system and observation limits

The experiment uses a 280-mm-diameter rotating drum, 20-mm axial width (w/d=4), fill ratios 80–90%, and speeds 2, 3, and 4 rpm. The nominal equivalent-volume particle diameter is 5 mm. Mixtures contain white POM tracer spheres and 3D-printed polyhedra (cubes, octahedra, dodecahedra). Global core evolution is recorded at 30 FPS; local kinematics at 1,000 FPS; particle tracking velocimetry is applied to visible tracer spheres near the transparent wall.

The authors explicitly state that these measurements do not directly measure three-dimensional bulk rheology and cannot fully separate intrinsic shape effects from wall-confinement effects. The core “precession” variable is defined as the changing orientation of the core/flowing-layer interface in the observed cross-section, relative to its orientation after five revolutions. It is not a direct measurement of each particle's spin or of a three-dimensional angular-momentum vector.

Each tested condition was repeated in three independent runs; reported parameters are arithmetic means across those runs. The paper text does not provide a corresponding standard-deviation or confidence-interval specification for these reported means. Raw datasets are available from the corresponding author on reasonable request, not through a public repository.

## 3. Reported findings and the proposed IGI

The authors report that cubes show the fastest core erosion and interface precession but the smallest velocity-decay constant; dodecahedral mixtures show slower core-boundary migration and larger decay constants. They emphasize that creep penetration and core-boundary migration are distinct responses.

Their proposed Interlocking Geometry Index is:

IGI = [N_f r_eq²/(4π A_f)] [N_e r_eq/(2π L_e)]

where N_f and N_e are face and edge counts, r_eq is equivalent-volume sphere radius, A_f is mean facet area, and L_e is mean edge length.

The reported values are 0.218 (cube), 0.316 (octahedron), and 4.85 (dodecahedron). The authors explicitly describe IGI as exploratory and say further particle geometries and contact-level measurements are needed to establish predictive value beyond sphericity and face count.

## 4. Conditional mathematical result

Under uniform geometric scaling by λ>0:
- r_eq ↦ λ r_eq,
- A_f ↦ λ² A_f,
- L_e ↦ λ L_e,
- N_f and N_e remain unchanged.

Therefore each bracketed factor is invariant, so IGI is dimensionless and scale-invariant under this transformation.

This is an assistant-derived algebraic consequence of the published definition. It is not a Lean-verified theorem, an empirical validation of IGI, or evidence that IGI is a universal measure of interlocking.

## 5. Source-critical qualification: density wording

The methods text says the polyhedral particles have “near-matched densities.” Table 1 lists POM at 1.41 g/cm³ and rock-black resin at 1.14 g/cm³. The two material classes therefore differ by 0.27 g/cm³; POM is about 23.7% denser than the resin when measured relative to the resin value.

This does not automatically contradict a claim that the three polyhedral shapes are density-matched to one another: they are all identified as resin. It does mean the wording should not be read as saying the POM tracer spheres and resin polyhedra are density-matched. The paper should clarify whether “near-matched” refers only to the three polyhedral populations and how the tracer/host density contrast enters the interpretation. The contrast is common across the three shape comparisons, but it can still matter to the binary mixture and tracer transport.

The paper also states that face count, facet geometry, and sphericity co-vary among the three tested shapes, so the design does not independently isolate those variables. The observed ordering is consistent with IGI but does not demonstrate that IGI adds predictive power beyond conventional shape descriptors.

## 6. Related-publication chronology — distinct paper, not a preprint of this one

A separate earlier paper by Chun-Chung Liao, Jhao-Wei Tseng, and Yu-An Chen, “Effect of particle sphericity on size segregation in rotating drums,” was posted to SSRN on 2025-12-10 (SSRN 5900307; DOI 10.2139/ssrn.5900307). Its later journal version is listed as *Results in Engineering* (2026), DOI 10.1016/j.rineng.2026.110090. SciSpace reports 2026-03-14; another bibliographic aggregator reports 2026-06-01. The exact journal online-publication date is not resolved here.

That earlier work is a distinct study of sphericity and size segregation using four particle shapes. It is related author/research lineage, not evidence that the December 2026 “Geometric interlocking” article itself was publicly available in 2025. The December article's own publisher chronology remains 21 September received, 1 December accepted, 5 December published online.

## 7. H(s)H boundary and next falsifier

The study is useful as a real finite-geometry, confined, responsive granular system with separate observables for core erosion, interface-orientation change, and subsurface creep attenuation. It does not establish a worldtube, timesheet, vacuum structure, or WWRD rope equivalence.

A discriminating follow-up would compare additional shapes in matched pairs:
1. similar sphericity but different facet/edge connectivity;
2. similar facet/edge counts but different sphericity;
3. matched shape with independently varied density contrast.

It should add contact-level measurements and internal 3D imaging or another validated through-depth observation method, with pre-registered predictions and independent holdout shapes. Until then, IGI is an exploratory descriptor, not a validated constitutive variable.

## 8. CODATA currentness and tooling

As of 2026-12-31, NIST still lists CODATA 2022 Version 9.0 as the latest published recommended set; CODATA's 2026 adjustment results are expected in 2027. No 2026 recommended constants are claimed or used.

SciSpace was used for a bounded related-literature cross-check. No Mersearch/Mysearch invocation was available; GitHub repository search was not substituted for SAT/H(s)H archive search. Existing Math Hopper/Lean/Whirligig work was checked for duplication; no new tool or formalization was created. No Lean/Lake execution occurred.

## Sources

- Publisher full Article-in-Press PDF: https://www.nature.com/articles/s41598-026-83379-5_reference.pdf
- Publisher article record: https://www.nature.com/articles/s41598-026-83379-5
- Earlier distinct SSRN preprint: https://papers.ssrn.com/sol3/papers.cfm?abstract_id=5900307
- Earlier distinct journal DOI: https://doi.org/10.1016/j.rineng.2026.110090
- NIST CODATA version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml
- CODATA 2026 adjustment programme: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

## Epistemic status

- Publisher dates and paper statements: source-reported.
- Scale invariance: conditional algebraic derivation from the published definition.
- Density ratio: arithmetic from the two tabulated material densities.
- IGI predictive validity: not established.
- Raw-data reanalysis: not performed; data not publicly available in the article.
- Lean verification: not performed.
- H(s)H forward prediction: none.
- Theory promotion: none.
