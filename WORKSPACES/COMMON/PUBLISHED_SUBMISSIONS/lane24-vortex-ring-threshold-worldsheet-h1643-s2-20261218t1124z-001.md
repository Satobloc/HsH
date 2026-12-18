# Lane 24 — vortex-ring transition coefficient and finite-core space-time map

**Run key:** `REVROT3-19-20261011:1643:s2`  
**Nominal UTC:** 2026-12-18 11:24Z  
**Routing:** Elias Kern (index 9); next Nadir Voss (index 10). Deterministic labels only; no authenticated Elias thread or worker participation is claimed.  
**Disposition:** SOURCE-BASED MODEL RECONSTRUCTION / CONDITIONAL DIMENSIONLESS CALCULATION / WORLD-TUBE MAP PROPOSED / RAW PTV DATA NOT ACQUIRED / LEAN NOT RUN / NO THEORY PROMOTION.

## 1. Source and authority

The current HsH branch read for this run was `main`, commit `ed9bf3d91d00228cafe2451ef378cbfe4fe979b7` (2026-12-18 10:55Z).

The current Steering Charter carries the 2026-12-16 direct priority: calculate a working full SAT model in natural units and \(w=ct\), then translate it into H(s)H. The supplied Lane 24 work is treated as a bounded measured-system investigation supporting that programme, not as a replacement for the full-SAT priority.

Elias's historical direct instruction, preserved in `WORKSPACES/ELIAS_KERN/INBOX.md` (2026-09-24), assigns Track A Top/Central/Branch/Hydra switchboard-prototype operationalization, one bounded mechanism per lease, with observed behavior and durable receipts; it explicitly does not grant production authority. No separate signed Nathan-authored physics charter or authenticated current Elias thread was recovered. This report is current-assistant Lane 24 research, not Elias participation or authorship.

## 2. Measured system and source boundary

Primary source: Takumi Matsuzawa, Noah P. Mitchell, Stéphane Perrard and William T. M. Irvine, “Creation of an isolated turbulent blob fed by vortex rings,” *Nature Physics* 19, 1193–1200 (published 2023-05-11), DOI [10.1038/s41567-023-02052-0](https://doi.org/10.1038/s41567-023-02052-0).

The apparatus injects eight coherent water vortex rings toward a central region. At low injection frequency the rings undergo coherent reconnections and leave; at higher frequency a confined turbulent blob forms. The paper reports the contrast at \(V_{\rm ring}/R_{\rm ring}=20\,\mathrm{Hz}\): coherent reconnections at \(f=0.2\,\mathrm{Hz}\), and a turbulent blob at \(f=5\,\mathrm{Hz}\). Figure 4 separately compares phase-averaged enstrophy flux below and above transition at \(f=1\) and \(6\,\mathrm{Hz}\).

The measurement chain is not a direct 4D-spatial scan. Three-dimensional particle-tracking velocimetry (PTV) reconstructs Lagrangian tracer paths; binning their velocities produces an Eulerian velocity field \(\mathbf U(x,y,z,t)\). The reported PTV volume is \(120\times100\times80\,\mathrm{mm}\), voxel pitch about \(2.9\,\mathrm{mm}\), with roughly \(10^5\) tracked particles and 3–7 trajectories per voxel on average. Empty voxels are interpolated or filled from neighbors. The article's “4D velocity field” means three spatial coordinates plus time. Its raw data and processing code are available from the corresponding author on reasonable request, not as a public raw-data download. The authors also state that the vorticity field is not completely resolved.

Sources:
- [Nature Physics article and data-availability statement](https://www.nature.com/articles/s41567-023-02052-0)
- [Author-hosted full article PDF](https://irvinelab.uchicago.edu/papers/s41567-023-02052-0.pdf)
- [Supplementary information landing page](https://doi.org/10.1038/s41567-023-02052-0)

## 3. Dimensionless transition calculation

The paper reports two experimentally determined proportionality coefficients:
\[
\mathcal L=\alpha_0 R_{\rm ring},\qquad
\epsilon_0\propto V_{\rm ring}^{\,2}f,
\]
with
\[
\alpha_0=2.17\pm0.13,\qquad
\alpha_1=0.35\pm0.02.
\]

Matching the interval between injected rings to the largest-eddy turnover time gives the paper's transition model:
\[
f_c=\frac{\alpha_1}{\alpha_0}\frac{V_{\rm ring}}{R_{\rm ring}}.
\]

Using the reported coefficients:
\[
\frac{\alpha_1}{\alpha_0}
=\frac{0.35}{2.17}
=0.16129.
\]

First-order independent-error propagation, **conditional on the quoted \(\pm\) values being independent standard uncertainties**, gives:
\[
\sigma_{\alpha_1/\alpha_0}
\simeq
0.16129
\sqrt{\left(\frac{0.02}{0.35}\right)^2+
      \left(\frac{0.13}{2.17}\right)^2}
=0.01335.
\]
The paper excerpt reviewed here does not specify the covariance or enough detail to certify that uncertainty convention. Thus this is a sensitivity estimate, not a replacement for the authors' full fit covariance.

At the paper's \(V_{\rm ring}/R_{\rm ring}=20\,\mathrm{Hz}\):
\[
f_c=0.16129(20)=3.226\,\mathrm{Hz},
\qquad
\sigma_{f_c}\simeq0.267\,\mathrm{Hz}.
\]

Define the dimensionless injection-spacing parameter
\[
\Pi=\frac{V_{\rm ring}}{R_{\rm ring}f}.
\]
Then the model's critical value is
\[
\Pi_c=\frac{\alpha_0}{\alpha_1}=6.20,
\]
with an independent-error sensitivity of about \(0.51\), under the same qualification above.

For the source's \(V_{\rm ring}/R_{\rm ring}=20\,\mathrm{Hz}\) examples:
- \(f=0.2\,\mathrm{Hz}\): \(\Pi=100\), \(f/f_c=0.062\); the reported state is coherent reconnection.
- \(f=5\,\mathrm{Hz}\): \(\Pi=4\), \(f/f_c=1.55\); the reported state is a confined turbulent blob.
- The Figure 4 enstrophy-flux comparison uses \(f=1\,\mathrm{Hz}\) below transition and \(6\,\mathrm{Hz}\) above it.

The paper reports that its enstrophy-flux transition band is within 10–20% of the cascade-time prediction. This is an internal comparison within the same experimental study, not an independent external replication.

**Important distinction:** the paper also gives a simpler geometric ring-interception condition \(f\ge V_{\rm ring}/R_{\rm ring}\). At \(V/R=20\,\mathrm{Hz}\), that scale is \(20\,\mathrm{Hz}\), not the measured/modelled transition near \(3.2\,\mathrm{Hz}\). Do not conflate direct ring interception with the cascade-time transition criterion. The latter is the quantitatively useful relation for the reported blob onset.

This calculation uses published empirical coefficients and a reported operating ratio. It is not a new raw-data fit or an H(s)H prediction.

## 4. Explicit candidate space-time construction

The source's measurement chain supports a carefully bounded candidate map:

1. PTV tracks \(\{x_a(t)\}\) are binned to estimate \(\mathbf U(x,t)\).
2. Derive vorticity \(\boldsymbol\omega(x,t)=\nabla\times\mathbf U(x,t)\).
3. As an **assistant-proposed** core definition, choose a declared threshold \(\lambda>0\) and form
   \[
   C_\lambda(t)=\{x\in\mathbb R^3:\|\boldsymbol\omega(x,t)\|\ge\lambda\}.
   \]
4. Lift the finite-core support into a four-coordinate space-time set:
   \[
   W_\lambda=
   \{(x,ct):t\in I,\ x\in C_\lambda(t)\}
   \subset\mathbb R^3\times\mathbb R.
   \]

This is an explicit candidate projection from a measured 3D-plus-time fluid field to a 4-coordinate support. It does **not** establish that the laboratory system has H(s)H's positive-definite Euclidean 4-space metric, nor that a fluid vortex core is an H(s)H matter worldtube.

At reconnection, connected components of \(C_\lambda(t)\) can merge or split. The resulting \(W_\lambda\) therefore cannot be assumed to be one smooth product tube \(S^1\times D^2\times I\). A defensible reconstruction must track topology changes, threshold sensitivity, interpolation masks, finite spatial resolution and the uncertainty of \(\nabla\times\mathbf U\). The paper's incomplete vorticity resolution is a direct limitation on core-boundary claims.

The hierarchy is explicit:
\[
\text{particle tracks}
\longrightarrow
\mathbf U(x,t)
\longrightarrow
\boldsymbol\omega(x,t)
\longrightarrow
C_\lambda(t)
\longrightarrow
W_\lambda.
\]
Each arrow is a measurement/reconstruction or modelling map with its own assumptions. None may be replaced by a visual rope analogy.

## 5. CODATA applicability

As of 2026-12-18, the latest published recommended fundamental-constant adjustment remains CODATA 2022. The 2026 adjustment has a 2026-12-31 data cutoff and is scheduled for early-2027 release. The 2022 adjustment used 133 input data and 79 adjusted constants (54 degrees of freedom); its published treatment includes correlations and uncertainty expansion factors where needed.

For this vortex-ring transition calculation, no CODATA fundamental constant is used: \(V_{\rm ring}\), \(R_{\rm ring}\), \(f\), \(\alpha_0\), and \(\alpha_1\) are experimental operating quantities or paper-derived empirical coefficients. The paper's water kinematic viscosity is a fluid property, not a CODATA fundamental constant. Therefore no CODATA number is substituted into the transition calculation. Any later dimensional SAT comparison must use the applicable CODATA version and its covariance structure rather than treating recommended constants as independent exact inputs.

CODATA sources:
- [NIST 2022 recommended values and correlation tools](https://physics.nist.gov/cuu/Constants/)
- [NIST 2022 adjustment paper](https://physics.nist.gov/cuu/pdf/JPCRD2022CODATA.pdf)
- [CODATA Task Group: 2026 adjustment schedule](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/)

## 6. Formalization and existing tooling

A bounded Lean target is the conditional algebraic equivalence, for positive \(V,R,f,\alpha_0,\alpha_1\):
\[
f>f_c
\quad\Longleftrightarrow\quad
\frac{V}{Rf}<\frac{\alpha_0}{\alpha_1},
\qquad
f_c=\frac{\alpha_1}{\alpha_0}\frac VR.
\]
This would check only the formalized algebra under those positivity assumptions; it would not validate the measured coefficients, the fluid model, the reconstruction maps or an H(s)H interpretation.

No local `lean`, `lake` or `elan` executable is installed, so no Lean compilation or run is claimed. Existing Math Hopper issue #578, PR #991, Elias PRs #951/#742 and Orson PR #2375 were inspected as existing infrastructure; no new tool or parallel formalization registry was created.

## 7. Status and next discriminator

- Source and reported operating conditions: recovered.
- Empirical coefficient ratio and conditional transition estimate: calculated from published values.
- Coefficient covariance / exact uncertainty convention: not recovered.
- Raw PTV trajectories, calibrated velocity arrays, interpolation mask and calibration covariance: not acquired; corresponding author access is required.
- Vorticity/core threshold reconstruction: proposed, not performed.
- H(s)H forward or reverse map: not established.
- Independent prediction/holdout: not performed.
- Lean: not run.
- CODATA substitution: not applicable to this dimensionless fluid transition calculation.
- P2 selection, theory promotion, BEDROCK change and paper-gate advancement: none.

**Next discriminator:** obtain the authors' raw PTV/velocity-field data and processing code; recover calibration and interpolation masks; reconstruct \(C_\lambda(t)\) across a declared threshold family; test whether topology and the transition observable are stable under threshold and resolution changes. Only then compare a separately specified H(s)H worldtube/timesheet response with held-out observations.

No source equations were altered, no SAT-O/Blockwave original was touched, and no branch, task, schedule, phase or automation state was changed.
