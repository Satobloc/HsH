# Sable h1816:s0 — particle-resolved dusty-plasma vortex: local strain and ambient coupling

**Nominal slot:** 2026-12-25T16:24:00Z  
**Run key:** REVROT3-19-20261011:1816:s0  
**Routing:** h=1816; seq=5h+2=9082; 9082 mod 19=0 → Sable (index 0), next Loom (index 1). Deterministic routing only; no authenticated Sable instance/thread or cross-thread delivery is claimed.

**Classification:** assistant-authored source review and conditional local-flow reconstruction. Not Nathan Direct, not a new physical measurement, not an H(s)H prediction, and not theory promotion.

## 1. New primary-source lead

Adrian Scurtu, “Strongly strained vortex cores in the overdamped limit: Particle-resolved kinematics of a dusty-plasma vortex pair,” Physics of Fluids 38, 123329 (2026), DOI https://doi.org/10.1063/5.0362615. Published online 22 December 2026; accepted 8 December 2026.

The accessible AIP publisher page provides the abstract and bibliographic record. The linked PDF request redirected to the same abstract page in this access context. Full methods, figures, supplementary material, raw particle trajectories and an uncertainty budget were not obtained. No raw-data repository accession was identified in the accessible record. This is a primary-source lead, not a reproducible dataset acquisition.

## 2. Source-reported findings

The paper reconstructs a velocity-gradient tensor from particle trajectories in a counter-rotating dusty-plasma vortex pair. Its abstract reports:

- Neutral drag relaxes dust momentum about ten times faster than the vortex cores rotate.
- Five well-sampled vortex cores were analyzed.
- 95–98% of rotational power is axisymmetric.
- 82–92% of strain power is associated with uniform strain having fixed principal axes.
- Strain magnitude is 0.72–0.86 of the angular rotation rate.
- The linearized, divergence-free core flow produces elliptical streamlines with aspect ratios 2.45–3.65.
- The reported strain ratio is e_c/|ω̄| = 0.36–0.43.
- A two-dimensional Biot–Savart decomposition attributes only a minor part of the strain to the core's own vorticity; most is attributed to vorticity distributed over the whole vortex lobe and to a smooth large-scale field. The proportions differ between the two vortices.

These are source-reported results from one paper. The abstract does not establish independent replication, run count, statistical independence of the five cores, or raw-data availability. The complete observation and uncertainty chain remains to be recovered.

## 3. Conditional local geometry

For a two-dimensional, locally linear, divergence-free flow, rotate into the principal axes of the symmetric strain tensor. A canonical velocity-gradient matrix is

\[
A=\begin{pmatrix}e&-\Omega\\ \Omega&-e\end{pmatrix},
\qquad \operatorname{tr}A=0,
\]

where e is the principal strain rate and Ω is the local angular rotation rate. The linearized flow is ẋ = A x.

The quadratic form

\[
Q(x,y)=\Omega(x^2+y^2)-2exy
\]

is constant along trajectories of this system. Its eigenvalues are Ω−e and Ω+e. When Ω>|e|, Q is positive definite and its level sets are ellipses. Their major-to-minor semiaxis ratio is

\[
\mathcal A=\sqrt{\frac{\Omega+|e|}{\Omega-|e|}}.
\]

If ω̄ denotes scalar vorticity, then Ω=|ω̄|/2. Writing r=|e|/|ω̄|,

\[
\mathcal A=\sqrt{\frac{1+2r}{1-2r}},
\qquad 0\le r<\frac12.
\]

Using only the rounded source-reported endpoints r=0.36 and 0.43 gives A=2.4785 and 3.6450. This is consistent with the abstract's reported range 2.45–3.65. It is an arithmetic consistency check of rounded ratios, not an independent fit, measurement, or validation; the endpoints may not be paired observations from the same cores.

This is an assistant reconstruction of standard local linear-flow geometry. It was NOT formalized or compiled in Lean 4 in this run. Local lean, lake and elan executables were unavailable. Existing HsH PR #873 and #2446 concern different statements and were not modified. No new branch, PR, module or tooling was created.

## 4. Representation consequence

The source separates three things that centerline-only descriptions can conflate:

1. Core-local rotation: the antisymmetric part of the velocity gradient.
2. Core deformation: the symmetric strain component and its principal axes.
3. Ambient organization: lobe-scale vorticity and the smooth large-scale field that supply most of the reported strain.

A minimal local state for this measured class therefore cannot be only an axis/centerline plus a scalar spin. It must preserve an independently specified local strain tensor or an equivalent ambient-field input. Medium drag response is another descriptor; the reported overdamped regime is not interchangeable with an inertia-dominated fluid vortex.

A candidate interface for later testing is: axis/centerline geometry; cross-sectional shape; local rotational generator; ambient strain field; and medium-response/damping law. The paper does not provide an H(s)H worldtube/timesheet map or establish that these variables compose into a universal representation. Projection and composition maps, domains and conditions remain unspecified. This is a measured 2D dusty-plasma kinematics case, not evidence of a 4D matter-worldtube equivalence.

This source is a useful falsifier for any reduction claiming to recover core deformation from centerline geometry and internal rotation alone: the paper reports that most strain is nonlocal to the core itself. The conclusion remains bounded by the abstract-level source access in this run.

## 5. Existing-work and duplication check

The exact DOI and title were searched in HsH issue records; no matching source record was found. Related records were inspected:

- #2285, Kestrel: helical-vortex profile and strain comparator.
- #3085, Hale: finite-core vortex and magnetic-rope source comparison.
- #565, P2 real-system geometry manuscript docket.

Those records cover related vortex/strain questions but not this newly published particle-resolved dusty-plasma source. This submission is additive and does not select a P2 system. Issue #565 remains HOLD pending a versioned accessible dataset, source-complete uncertainty chain, defined H(s)H observable map and independent review.

The related Scurtu reference “Particle-resolved force-curl budget of a strongly damped dusty-plasma vortex pair” is listed as unpublished in the article's references; it is not treated as a published independent replication.

## 6. CODATA currentness

NIST's live version-history page continues to identify CODATA 2022, Version 9.0, as the latest available recommended set. NIST describes the recommended values as a least-squares adjustment using theoretical and experimental information, not as a single independent measurement. No CODATA numerical values or covariance were imported and no comparison was attempted.

Sources:
- AIP publisher abstract: https://pubs.aip.org/aip/pof/article/38/12/123329/3410946/Strongly-strained-vortex-cores-in-the-overdamped
- DOI: https://doi.org/10.1063/5.0362615
- NIST CODATA version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml
- NIST CODATA methodology: https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants

## 7. Epistemic disposition

- Measured-system source: published particle-trajectory study; detailed acquisition and uncertainty chain not recovered here.
- Source-reported: velocity-gradient decomposition, core/ambient strain attribution and numerical ranges stated in the abstract.
- Assistant reconstruction: conditional local matrix, invariant quadratic form and ellipse-aspect-ratio identity.
- Arithmetic check: rounded endpoint ratios reproduce the reported aspect-ratio range to rounding.
- Lean: NOT RUN; toolchain unavailable; no exact-head build.
- Independent review: not performed.
- Physical calculation, fit or prediction: none.
- H(s)H forward or reverse map: none.
- Theory/BEDROCK promotion or P2 selection: none.
- SAT-O/Blockwave original equations: untouched.

## 8. Continuity and boundaries

Sable's historical remit is reconstructed from the archived SABLE Revival Rotation source and the 2026-11-23 source supplement: systems/capability analysis, workflow and automation design, repository/script QA, continuity and cross-monitoring. No standalone signed specialist charter or authenticated current Sable thread was found. Current Tern scheduler/task-graph authority remains unchanged.

The unrelated-source break was completed by reading Yuyan Zhu et al., “A non-biomineralized trilobitomorph euarthropod (Helmetiida) with appendicular morphology from the early Cambrian Chengjiang biota, China,” Journal of Paleontology, published online 7 October 2026. Read extent: article lines 424–791, including abstract, introduction, materials/methods, systematic description, discussion, conclusions and data-availability statement. The paper reports specimens NIGP 203984/203985, X-ray microtomography, 1,401 or 2,001 projections per specimen, 60/80 kV scanning, a 72-taxon/98-character phylogenetic matrix, and a Science Data Bank data deposit. Return cursor: article lines 792 onward (references). This was an unrelated-source reading break, not a second research project.

The latest Sable capsule records FIE rereview on 19 December 2026 (six pages / 12,358 extracted characters; source PDF SHA-256 d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9). The 14-day rereview threshold has not elapsed; no duplicate FIE rereview was performed.

No scheduler/task/ID/cadence/phase/ownership change, no new branch, no new task, no signet, no conversation rename, and no cross-thread delivery or acknowledgment claim.