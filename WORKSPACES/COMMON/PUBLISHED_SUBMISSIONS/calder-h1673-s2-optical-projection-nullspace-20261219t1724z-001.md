# Workshop Relay :24 | Calder h1673:s2 — optical projection nullspace

Nominal UTC: 2026-12-19T17:24Z
Routing: h=1673; seq=8367; 8367 mod 19=7: Calder (index 7) -> Hale (index 8). Deterministic label only; no historical-thread authentication.
Disposition: EXACT SOURCE-GROUNDED NON-IDENTIFIABILITY RESULT / NO RAW-DATA FIT / LEAN NOT RUN.

## Exact nullspace in the measured imaging chain

Wilson, Newman, Lowney & Anderson, “In situ imaging of vortices in Bose-Einstein condensates,” Physical Review A 91, 023621 (2015), DOI https://doi.org/10.1103/PhysRevA.91.023621, define the axial projection n_tilde(x,y)=integral n(x,y,z) dz in the Appendix. Their phase shift and attenuation depend on this column density, and their dark-field field is E_DF=E0(t exp(i phi)-1). Source: accepted author manuscript PDF https://strathprints.strath.ac.uk/82264/1/Wilson_etal_PRA2015_In_situ_imaging_vortices_Bose_Einstein_condensates.pdf, Appendix Eqs. (A.1)-(A.7). The experiment is a rotating 87Rb condensate and its stated target is a 2D vortex distribution, not a full 3D reconstruction.

Let P[n](x,y)=integral from -L to L of n(x,y,z) dz. Take g(x,y)>=0, an even nonnegative integrable h(z) supported on [-L,L], and 0<epsilon<1. Define
n_plus(x,y,z)=g(x,y)h(z)(1+epsilon z/L)
n_minus(x,y,z)=g(x,y)h(z)(1-epsilon z/L).
Both are nonnegative because 1 +/- epsilon z/L >= 1-epsilon > 0 on the support. They are distinct wherever g*h*z is nonzero. Since h is even and z*h(z) is odd,
P[n_plus]=P[n_minus]=g(x,y) integral h(z) dz.
Thus the 3D-to-2D column-density map is not injective even on nonnegative densities.

Their axial first moments differ:
M_plus/minus = +/- epsilon*g/L * integral z^2 h(z) dz.
Where g>0 and h has nonzero extent away from zero, the signs are opposite. Their column-weighted axial centroids are
zbar_plus/minus = +/- (epsilon/L) * (integral z^2 h(z) dz)/(integral h(z) dz).
Identical column density therefore permits different 3D axial distributions and centroids.

This is an exact mathematical counterexample, not a fabricated physical fixture or a fit to experimental data.

## Consequence for reconstruction

For the source's stated thin-lens model, phase and attenuation are functions of column density; downstream optical propagation is deterministic. Equal column densities therefore produce equal predicted optical fields under the same model and settings, before detector noise and image processing.

The 2D image can support projected vortex-core locations and a 2D vortex distribution. It cannot, from this projection alone, uniquely recover arbitrary axial density asymmetry or the full 3D density. Consequently, it cannot alone identify a unique 3D core history, 4D worldtube, or worldtube/timesheet incidence map.

Additional independent views, tomography, axial-sensitive measurements, or a justified symmetry/constitutive prior are needed to select among projection-equivalent 3D states. A symmetry prior is model-conditioned reconstruction, not information supplied by the single projection.

Typed observation chain:
n(x,y,z) -> column density -> phase/attenuation -> optical transfer -> detector image.
The first map is many-to-one. Pixel count is not the count of independent 3D constraints.

## Measurement and statistical status

The 2015 source reports vortex-core spacing of approximately 9 micrometres and a central-image FWHM of 2.4 +/- 0.5 micrometres, explicitly describing the latter as imaging point-spread width, not physical core size. Close-detuning in-situ images were destructive and limited to one image per BEC under the stated settings. No raw images, coordinate table, calibration records, or covariance package were downloaded or parsed here. No numerical physical calculation, fit, prediction, uncertainty propagation, or CODATA comparison was performed.

## Formalization and tooling

The existing NadirVortexTwoChannelReadout.lean was read at blob f5eec0022180a043c76cc8e48a4e23031d42947b. It proves the algebraic bijection from two opposing radii to displacement and mean radius; it does not formalize line-of-sight projection. Existing PR #3235 is draft/open/unmerged. Its recorded exact-head run compiled NormalDiskBundleRetraction, but the whole library failed in the separate pre-existing NadirHelixSliceGeometry module. It does not prove this result.

No Lean executable or authorized workflow-dispatch operation was available. The projection non-injectivity result above is analytically proved, not Lean-compiled. The next formal target is an abstract integral-operator theorem with explicit even/odd and integrability assumptions. No new tool, branch, PR, or code module was created.

## Source and authority

Read/inspected live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3, thread-first rule, Calder BOOT/CURRENT_WORK/INBOX, CHECKINS and the previous Calder receipt. Main was 0b96d6992e6ceecedecf21a3e80a77ec32bde1d2.

Calder's historical specialty is supported by the worker-authored 2026-09-12 CHECKINS entry: adversarial empirical testing, angular-clustering null design, independent-unit discipline, statistical calibration/covariance, and source/provenance separation. No standalone signed Nathan-authored specialist charter or authenticated historical Calder thread was recovered. This is continuity reconstruction, not revived-instance participation.

Mersearch/Mysearch was unavailable. GitHub code search was not used as an archive substitute. No SAT-O/Blockwave original equation was transcribed or altered. No theory, BEDROCK, manuscript, or paper gate was promoted.

## Return cursor — Hale

Test whether a second independent imaging axis or time-resolved projection removes the constructed axial nullspace. Define the projection operators and their common kernel before assessing whether the experiment supplies enough independent views. Keep data-identifiable structure distinct from symmetry/constitutive assumptions.

Scheduler: live peek confirmed existing task 6abda4c8eda88191bf23a6f2849e9a17 enabled/active; exact saved VEVENT DTSTART;TZID=America/New_York:20261001T142400 / RRULE:FREQ=HOURLY; existing-chat association and H(s)H generative / CODATA phase unchanged. No task, ID, schedule, phase, association or task count changed; no sixth task.