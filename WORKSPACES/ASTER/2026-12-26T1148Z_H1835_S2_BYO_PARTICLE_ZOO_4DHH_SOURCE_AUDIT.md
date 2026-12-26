# BYO / Particle Zoo / 4DHH source audit
**2026-12-26 · h1835:s2 · Aster routing label · Review**

## Executive finding

The requested early-2026 source recovery succeeded at the document level, but it did **not** recover a validated, source-authenticated SAT master action.

Three different things had been conflated:

1. **BYO Lagrangian Explorer** is a Universal Indicatrix trajectory generator and test protocol. It explicitly leaves the Lagrangian/measure open; it is not itself a Lagrangian.
2. **SAT Particle Zoo Lagrangian** is explicitly tentative. Its first-page note says the formal text is largely LLM-written and that casual language is assumed to be Nathan's dialogue. Its action expressions are candidate scaffolds with undefined functions and coefficients, not a closed predictive action.
3. **4DHH LAGRANGIAN (nolat)** is a 21-page assistant-like reconstruction. It presents a six-block “Unified Blockwave Action” but supplies no explicit block densities, derivation, or coherent metric signature. It repeatedly declares the theory “locked” while relying on retired lattice/Z3 assumptions and unsupported numerical closures.

The two-page CORE PACK contains a “Master SAT Lagrangian” line, but its symbols and types are not defined sufficiently to vary it. Its authorship/date are unresolved.

## Mersearch provenance

Existing request: `aldus-h1832-s2-byo-particle-zoo-lagrangian-source-recovery-20261226t0843z-001`.

- Workflow: [#51923588791](https://github.com/Satobloc/HsH/actions/runs/51923588791), job `160536377339`: **completed success**; all 12 substantive steps succeeded.
- Mersearch stable ref: `mersearch-stable-1.0`, commit `14ecd4c60a6b2a514759a8575982bd62c529b48f`.
- Source commits: SAT archive `3aad940899204b212377e94a90f0d42c5542a5b8`; HsH request checkout `4348da96699203211fdf85552331ece110e4e7af`; HSH_RESOURCES `3b2fedb387797d122f3a1e3a68eb65819d51f00a`.
- Coverage: 26,400 files; 24,875,459 records; 2,366 lexical hits; 525 distinct paths. Root counts: archive 678, HsH 1,606, resources 82.
- Manifest blob: `94a6ed11b56ca0c09e343e463547d087fe91ac6f`.
- Markdown receipt blob: `15a1fdf29ef649101993ef1b8aadab4e261e3ea9`.
- JSON receipt blob: `123d7f5c15b397faa8124cbd2c485d339017fc85`.
- Raw-results SHA-256: `cefff7cb480e71a9de157c9ad01e6090dece52af1a4d21d681f6a927e2448fea`.

The manifest records a runtime-only hotfix: the stable script omitted TOOL_NAME/TOOL_VERSION definitions. The workflow injected those definitions into the runtime copy; the stable branch itself was unchanged. The raw result files remain withheld; the compact receipt is a bounded navigation record, not an exhaustive source list. The 2,366 hits are not 2,366 independent sources.

## Directly read Library artifacts

### BYO Lagrangian Explorer

Two copies of `SAT EARLY 2026 — BYO LAGRANGIAN.txt` were read; their extracted text is identical. The document defines:

`y^\mu(\lambda)=r(\lambda)R^\mu{}_{\nu}(\lambda)x_0^\nu`, with (R\in SO(4)), and describes six coordinate-plane rotations.

It then says the user may plug in their own functional:

`S=\int_0^L\mathcal F(X,X',X'',\ldots)\,ds`.

The document expressly calls UI a **generator of trajectories** and leaves the “measure” open. Its title is therefore not evidence that it contains the SAT action.

Its three proposed tests are not all mathematically sound:

- The radial vacuum path (r(\lambda)=\lambda, R=I) is a ray through concentric spheres, not a geodesic on one fixed (S^3_R).
- The printed (S^3) geodesic equation has a sign/variable error (see proof below).
- Applying the (S^3) Laplace–Beltrami operator “to a closed path” and expecting hydrogenic (1/n^2) energies is not a defined spectral problem.

### CORE PACK

Two two-page copies were read. The displayed candidate is:

[
L_{SAT}=\sum_{i,o}\left[
\frac12\mu_i\left|\frac{d\lambda}{dH}\right|^2
+\sum_j\kappa F_{\rm braid}
+\alpha\left(\frac{d\lambda}{dH}\cdot T\right)^2
+V_{\rm geom}(\lambda)
\right].
]

As written, this is not yet a well-typed action:
- (d\lambda/dH) is scalar if (\lambda,H) are scalar, so its dot product with (T) is undefined unless a vector-valued derivative or scalar (T) is specified.
- (F_{\rm braid}), (V_{\rm geom}), index domains, fields, measure, dimensions, and boundary conditions are absent.
- The separate (L_u=\int[\frac12(\partial u)^2+U(u)]d^4x) has no declared field type, metric/sign convention, or potential definition.
- The source gives (\Omega=(\partial_\lambda R)R). For (R\in SO(4)), the standard body/spatial angular-velocity generators are (R^{-1}\partial_\lambda R) or ((\partial_\lambda R)R^{-1}), depending on convention. The missing inverse cannot be silently repaired in a verbatim transcription.

No author/date or original equation lineage was established for this two-page compilation.

### SAT Particle Zoo Lagrangian

The 114-page PDF is marked **TENTATIVE**. Its page-one note says the formal text is largely LLM-written; it does not authorize attribution of the formal equations to Nathan Direct.

It contains, among other proposals, an elastic-curve functional and a later multi-filament skeleton with kinetic, pair-interaction, timewave and triple-interaction terms. The functions (f_{\rm braid}), (g_\theta), the interaction kernels, field types, measures and coefficient dimensions are not completely specified. It is not a closed action from which unique predictions follow.

Its (S^3) spectral discussion equates unrelated quantities: scalar-harmonic eigenvalues (\ell(\ell+2)/R^2) on the round three-sphere do not automatically give hydrogenic (1/n^2) energy levels. The eigenvalue grows quadratically with (\ell), and the (\ell=0) scalar mode has eigenvalue zero. A Coulomb-type potential and a fully specified operator/domain would be needed for a hydrogen-spectrum claim.

### 4DHH LAGRANGIAN (nolat)

One 21-page copy was read completely; another Library copy was unavailable for reading and was not retried.

The PDF's opening action is only a placeholder:

[
S_{UI}=\int_M d^4x\sqrt{-g}\,\mathcal L_{SU(2)}[g,\partial g,\dot g].
]

The six-block “Master Lagrangian” is likewise a sum of undefined blocks. No explicit kinetic, interaction, constraint, or measure terms are provided.

Additional source defects:
- The text calls the metric signature ((++++)) on p.14 and ((-+++)) on p.16.
- It uses (\sqrt{-g}) while also claiming the all-positive Euclidean signature.
- It defines an ensemble co-metric as an average of Euclidean tangent outer products and then claims its inverse is Lorentzian.
- It uses (F_{ij}=[A_i,A_j]) without the derivative terms required for a general nonconstant connection.
- It repeatedly asserts lattice, (Z_3), and (Q\leq3) locks, which are not current premises and must not be imported unless independently forced by geometry.

## Mathematical checks

### 1. BYO geodesic equation is impossible at nonzero speed

The historical equation is:

[
X''+\frac{(X''\cdot X)}{R^2}X=0.
]

For a curve on a round Euclidean (S^3_R\subset\mathbb R^4), parameterized by arclength:

[
X\cdot X=R^2,\qquad X'\cdot X'=1.
]

Differentiating twice gives:

[
X\cdot X''=-1.
]

Substituting this into the historical equation gives (X''-X/R^2=0), hence (X\cdot X''=+1), a contradiction.

The correct extrinsic equation for an arclength-parameterized great circle is:

[
X''+\frac{1}{R^2}X=0,
]

or, for constant parameter speed (v=|X'|):

[
X''+\frac{|X'|^2}{R^2}X=0.
]

This is an algebraic contradiction under explicit Euclidean-sphere and arclength premises, not a physical measurement.

### 2. Existing Lean formalization found; exact-head execution still missing

Existing [PR #3235](https://github.com/Satobloc/HsH/pull/3235), branch `sat-formalism-lean-gates-fixed-2026-12-11`, already contains:
- `historicalUIGeodesicEquation_forces_zero_speed`;
- `euclideanSphereGeodesicEquation_satisfies_sphere_constraint).

Current PR head: `ff8b876c18816b0eae9419d6aebfd2106373bfae`. Current source file blob: `f49edc16d5d67a262496299439dcc956f52dc55b`.

The current source contains explicit proof scripts, but the current head has **no recorded workflow run** (commit-workflow lookup returned zero runs). The PR description's earlier run `48852687574` was on older head `db686fedf9cc58b94eeacfff505568984923ec87`; it reported the module build and an overall library failure elsewhere, with an older `sorryAx` report for the corrected-equation declaration. Do not treat that older run as verification of current head. Exact-head Lean compile and axiom readout remain outstanding. No source branch was modified.

### 3. Statistical inverse cannot create Lorentzian signature from Euclidean second moments

Under the PDF's stated Euclidean premise, with nonnegative ensemble weights:

[
C=\sum_a w_a v_a v_a^{\mathsf T},\qquad w_a\geq0.
]

For every real vector (z),

[
z^{\mathsf T}Cz=\sum_a w_a(v_a^{\mathsf T}z)^2\geq0.
]

Thus (C) is positive semidefinite; if invertible, it is positive definite, and (C^{-1}) is also positive definite. It cannot have Lorentzian signature ((-+++)). A negative direction would require an additional premise (indefinite weights/metric, complexification, or another construction), not follow from the stated Euclidean average. This is a proof candidate for the existing Lean project, not yet compiled.

### 4. Most explicit candidate action in the retrieved conversation

A July 17 user-role message asks “What do you think of this formulation?” and pastes a recursive H(s)H proposal. It is a review candidate, not authenticated Nathan Direct. Two subsequent user-role messages paste a more explicit worldtube action, also presented as responses for review:

[
S=\sum_a\int d\tau\,ds\left[
\frac{\mu_0}{2}|\partial_\tau X_a|^2
-\frac{T_0}{2}|\partial_s X_a|^2
-\frac{\kappa}{2}|\partial_s^2 X_a|^2
\right]
-\frac12\sum_{a\ne b}\int d\tau\,ds\,ds'\,
V_{ab}(|X_a(s)-X_b(s')|).
]

Conditional on fixed temporal endpoints and periodic or clamped spatial boundary conditions, its variation gives:

[
\mu_0\partial_\tau^2X_a
-T_0\partial_s^2X_a
+\kappa\partial_s^4X_a
+\sum_{b\ne a}\int ds'\,
\nabla_{X_a}V_{ab}=0.
]

For a homogeneous uncoupled linearization (or vanishing interaction Hessian):

[
\omega^2(k)=\frac{T_0}{\mu_0}k^2
+\frac{\kappa}{\mu_0}k^4.
]

If the interaction Hessian is nonzero, it adds a gap/coupling operator; the displayed dispersion is not universal. Dimensional consistency requires (\mu_0:[M L^{-1}]), (T_0:[M L T^{-2}]), (\kappa:[M L^3 T^{-2}]), and (V_{ab}:[M T^{-2}]) for the stated double-arclength measure. The source itself calls the coefficient identifications hypotheses and (T_{eff}/\rho_{eff}=c^2) an empirical calibration. Its high-(k) group velocity grows without bound in the continuum model, so it is not Lorentz invariant in the UV.

This is the most explicit mathematical candidate recovered in this pass, but its provenance is assistant-like/pasted and its interaction kernel is unspecified. It must not be promoted as the original SAT action.

## Attribution and governance

A direct Nathan user message on 2026-09-09 (Morrow/Aldus raw export, message `fed478ad-8022-46b1-a972-ac74bf7d37b2`) says the early-2026 4DHH, BYO, Particle Zoo, Satobloc and notlat materials are the priority mathematical quarry, that they are line-based, and that the lattice remains on hold. This is a source-priority instruction, not validation of every equation in those documents.

Aster's historical raw export has 39 user-role messages and no standalone signed specialist charter. Direct instructions cover geometric solver unification (UI/TX, Whirligig/Donut, spheres, Gendarme/Graticule, superhelices, transformations, nesting and 4D) and source-fidelity review. Current Code Grurple status remains REVIEW FROZEN / CROSS-READ OPEN; no Paper A review was reopened.

Aster's last FIE review is recorded as 2026-12-21; the 14-day threshold has not elapsed. No new FIE review was due.

No physical dataset, measured system, uncertainties, fit, prediction, or independent measurement was introduced. No SAT-O or Blockwave equation was altered. No Lean run was claimed. No theory promotion or public issue publication was made; this is an internal source audit pending exact-head formal verification and independent review.
