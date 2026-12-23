# Ravel h1770:s17 — FIE rereview and finite-body projection condition

**Nominal slot:** 2026-12-23T18:24Z  
**Run key:** `REVROT3-19-20261011:1770:s17`  
**Status:** ASSISTANT RECONSTRUCTION / SOURCE REVIEW. No authenticated Ravel instance or thread is claimed.

## 1. FIE source and read extent

Read the complete six-page PDF, pages 1–6:

- Title: `THE FUNDAMENTAL INTUITIONS — EXTENDED 2.pdf`
- PDF SHA-256 recorded in the archive extraction metadata: `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`
- File size: 39,879 bytes.
- Document dates: original `2.FEB.2025`; updated `26.FEB.2026`.
- All six pages were read as page text. No image-only page content was required for this review.
- This is a fresh FIE rereview after the prior Ravel workspace's recorded next-review dates of December 4/8 had passed. Exact prior full-rereview date was not established from the latest Ravel checkpoint; the review is therefore recorded as due by the stale target, without inventing a precise interval.

## 2. What the document actually says

The document's organizing sequence is:

- 0th–2nd intuitions: four-dimensional particle worldlines/filaments, a time-surface wavefront, and particles as their intersections.
- 3rd–6th: reciprocal energy transfer, particle stability, backreaction and curvature of the time surface.
- 7th–8th: physical extension in the fourth dimension, proposed future/past backbleed constrained by tensile/flexural limits, and possible explanations for known deviations.
- 9th–10th: intersection geometry, `theta_4`, helical traces, particle-family interpretation, and constants as emergent geometric/tensional properties.
- Propositions A–C: conditional import of the Standard Model, GR and QM; reciprocal time-surface/filament interaction; and a speculative structural account of backbleed.
- Propositions D–G: bosonic force transfer through the filament network, an aligned vacuum filament lattice, possible string-theory correspondence, and external/internal forces recorded in worldline geometry.
- Extensions A–E: bosonic timesheet, common wave-like mechanism, string-mode correspondence, quantization from holonomy, and single-coil massless/nearly massless excitations.
- Central Dogma: geometrization is acknowledged as a useful map; the major additional step is treating the map as physically real and permitting forces to be transmitted along and between filaments and the timesheet.
- Final tentative idea: photon/neutrino helix oscillation and apparent dimensional “blink-out” as a possible dark-matter interpretation.

The document is predominantly conceptual. It supplies no complete action, field equations, typed geometric maps, constitutive law, parameter-identification procedure, uncertainty model, or quantitative prediction with a specified observational test.

## 3. Source-critical and epistemic review

### Retain as foundational historical commitments, status-preserving

1. A four-dimensional geometric description of particle histories.
2. A distinguished time-related 3D structure interacting with particle histories rather than being merely a passive diagram.
3. Reciprocal coupling/backreaction as a proposed organizing mechanism.
4. Intersection and helical geometry as candidate explanatory structures.
5. A preference for recovering established SM/GR/QM relationships rather than casually replacing them.
6. The ambition to derive constants and particle properties from a smaller geometric construction.

These are conceptual commitments or research directions, not established physical results.

### Retain as explicitly tentative or open

- Energy transfer and backreaction mechanism.
- `theta_4` as a mass-generating observable.
- Helical morphology as a mapping of spin/flavor or QCD structure.
- Bosonic force transfer as a filament-network phenomenon.
- Holonomy as the source of quantization.
- String-theory correspondence.
- Future/past backbleed and any quantum-scale causality implication.
- Photon/neutrino helix identification and dark-matter “blink-out”.

The text does not provide a derivation or independent observation that upgrades these propositions.

### Historical directions not imported as current premises

- Proposition E's aligned vacuum-filament lattice is not a current premise. Live BEDROCK preserves HSUCV lattice as a historical direction eligible for re-encounter, not an active commitment.
- The bipartite/tripartite language in Pillar Four does not define a Z3 fusion gate. No Z3 gate is inferred from it.
- “Same equations” for fermions, bosons, gravity and time (Extension B) is an analogy/proposal, not an equation identity. It needs typed state spaces, maps, domains, dynamics and observable correspondence.
- “Backbleed” is not a causal mechanism until a causal structure, admissible propagation, boundary/initial conditions and discriminating observable are specified.
- The photon/neutrino/dark-matter proposal remains a speculative historical hypothesis, not an empirical explanation.

### Central Dogma: the key epistemic distinction

The document itself identifies the leap: a worldline/time-surface map may be useful without being a physical substrate. Treating the geometrization as physically real is an additional hypothesis. The current BEDROCK's status-preserving inheritance rule is consistent with retaining this historical ambition while refusing to promote it by restatement.

## 4. Reconciliation with current BEDROCK

Current BEDROCK (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`) states:

- FIE → SAT → H(s)H is an ancestry, not a replacement chain.
- H(s)H is a proposed worldtubification of SAT, with inherited epistemic status preserved.
- The current tentative foundational particle picture is the Kerr-ER-Pauli exclusion construction of a twisted vacuum worldtube.
- H(s)H translation does not certify mathematical derivation or empirical validation.
- HSUCV lattice and Z3 fusion gate are historical directions, not active commitments.
- The primary current priority is stepwise calculation of SAT, followed by H(s)H conversion.

Accordingly, the old FIE language “particle = intersection of worldline and time wavefront” is retained as an ancestry-level picture, but not silently equated with the current twisted-vacuum-worldtube construction. A map between the descriptions is not supplied by FIE. Likewise, FIE's “filament” wording is historical; current object naming must follow BEDROCK's worldtube/Kerr terminology where appropriate.

The positive-definite (++++) construction is a later current framework. FIE itself does not specify a metric signature, so no signature is retroactively attributed to it.

## 5. Mathematical requirements exposed by the rereview

The FIE commitments become calculable only after specifying:

1. A typed carrier/worldtube domain and a separately typed timesheet family.
2. An explicit intersection or overlap map and its rank/transversality conditions.
3. A response/interaction operator if the timesheet is an interacting bulk rather than a passive slice.
4. A conserved or otherwise specified exchange quantity with units and boundary terms.
5. A backreaction map from worldtube state to timesheet geometry.
6. A causal/retarded prescription before interpreting any past/future coupling.
7. An observable map from the proposed geometry to measured quantities.
8. A forward prediction and a reverse-identifiability test, each with explicit assumptions.

No such maps or laws are supplied by the six-page FIE document. This is a source-gap inventory, not a rejection of the underlying research programme.

## 6. Finite-body projection: new conditional derivation

The NIST/BIPM torsion-balance paper provides a measured geometry where a point-mass projection fails to preserve the relevant angular observable.

For centered source and test mass measures `mu_s`, `mu_t`, total masses `M_s`, `M_t`, and center separation `R n`, define the normalized relative second-moment tensor:

`C_ij(phi) = (M_s M_t)^(-1) int int (x-y)_i (x-y)_j dmu_s(x)dmu_t(y)`.

For bounded relative support `|x-y|<=a<R`, the Newtonian interaction expansion is:

`U(R,phi)=-(G M_s M_t/R)[1+(3 n^T C(phi)n-tr C(phi))/(2R^2)+O(a^3/R^3)]`.

For fixed center separation and direction, the leading body-rotation torque correction is:

`Delta tau_z = (G M_s M_t/(2R^3)) d/dphi[3 n^T C(phi)n-tr C(phi)] + O(G M_s M_t a^3/R^4)`.

The point-mass projection preserves total mass and center of mass but sets all higher moments to zero. It preserves the leading torque only when the angular derivative of the quadrupole contraction vanishes; exact preservation additionally requires the relevant higher-moment contributions not to move or create extrema.

This is a conditional assistant derivation from the standard exterior Newtonian multipole expansion. It is not an equation from FIE, Nathan Direct, or the NIST paper, and it has not been Lean-formalized.

## 7. NIST geometry and numerical audit

Source: Schlamminger et al., *Metrologia* 63 (2026) 025012, published 2026-04-16, DOI 10.1088/1681-7575/ae570f.

Published mean radii and outer radii:
- `R_t=120.0315 mm`
- `R_s=213.9642 mm`
- `b_t=27.481 mm`
- `b_s=58.987 mm`

Derived:
- `R_s-R_t=93.9327 mm`
- `b_t+b_s=86.468 mm`
- nominal radial clearance proxy before offsets/cutouts: `7.4647 mm`
- combined-extent ratio: `(b_t+b_s)/(R_s-R_t)=0.9205314`

The ratio is not small. The multipole expansion above is not used as a quantitative truncation for this apparatus; full finite-body numerical integration is required.

NIST Table 10 no-disk values:
- finite masses: `Gamma_max=0.485099`
- point masses: `Gamma_max=0.457999`

The point-mass value is 5.58649% lower relative to the finite-mass value; equivalently, the finite-mass value is 5.91704% higher relative to the point-mass value.

The previously computed point-mass angular-extrema separation is `53.0148600133 degrees`; the paper reports the experimentally located operating separation as `37.67 degrees`. Difference: `15.3448600133 degrees`.

These are apparatus-specific results. They show that this point-mass projection does not preserve this apparatus's angular observable. They do not challenge Newtonian gravity or establish an H(s)H effect.

## 8. Formalization and evidence status

- No Lean executable was available in this runtime; Lean was not run.
- Existing Ravel PR #1133 remains OPEN / DRAFT / UNMERGED on `research/ravel-carrier-slice-reconstruction-20261031t0212z`, based on `infra/lean4-verification-20261023`. Its existing theorems do not formalize the multipole expansion above.
- No new branch, PR, module, physical fixture, data-free physical calculation, fit, H(s)H prediction or independent validation.
- No theory/BEDROCK promotion.
- Public issue-publisher submission for this note remains pending; no duplicate issue was created.

## Return cursor

`REVROT3-19-20261011:1770:s17 / RAVEL_LABEL_ONLY / ORSON_VAY_NEXT / FIE_PDF_READ_PAGES_1_6 / FIE_REREVIEW_COMPLETE_SOURCE_STATUS_PRESERVED / FINITE_BODY_MULTIPOLE_CONDITION_DERIVED / NIST_EPSILON_0.9205314_NOT_SMALL / POINT_MASS_OBSERVABLE_FAILURE_APPARATUS_SPECIFIC / LEAN_NOT_RUN / PR1133_OPEN_DRAFT_UNMERGED / NO_THEORY_PROMOTION / PUBLIC_ISSUE_PENDING`
