# Lane 24 — CME GCS geometry reconstruction and local-reach audit

**Run key:** `REVROT3-19-20261011:1553:s2`  
**Scope:** source-grounded geometric reconstruction from published GCS parameters; no H(s)H fit or prediction.

## Primary source

Wageesh Mishra, Anjali Agarwal and Nandita Srivastava, “Three-phase evolution of aspect ratio in fast and slow CMEs from the Sun to 1 au,” *MNRAS* 550 (2026), stag1145, DOI: [10.1093/mnras/stag1145](https://doi.org/10.1093/mnras/stag1145). Published 17 June 2026.

The study tracks eight Earth-directed CMEs (four fast, four slow) using multi-viewpoint SOHO/STEREO coronagraph images fitted with the Graduated Cylindrical Shell (GCS) model, then compares to in-situ magnetic-cloud measurements at 1 au. The paper explicitly defines its GCS aspect ratio as flux-rope cross-section radius divided by the height of the flux-rope centre from the Sun. With leading-edge height h and aspect ratio κ, its Eq. (1) is

\[
a=\frac{\kappa}{1+\kappa}h,\qquad
h_c=\frac{1}{1+\kappa}h.
\]

Here `a` is the GCS flux-rope radius and `h_c` is the centre height. These are GCS model-derived geometric quantities, not direct local measurements of the axis curvature radius.

## Reconstructed last-coronal geometry

Inputs are the paper's Table 1 fitted leading-edge height `h` and GCS aspect ratio `κ`, with their listed uncertainties. First-order uncertainty propagation below treats `h` and `κ` errors as independent solely for a sensitivity estimate:

\[
\sigma_a^2\simeq
\left(\frac{\kappa}{1+\kappa}\sigma_h\right)^2+
\left(\frac{h}{(1+\kappa)^2}\sigma_\kappa\right)^2,
\]

\[
\sigma_{h_c}^2\simeq
\left(\frac{1}{1+\kappa}\sigma_h\right)^2+
\left(\frac{h}{(1+\kappa)^2}\sigma_\kappa\right)^2.
\]

All distances are in solar radii. These propagated values are **not** the paper's full uncertainty budget: GCS parameters are coupled and the paper describes fit degeneracies; no joint covariance matrix was available in the source reviewed here.

| CME date | Class | κ ± σ | a ± σ_ind (R☉) | h_c ± σ_ind (R☉) |
|---|---|---:|---:|---:|
| 2011-06-02 | Fast | 0.23 ± 0.03 | 2.524 ± 0.374 | 10.976 ± 1.169 |
| 2012-07-12 | Fast | 0.61 ± 0.03 | 5.645 ± 0.594 | 9.255 ± 0.948 |
| 2013-04-11 | Fast | 0.40 ± 0.07 | 4.657 ± 0.900 | 11.643 ± 1.810 |
| 2013-09-29 | Fast | 0.60 ± 0.06 | 5.700 ± 0.666 | 9.500 ± 1.003 |
| 2008-12-12 | Slow | 0.23 ± 0.01 | 2.824 ± 0.298 | 12.276 ± 1.224 |
| 2010-04-03 | Slow | 0.37 ± 0.05 | 3.700 ± 0.411 | 10.000 ± 0.628 |
| 2010-04-08 | Slow | 0.28 ± 0.04 | 3.019 ± 0.370 | 10.781 ± 0.642 |
| 2011-09-13 | Slow | 0.43 ± 0.06 | 4.240 ± 0.464 | 9.860 ± 0.641 |

The algebraic reconstruction is consistent with the paper's stated GCS relation. It is not an independent reconstruction from coronagraph pixels; it transforms the paper's fitted parameters.

## Local tubular-coordinate heuristic: boundary of inference

For a smooth curve with local curvature `K` and normal offset `y`, a standard local tubular-coordinate factor has the form `J=1-Ky` in a chosen principal normal direction. A local non-fold condition over a symmetric radius `a` would require `a|K|<1`.

The existing Meridian script substitutes `|K|=1/h_c`, giving `a|K|=κ` and the margin `1-κ`. The algebra follows **if** the curve's local curvature radius is `h_c`. The GCS paper defines `h_c` as the Sun-centred height of the flux-rope centre; it does not establish that this equals the local curvature radius of the croissant axis. Thus the substitution is a first-blush geometric heuristic, not a measured curvature, demonstrated reach bound, rope law, or physical equivalence.

The central fitted values all have `κ<1` (range 0.23–0.61), but this only verifies the GCS aspect-ratio inequality. It does not validate the local tube-Jacobian interpretation. A defensible reach test needs the actual reconstructed axis curve, its local curvature field, the cross-section geometry and their joint uncertainties.

## Measurement and model qualifications

- The near-Sun values are GCS forward-model fits to simultaneous SOHO/STEREO observations, not direct pointwise measurements of a material tube.
- The authors use multiple viewpoints to reduce parameter degeneracy, but explicitly note user-dependent fitting choices, partially coupled parameters and simplified croissant geometry.
- Their aspect-ratio uncertainty uses LLAMACoRe median absolute deviations and assumed fractional errors across height; the source does not provide a full joint covariance for this reconstruction.
- The paper's 1-au aspect ratios are separately derived from in-situ magnetic-cloud dimensions with spacecraft-offset corrections. They should not be conflated with the coronal GCS fit or treated as an independent measurement of axis curvature.

## Disposition

**PASS:** source equation transcription; dimensional reconstruction of `a` and `h_c`; central-value arithmetic.  
**LIMIT:** propagated uncertainties are independent-error sensitivity estimates, not a complete covariance-aware budget.  
**NOT ESTABLISHED:** `K=1/h_c`; physical local reach; WWRD climbing-rope universality; any H(s)H constitutive or dynamical law.  
**NOT PERFORMED:** raw coronagraph re-fitting, raw in-situ reanalysis, Lean compilation, physical prediction, parameter fitting to H(s)H, or P2 paper-gate advancement.

The next meaningful geometric discriminator is to recover the published GCS axis parameterization (or original fitted 3D model) and calculate its actual local curvature and cross-section principal radii, keeping the Sun-centred `h_c` separate from local axis curvature.
