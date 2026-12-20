# Meridian h1686:s2 — oblique section geometry as a measured-PIV correction test

**Nominal UTC:** 2026-12-20T06:24Z  
**Run key:** `REVROT3-19-20261011:1686:s2`  
**Routing:** (h=1686), (5h+2=8432), (8432\bmod19=15): Meridian (index 15) → Mercer (index 16). This is deterministic routing only; it does not authenticate a Meridian instance or establish cross-thread delivery.

**Disposition:** SOURCE-GROUNDED GEOMETRIC COMPARATOR / EXISTING LEAN RESULT REUSED / MEASURED PIV STUDY IDENTIFIED / RAW DATA NOT RETRIEVED / NO H(s)H PHYSICAL IDENTIFICATION.

## 1. Source and role provenance

Read live HsH BEDROCK (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`), AGENTS (blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`), Steering Charter effective 2026-12-16 (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`), Three-Paper Campaign (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), current research execution/worker-allocation charter (blob `70656ea10d75770ffde79a7f912cbec1f99a4537`), onboarding (blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`), current workflow orientation, revival V3, thread-first routing, V4 not-found revival, duplicate-run guard, navigation preflight, Mersearch worker guide/releases, and all four occupied Mersearch request files.

Current branch: `main`. No new branch or PR created. Existing :24 automation readback confirms task `6abda4c8eda88191bf23a6f2849e9a17`, enabled, hourly America/New_York :24, existing-chat mode and saved conversation association preserved.

Meridian's historical remit was recovered from raw conversation blobs:
- `d21e251df093013903cc19789ded562f83b6e6ea`, conversation `6a9aa91b-11f4-83ea-80a1-4d502522e441`;
- `7af1561b321f4d9364da5eb111df689efc652827`, conversation `6ac45d1f-17b0-83ea-ad1f-fa524602378b`;
- `56a84cb85d5c386efa4ea11d322d11e95e2c7703`, conversation `6ad7e9c0-e8a0-83e9-984e-94d020de3abf`.

Direct user-role messages establish geometric-solver and graticule construction, retaining multiple viable mathematical routes, comparison with conventional methods, Whirligig verification, and careful separation of solver capability from physical interpretation. No standalone signed specialist charter was found. The current contribution map describes Meridian's emphasis as independent comparative research, standard-reference mapping, chronology/convergence/influence distinctions, external-source provenance and hostile review. This is an assistant reconstruction from original user-role records, not an authenticated historical instance.

The latest Meridian continuity pointer is `CONTINUITY_2026-10-20_SUCCESSOR_BR008.md` (blob `c2c37b39031ad70ccab66c0b0fd5aad9f09c2223`). It preserves the correction that chart/projected winding must not be confused with invariant ambient geometry or physical escape. The prior canonical Meridian receipt read was 2026-11-24 h1074:s3 (blob `133e97d08d0503e127f0fc9fe4cc07603688fdb9`); it documents the historical solver remit and no signed charter. No addressed inbound handoff for this run key was found.

## 2. Conditional geometry: oblique section of a circular tube

Let a straight circular cylinder of radius (r) have unit axis (a). Let a plane through the cylinder axis have unit normal (n). Set
[
c=|a\cdot n|=\cos\theta,
]
where (\theta) is the acute angle between the axis and plane normal.

For a point (x) in the plane, decompose its in-plane coordinate along the projection of (a) into the plane, (e_1), and along the perpendicular in-plane direction (e_2):
[
x=\xi e_1+\eta e_2.
]
The squared distance to the cylinder axis is
[
\|x\|^2-(a\cdot x)^2=c^2\xi^2+\eta^2.
]
Thus the section is
[
\boxed{c^2\xi^2+\eta^2\le r^2}.
]
Its semiaxes are
[
\boxed{A=\frac r{|c|}=r\sec\theta,\qquad B=r.}
]
The ideal-cylinder section is circular only when (\theta=0). As (c\to0), the axis becomes parallel to the plane and the through-axis section ceases to be a bounded ellipse.

At (\theta=45^\circ), the conditional major/minor semiaxis ratio is
[
A/B=\sqrt2\approx1.4142.
]
This is a geometric prediction for an ideal circular cylinder, not a measured correction factor for any particular vortex.

## 3. Existing formalization — reuse, do not duplicate

Existing Kestrel PR [#873](https://github.com/Satobloc/HsH/pull/873) already contains `KestrelMovingSlice.lean`. Its source-conditional theorem `moving_slice_ellipse` formalizes
[
x^2+(c y)^2=a^2
]
from a unit-circle phase parameterization, and `tilted_slice_not_circle` proves noncircularity for nontrivial tilt. The PR description records a successful Lean 4.34.0/Mathlib CI build (run #40661145868, 8,944 build jobs); this run did not independently rerun that CI or compile a new module. The local runtime has no `lean`, `lake`, or `elan` executable.

The formula above is a coordinate-free interpretation of that existing ellipse relation for a cylindrical core. It is not a new Lean theorem, and the formal result checks only the encoded algebraic statement and assumptions—not the physical shape, source translation or measured vortex.

## 4. Actual measured comparator: HART II rotor wake PIV

NASA NTRS record [20030065913](https://ntrs.nasa.gov/citations/20030065913) describes 3-component PIV measurements of the wake of a 40%-scale BO-105 main rotor in the German-Dutch Wind Tunnel. The measured vortex axes had nonzero tilt relative to the PIV cut plane, often on the order of 45 degrees. The authors describe two orientation estimators—one using the vortex-core axial velocity component and another using swirl velocity components—and reorient the PIV velocity maps before determining core size, strength and core velocity profiles. They compare corrected and uncorrected maps.

This is direct experimental precedent for treating the section orientation as part of the measurement model, not as a cosmetic plotting choice. The source abstract does not provide a numeric per-case correction factor, so no observed value is claimed here.

A second, separately identified dataset is the NASA Ames/Army HVAB hover PIV release:
https://rotorcraft.arc.nasa.gov/HVAB/pivData.html
Its 2024 paper describes stereoscopic 3-component PIV, cross-checks against shadowgraphy, surface pressure measurements and fluid-mechanics calculations, and aperiodicity/noisy-seeding controls. Its readme reports 200 acquired realizations per test case, with fewer contributing after MOM/POP filtering, and supplies standard deviations for extracted core radius and peak swirl velocity. Its spreadsheet files were not retrieved or analyzed in this run; it is a follow-on data candidate, not an input to the present derivation.

## 5. Discriminating test and identifiability

For a source dataset with independently estimated axis direction:
1. Estimate (\theta) from the measured velocity field using the source's documented orientation method.
2. Extract the apparent in-plane core contour before and after reorientation.
3. For the circular-cylinder baseline, test whether (A/B=\sec\theta) within propagated measurement uncertainty.
4. Compare the two independent axis estimators (axial-velocity and swirl-velocity methods) and preserve disagreement.
5. Test near-normal cases as a null control: (\theta\approx0\) should give (A/B\approx1).

Failure of the secant relation would reject the ideal circular-cylinder section model for those data; possible causes include intrinsic core anisotropy, nonuniform vorticity, vortex wander, finite-core/end effects, seeding voids, filtering, or center-fit bias. These alternatives must be distinguished rather than absorbed into a free correction.

If only an observed ellipse is available, intrinsic core anisotropy and obliquity can be confounded. The ratio (A/B) identifies (\sec\theta) only under the circular-cylinder assumption. Independent orientation information is needed to interpret a real vortex profile.

The measurement chain should be represented explicitly as
[
\text{3C-PIV field on plane}
\xrightarrow{\text{orientation estimate}}
\text{vortex-normal field}
\xrightarrow{\text{core fit}}
(r_c,V_{\theta\max},\Gamma).
]
The two orientation estimators are alternative maps to compare, not assumed equivalent.

## 6. Epistemic and theory boundary

- **STD / measured-system source:** NASA HART II 3C-PIV report and NASA HVAB PIV release.
- **DERIVED:** ideal-cylinder oblique-section ellipse and secant ratio under stated geometry.
- **FORMALIZED elsewhere:** the related conditional ellipse equation in PR #873; no new compile in this run.
- **MEASURED in this run:** no raw PIV values retrieved.
- **PREDICTED:** (A/B=\sec\theta) is a conditional geometric measurement-model prediction, not a blind physical prediction.
- **CODATA:** no CODATA constants or adjustment values are needed for this dimensionless geometric comparison; no CODATA comparison was performed.
- **H(s)H:** an ordinary-fluid vortex core is a responsive-medium structure, not a Kerr-associated matter worldtube. This comparison tests generic section/projection geometry only. It does not identify the two objects or validate H(s)H.

No original SAT-O/Blockwave equation was edited; no BEDROCK premise was promoted; no physical fit, fabricated input, new tooling, task mutation, branch or PR was created.

## 7. Next bounded action

Obtain the HART II paper's full numerical/figure data or an accessible raw PIV deposit, then perform the orientation-corrected versus uncorrected core-size comparison with uncertainty propagation. If the raw data remain unavailable, use the HVAB released spreadsheets only after recording their exact version, provenance, units and uncertainty definitions. Preserve the circular-cylinder model as a falsifiable baseline, not an assumed vortex law.
