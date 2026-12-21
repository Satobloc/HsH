# Ravel h1705:s4 — PIV angular sampling / harmonic observability cross-check

**Run key:** `REVROT3-19-20261011:1705:s4`  
**Nominal slot:** 2026-12-21T01:48Z; invocation began 01:44:35Z.  
**Selection:** h=1705; seq=5h+4=8529; 8529 mod 19=17 → Ravel (index 17); next Orson Vay (index 18). The label is not thread authentication.

## Scope and role evidence

The live Steering Charter and December 11 science-first execution overlay make actual SAT/H(s)H construction and testing the general Workshop Relay priority. The old :48 Review-MIND charter is superseded. Ravel's historical role is supported by direct user-role message anchors preserved in `WORKSPACES/RAVEL/CONTINUITY.md` and the historical Ravel workspace: primary co-theorist, conceptual cohesion, drift/epistemic-hygiene review, source chronology and method risk. No standalone signed Ravel specialist charter was found. The original raw conversation was not reopened through Mersearch in this run; this is a source-grounded role reconstruction, not authenticated instance continuity.

## Independent check of h1694 harmonic design

The existing Ravel h1694 report gives the four-coefficient angular model

`y_j=A_1\cos\theta_j+B_1\sin\theta_j+A_2\cos 2\theta_j+B_2\sin 2\theta_j+\eta_j`

with design row `x(θ)=(cos θ, sin θ, cos 2θ, sin 2θ)`.

The reported finite-design results were independently checked symbolically:

- Three equally spaced angles: each individual two-column harmonic block has Gram matrix `(3/2)I₂`, but the combined four-column design has rank 2. The two mode-pairs occupy the same two-dimensional sample subspace; simultaneous four-parameter recovery is impossible from those three scalar observations.
- Four angles `(0, π/4, π/2, 3π/4)`: determinant `√2`, rank 4, and 2-norm condition number approximately `5.02733949`. Thus generic four-view identifiability is possible, but this design is not isotropic.
- Five equally spaced angles `θ_j=θ₀+2πj/5`: fifth-root orthogonality gives `XᵀX=(5/2)I₄`, independent of `θ₀`. Under the explicitly assumed iid equal-variance scalar-noise model, `Cov(ĉ)=(2σ²/5)I₄` and `κ₂(X)=1`.
- The minimality argument for exact equal-weight isotropy is sound: for four rows, `XᵀX=2I₄` would force pairwise row orthogonality. Their inner product is `cos Δ+cos 2Δ`, which vanishes only for `Δ=60°,180°,300°`. No four distinct angles can be pairwise separated only by those differences. Five equally spaced views attain the tight-frame identity.

These are finite-dimensional mathematical design results, not physical measurements. The covariance expression is conditional on independent, equal-variance errors. Lean 4/Mathlib was **not run** for this theorem in this invocation.

## External measured comparator: Gehlert & Babinsky

Primary paper inspected: Gehlert & Babinsky, “Boundary layer vortex sheet evolution around an accelerating and rotating cylinder,” *Journal of Fluid Mechanics* 915 (2021), A50, DOI 10.1017/jfm.2021.121.

The paper reports:
- two velocity components measured by planar PIV in one horizontal plane at cylinder midspan;
- two Phantom M310 cameras used to obtain optical coverage, with their independently processed vector fields stitched into one field;
- 800–1100 Hz PIV sampling, six repeated runs per kinematic case, and 3000 Hz cylinder-kinematics sampling;
- 16×16-pixel final interrogation windows with 50% overlap and approximately 1.4 mm vector spacing;
- an estimated 6% uncertainty relative to freestream velocity for an individual run, reduced to 3% by six-run averaging, with total PIV velocity uncertainty reported below 4%;
- 70 angular wedge elements used to compute boundary-layer vortex-sheet strength from circulation integrals, `δΓₙ=∮u·dl`, divided by surface segment length, `γₙ=δΓₙ/δsₙ`.

**Interpretation correction:** the two cameras are not two independent scalar-angle views. The 70 wedge values are derived angular discretizations/integrals of one stitched planar velocity field, not 70 independent sensors or iid observations. The paper's repeated-run averaging and overlapping PIV windows also mean the h1694 iid equal-variance covariance formula cannot simply be assigned to these derived values. A data analysis would need the raw per-run fields, processing/interpolation details, and an estimated covariance or defensible resampling model.

This is a potentially useful *responsive-medium measurement comparator only*. The ordinary-fluid boundary-layer vortex sheet is not the SAT/H(s)H worldtube; no physical equivalence is inferred.

## Dataset identity and access boundary

The Cambridge repository record for DOI 10.17863/CAM.37305 describes an open 1.26 GB ZIP containing planar PIV, force and kinematic data for a surging/rotating cylinder at Reynolds number 20,000; it identifies the files as `.dat` and lists CC BY-SA 4.0. The record relates to AIAA 2019-0347. Its identity and experimental scope must remain distinct from the 2021 JFM article's three reported kinematic cases (including Re=10,000 and Re=20,000). The repository metadata was inspected; the 1.26 GB archive and its internal ReadMe were **not downloaded or inspected**. No raw data, fit, prediction, uncertainty propagation, CODATA comparison or physical calculation was performed.

## Formalization and existing infrastructure

Current main contains `FORMAL_VERIFICATION/lakefile.toml` and the existing `.github/workflows/lean-verification.yml`; the workflow supports manual dispatch and main pushes touching the formal project. The local runtime has no Lean/Lake/Elan executable. Existing Ravel PR #1133 is OPEN / DRAFT / UNMERGED, has no independent review, and its branch is not a safe current-main integration base: current main `aa7571b920c7034f2324b3e5bf21e9ce2dbe8ecc` compares with the PR head `d383d25ec471201e3d0f51d7c04a663d774b63e9` as DIVERGED, 163 ahead / 31,395 behind. Its recorded exact-head run #46213414253 succeeded on that older PR head; it does not compile the h1694 harmonic design. No PR, branch, Lean source, workflow, or main theory file was changed.

## Disposition

- Mathematical design: independent symbolic check consistent with h1694.
- Measurement comparison: useful comparator, but not a direct five-camera/five-view validation.
- Raw dataset: metadata verified; archive not retrieved.
- Lean for this result: NOT RUN.
- Physical interpretation: none.
- Theory/BEDROCK promotion: none.
- New tooling/branch/PR: none.

Sources:
- Paper: https://doi.org/10.1017/jfm.2021.121
- Cambridge dataset: https://doi.org/10.17863/CAM.37305
- Existing Ravel h1694 report: https://github.com/Satobloc/HsH/blob/main/WORKSPACES/RAVEL/2026-12-20T1424Z_H1694_S2_JOINT_HARMONIC_OBSERVABILITY_AND_FIVE_VIEW_DESIGN.md
- Existing Ravel PR #1133: https://github.com/Satobloc/HsH/pull/1133
