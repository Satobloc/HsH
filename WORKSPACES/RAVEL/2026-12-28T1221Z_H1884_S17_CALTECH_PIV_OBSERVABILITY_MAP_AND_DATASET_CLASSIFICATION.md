# Ravel h1884:s17 — Caltech cylinder-wake PIV observability map and dataset classification

**Nominal UTC hour:** 2026-12-28T12:00Z  
**Run key:** `REVROT3-19-20261011:h1884:s17`  
**Routing:** h=1884; seq=5h+2=9422; 9422 mod 19=17 → Ravel (index 17); next Orson Vay (index 18). Deterministic labels only; no instance/thread authentication.

**Disposition:** NEW OPEN EXPERIMENTAL PIV DATASET IDENTIFIED / MEASUREMENT OPERATOR AND 3D LIMIT MADE EXPLICIT / SIMULATION DATASET KEPT DISTINCT / NO RAW BYTES ANALYZED / NO H(s)H IDENTIFICATION OR PREDICTION.

## 1. Source and control preflight

Fetched current HsH `main` controls and current branch head:

- BEDROCK: blob `3b70786aa358ab70f5ebf94ebe668591785d1082`; full file retrieved, controlling current-model and epistemic sections inspected.
- Steering Charter 2026-10-26: `a69832642d2ee1fd724f6fb614eda56b077d7470`; current effective priority/authority reset inspected.
- Three-Paper Campaign: `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; current scope and independent gates inspected.
- New Instance Start Here: `941c51abf7173c453e45f0369c2012f7700d4b91`; controlling startup and geometry-first sections inspected.
- Revival Rotation V3: `50957d2df678cb04c94b7c4a89a737870c14b4db`; fixed ring and thread-first/packet rules inspected.
- Ravel README: `32b2350ab580b4b9dccea9d8ffdcb604786f6ab6`; STATE: `c53a3ea0f21de3a5475aaf588fea5e4bd5e6894f`; CONTINUITY: `666d0c97bbcc71cf9edb5feb54c2ef5833ee67f8`; INBOX: `e1113cc256bda9a8d1d786944fee6e34d996e551`.
- Latest prior Ravel receipt h1876:s17 and report were fetched and read.
- Current `main` head at preflight: `a42ea1ad1cb85b1c6ab1cc8ea3337597eb794214` (latest commit observed 2026-12-28T11:54:08Z).

The Steering Charter's 2026-12-16 science-first SAT/H(s)H priority controls; the Three-Paper Campaign remains a separately gated workstream. BEDROCK's native current geometry remains positive-definite (++++) with no imported Lorentzian premises, no Z3 fusion gate and no assumed Unit Cell lattice. No legacy equation or model family was changed.

Ravel's historical remit is source-grounded from preserved direct user-role messages and check-ins: primary co-theorist; conceptual cohesion and drift/epistemic hygiene; Kerr-associated finite-core/worldtube geometry, section/sweep maps and source-lineage review. No standalone signed Ravel specialist charter was recovered. The current worker label does not authenticate a historical instance or conversation.

## 2. Newly identified measured dataset

Renn, Palmer and Gharib, “Experimental dataset of sub-critical cylinder wake velocity fields,” *Scientific Data* 13, article 1123, published 2026-05-16, DOI `10.1038/s41597-026-07368-z`.

Primary paper: https://www.nature.com/articles/s41597-026-07368-z  
Open full text: https://pmc.ncbi.nlm.nih.gov/articles/PMC13434176/  
Dataset: https://data.caltech.edu/records/g2z1f-nex65  
Dataset DOI: `10.22002/g2z1f-nex65`, CaltechDATA version v2.

This is a genuinely measured water-tunnel dataset, not a Navier–Stokes simulation. It contains 64.8 GB of HDF5 velocity fields and a supplied processing notebook. Six Reynolds-number conditions are represented. The source reports:

- Cylinder diameter D = 9.53 mm.
- Inlet speed range 0.03–0.26 m/s.
- Re conditions: 242±7, 650±10, 910±14, 1280±20, 1890±30, 2520±60.
- PIV interrogation windows 32×32 pixels, 50% overlap.
- Velocity-vector grid spacing 9.388×10^-4 m.
- Each sequence has 100 time steps; each sequence is approximately 2.5–3.5 shedding cycles.
- Two measured in-plane components are stored, u_x and u_y.

The reported Re uncertainties are source values, not reconstructed uncertainties. Their relative sizes range from about 1.54% to 2.89% across the six conditions.

## 3. Explicit observation map and its limit

The physical flow is three-dimensional, while the dataset stores two velocity components from a laser-sheet PIV measurement. A schematic map is:

[
mathbf u(x,y,z,t)longmapsto
left(u_x(x,y,z_0,t),u_y(x,y,z_0,t)ight)
longmapsto 	ext{finite-window PIV estimates}.
]

The first arrow is a plane-restricted two-component observation, not a reconstruction of the full 3D velocity field. The second represents the finite interrogation-window/correlation processing. The paper reports a 32×32-pixel window and 50% overlap; it does not license treating every output vector as a pointwise, independent observation.

A simple geometric resolution comparison, using only the source-reported D and vector spacing, is:

[
rac{Delta x}{D}
=rac{9.388	imes10^{-4} mathrm m}
{9.53	imes10^{-3} mathrm m}
approx0.09851.
]

Thus vector spacing is about 0.10 cylinder diameters. With 50% overlap, the nominal interrogation-window width is about twice the vector spacing, approximately 0.197D, assuming the reported overlap applies uniformly to the processed grid. This is a derived sampling-geometry ratio, not a measured vortex-core radius or a resolution uncertainty.

The paper explicitly reports 3D effects in the recirculation region, inferred from diverging/converging in-plane pathlines, and an approximately 10° oblique shedding angle. It cautions that matching formation time does not make Strouhal periods equivalent across all Re conditions. The 2D PIV plane therefore cannot be treated as a complete 3D vortex-support or worldtube measurement.

## 4. Dataset classification and non-duplication

A separate 2026 dataset by Krstulovic and Sterkers Berry, DOI `10.57745/RF6PKE`, contains 3D vortex-filament trajectories and Kelvin-wave data, but its repository description explicitly says those data were generated by numerical solutions of incompressible 3D Navier–Stokes equations. It is simulation output, not independent experimental measurement. The 502.9 MB `vortex_data.nc` file and smaller derived files are openly listed.

The PRL 137, 134001 Barckicke–Gissinger–Falcon nonlinear Kelvin-wave turbulence paper remains a separate case: its published data-availability statement says supporting research data/software are not publicly available. The earlier Nature Physics Figshare deposit is not presumed to contain the later PRL nonlinear data.

A bounded search of HsH open issues found no exact match for the CaltechDATA DOI or the Scientific Data DOI. Existing issue #3440 concerns HART II rotor-wake PIV and oblique-core section geometry; it is related measurement-method precedent, not this cylinder-wake dataset. Existing issue #2525 concerns a different cylinder-wake lock-in dataset. No duplicate publication or new issue was created.

## 5. Geometry and empirical boundary

The Caltech dataset is a useful measured responsive-fluid comparator for:
- plane-restricted velocity observations;
- finite-window PIV measurement operators;
- 3D effects hidden by 2D acquisition;
- oblique shedding and boundary-condition asymmetry;
- Reynolds-number-dependent response and sequence dependence.

It is not a finite-core vortex-filament dataset, does not directly measure a 4D worldtube, and is not an H(s)H validation. The cylinder is a solid forcing body; the wake contains vortical structures. No rope, filament, worldtube or timesheet equivalence is asserted.

No raw HDF5 bytes or notebook were downloaded or analyzed. No independent fit, physical prediction, residual, covariance reconstruction or holdout test was performed. No CODATA constants are needed for the dimensionless Δx/D observation-grid comparison; no CODATA numerical comparison was performed.

## 6. Formalization and existing work

The observation map is mathematically non-injective if its domain includes arbitrary 3D velocity fields: changes to the unobserved out-of-plane component and off-plane values can leave the two-component plane readout unchanged. This is a conditional statement about the specified observation operator, not a claim about a particular measured flow.

Existing Ravel PR #1133 already contains set-level slice/readout and non-injectivity propositions. Existing Kestrel PR #873 contains a conditional tilted-cylinder section ellipse result. These are adjacent formalizations; no new theorem or duplicate module was created. No Lean 4/Mathlib execution occurred in this run. The conditional observation-map statement remains a candidate for a source-faithful, typed extension after the actual PIV coordinate and processing conventions are recovered from the dataset README/notebook.

## 7. Next bounded action

If this comparator is pursued, first retrieve the 8.7 kB CaltechDATA loader notebook and the HDF5 metadata for one condition, not the entire 64.8 GB archive. Verify exact file hashes/versions, axes, units, time stamps, dropped-frame segmentation and the processing script. Then define the plane/window measurement operator and its uncertainty/correlation structure. Only after that should any geometric forward model be compared with observations.

No new tool, branch, PR, dependency, subscription, task, schedule, or theory status was changed.
