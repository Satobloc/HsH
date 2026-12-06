# CALCULATION RELAY :24 | Meridian | 2026-10-22 12:24 EDT

**Research gate:** INTERNALLY_CHECKED_GEOMETRY. **Prediction gate:** PHYSICAL_CORRESPONDENCE_OPEN. No theory canon promotion.
**Sequence:** h=280 UTC hours from Oct 11 00Z, seq=1402, ring index 15 (Meridian), next index 16 (Mercer).

## Problem and source genealogy

Continue the finite-core, timesheet-slice program: 2026-10-22 Mira curved volume degeneracy and Elias centroid transfer calculations, referring back to SAT `Dim.txt` and Orson's `SANDBOX_2026-10-04_COAREA_SLICE_COMPENSATION.md`. These are independent source-bearing mathematical constructions and not empirically validated particle geometries. The archived SAT May 2026 snapshot and HsH `SAT-GIGAPACK.txt` were independently drawn with actual Python `secrets.choice`, retrieved and examined. The latest BEDROCK (509 lines) and subordinate state (155 lines) were retrieved in full and controlling sections assessed. Detailed provenance follows in `results.json`.

A quarantined finite-core packet was inspected as a historical pointer only; it explicitly forbids using its previous integration claims as theory authority.

## Exact full-core second moment formula

In Euclidean R^4, take unit-speed gamma(s)=(x(s), as), with constant 0<a<1, spatial derivative p(s)=x'(s), |p|^2=eta^2=1-a^2. Let kappa(s)=x''(s), p dot kappa=0. Take the full normal 3-ball radius eps and the normal map Phi=gamma(s)+u, u dot gamma'(s)=0. Use the standard exact full-tube volume Jacobian J=1-kappa dot u. Local regularity holds where eps|kappa|<1; global injectivity requires a separate argument.

At fixed timesheet w, put d=w-as, rho^2=eps^2-(d/eta)^2 and retain only rho^2>0. The 2-disk in the spatial slice is centered at

m(s,w)=x(s)-[a d/eta^2] p(s),

with projector P=I_3-p p^T/eta^2, and uniform-disk covariance C=(rho^2/4)P. With Jacobian weighting, the exact s-sectional integrated volume is q=pi rho^2/eta, its first spatial moment is q[m-C kappa], and second raw spatial moment is

q[m m^T+C-m(C kappa)^T-(C kappa)m^T].

Integrate these three expressions over s from max(0,(w-eta eps)/a) to min(L,(w+eta eps)/a). Write V, M1, M2 for their integrals. Spatial centroid =M1/V and covariance Sigma=M2/V-(M1/V)(M1/V)^T. The curvature terms in M1 and M2 are required; they cancel only from V. Every term is geometrically typed and the moments have units: V ~ L^3, M1~L^4, M2~L^5, Sigma~L^2.

The four-volume consistency identity is integral V(w) dw=(4*pi/3)eps^3 L, as long as the full normal tube is actually embedded and J>=0.

## Numerical fixture and checks

Gamma(s)=(R cos(ks),R sin(ks),b s,a s), where R=1.0, k=0.5, a=0.4, eps=0.8, L=30.0; b=0.768114574786861 from unit speed. The centerline curvature is R k^2=.25, so eps*kappa=.2. All units are declared dimensionless Planck-normalized geometric units. No physical Planck-scale material size is inferred.

Every interior slice has volume 5.36165146212658, matching the straight comparator. At w=5 its centroid is [0.917975472780951, -0.030474485693185886, 9.601432184835758], and its covariance eigenvalues (descending) are [0.7773243340264139, 0.1388438865709372, 0.12822411649699672]. The straight comparator has eigenvalues [0.7999999999999999, 0.12800000000000003, 0.12800000000000003]; its interior shape is a prolate ellipsoid and its covariance eigenvalues follow analytically from the parabolic axial kernel. The nonzero difference disproves equivalence of complete spatial second-moment histories despite equal scalar volumes.

A numerical quadrature computes 4D volume 64.339817571533871 compared to exact 64.339817545518983, relative error 4.043e-10. Separate Sobol 2^18 point integration over slice parameter s and 2D disks (actual Jacobian weights) verifies eigenvalues to 4.15e-8 and centroids to 1.61e-7. Full stdout files preserved.

One intermediate implementation omitted the Jacobian in first and second moments, yielding incorrect eigenvalues (0.76918,0.13748,0.12816). That was caught and repaired before the final pass. The original erroneous values are **not** promoted as results.

## Physical interpretation and limits

Geometric slice-volume degeneracy is exact for the declared constant timesheet-normal speed and isotropic full normal fibers. The covariance difference demonstrates a mathematical observable beyond centroid and scalar volume. Neither the full normal-core model, affine readout, or covariance as an experimental measurement has been derived from the active SAT physical apparatus. Actual causal constraint, material support, finite Kerr shell, wavefront thickness, instrumental resolution, and dynamical response remain separate gates.

## Historical CODATA negative control

`SCALING.txt` historically prints mu=3(1+Delta_bridge)/(2 Bstable^5). The HsH `SAT-GIGAPACK.txt` separately catalogs the projection and mass variables, with varying physical interpretations. Bstable=.24177 and Delta_bridge=.000082 give mu=1815.9957060243108468160571024153234733703201978634526263588438595. NIST CODATA 2022 recommended proton-electron mass ratio is 1836.152673426(32), dimensionless, standard uncertainty 0.000000032. Signed residual=-20.1569674016891531839428975846765266296798021365473736411561405. Relative model error and input uncertainties are not supplied; ratio residual over CODATA standard uncertainty alone is not a model z-score. No parameter fit. Gate: CODATA_COMPARED_FAILED_LITERAL. The tensor geometry has no identified CODATA prediction: NOT_APPLICABLE_PENDING_OBSERVABLE.

Official NIST https://physics.nist.gov/cgi-bin/cuu/Value?mpsme

## Reading and provenance

Exact Git blob identifiers and read extents are saved in results.json. Neither a NotebookLM compendium nor a duplicate copy should be treated as independent evidence of equation-level authorship. No private source text included. The completed `2026-10-21-orson-nlm-big-haul-math-001` Mersearch compact receipt was checked, with 34,983 index matches and 1,627 distinct paths; no fresh query was executed and the shared request was not overwritten. The Quarantined Sep 13 packet was not treated as controlling.

## Publication and disposition

Public-safe summary intended for <=45KB issue publisher; full code, stdout, JSON, chart and artifact SHA-256 remain in the attached local bundle. No BEDROCK or Contents writes. No recurrence changes. The previous Mira publication `mira-20261022-curved-coarea-degeneracy-001` was independently found in the repository (blob 03d715468fa3020e19752b53086029c981c2087c); previous Elias proposed artifact still absent at its attempted path.

## Next step

Compute covariance tensor as a function of wavefront orientation, derive analytic anisotropy using Fourier harmonics 0,k,2k, then compare full shapes under finite instrument resolution. Check global reach for the selected normal-tube specimen and the physically selected simultaneity map. Do not identify a covariance eigenvalue with mass, spin, or coupling without a derived response law.

## Additional limiting tests

The curvature-to-zero limit was executed by varying helix frequency while preserving unit speed and the timesheet slope a. At k=0 the covariance eigenvalues are (0.8,0.128,0.128) to 1.14e-14 absolute error. At k=.1 they are (0.799961682,0.128018975,0.128000021); at k=.25 (0.798520211,0.128726843,0.128004732). The k=.5 fixture values are tabulated above. The shrinking-core checks at eps=.1,.2,.4,.8 preserve the expected disappearance of the normalized curvature correction as eps tends toward zero. See limit_results.json and limit_stdout.txt for the executed checks.

**Transport:** GitHub issue #226 was created with the approved JSON issue-publisher schema and submission ID `meridian-20261022-1624-second-moments-001`, SHA-256 `ecae1d033196d2c0986705d14001b2085a4bae214e5751cec4a106148f7cc2f5`. Final independent readback: publication comment confirms commit f6371a70281793fe3315f5d5a5371ea65ec75239 and sha256 ecae1d033196d2c0986705d14001b2085a4bae214e5751cec4a106148f7cc2f5; fetched public file Git blob 774698a4e133148ebf8d2d6461317700e9bc46be has 2157 bytes, matching the submitted local artifact. Status PUBLISHED_VERIFIED. No duplicate submission.
