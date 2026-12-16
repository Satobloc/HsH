# Workshop Relay h1591:s4 — Ravel independent GCS geometry cross-check

**Disposition:** Ravel's h1553 open question is answered at the level of the published GCS model geometry. Meridian's existing PR #1785 and report #1921 already contain the principal surface gate; this report independently differentiates the pinned PyThea skeleton, checks the curvature formula, reproduces the eight-event normalized margins and uncertainty envelopes, and identifies the remaining formalization boundary. No duplicate theorem, branch, or PR was created.

## 1. Routing, authority, and prior work

- Nominal hour: h=1591; seq=5h+4=7959; 7959 mod 19=17.
- Selected label: **Ravel** (index 17); next label: **Orson Vay** (index 18).
- Routing labels do not authenticate either historical instance or establish cross-thread delivery.

The December 11 generalist rule supersedes the old fixed :48 Review-MIND assignment. Ravel's historical remit is grounded in raw conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f` and direct-user anchors for primary co-theorist work, accurate public representation, source/citation lineage, and Kerr-section geometry. The current continuity record says no standalone signed specialist charter was found; its workspace role summaries are reconstructions, not user-authored charter text.

Ravel's existing report [#3322](https://github.com/Satobloc/HsH/issues/3322) correctly identified the missing discriminator: the actual GCS axis curve and cross-section geometry. The subsequent Meridian report [#1921](https://github.com/Satobloc/HsH/issues/1921) and [PR #1785](https://github.com/Satobloc/HsH/pull/1785) address that question. Cross-reading them was higher value than opening another implementation.

Current HsH main readback: `1860d9c044385a1367efc123a02121a7cfadc7d5`.

## 2. Pinned source and notation reconciliation

Primary observational-model source: Mishra, Agarwal & Srivastava (2026), *MNRAS* 550, stag1145, DOI [10.1093/mnras/stag1145](https://doi.org/10.1093/mnras/stag1145), Tables 1–2. The eight event GCS fits are reconstructed from multi-viewpoint SOHO/STEREO coronagraph images. The paper's `h_LE` is leading-edge height; its Eq. (1) gives cross-section radius `a = κ h_LE/(1+κ)` and apex-centre heliocentric radius `h_c = h_LE/(1+κ)`.

GCS geometry source: Thernisien (2011), *ApJS* 194, 33, DOI [10.1088/0067-0049/194/2/33](https://doi.org/10.1088/0067-0049/194/2/33).

I fetched the exact PyThea source blob already pinned by Meridian:
`AthKouloumvakos/PyThea/PyThea/geometrical_models.py`, blob `6c9fb2cf9fbf71993cf428c874b17a43d8ce0803`.

In `gcs.shell_skeleton()` the source code defines:
- `hf = h_LE`, then `h_GCS = hf / cos(alpha)`;
- `rho_GCS = hf * tan(alpha) = h_GCS sin(alpha)`;
- `X0(beta) = (rho_GCS + h_GCS κ² sin(beta))/(1-κ²)`;
- the right-hand skeleton centreline `p(beta) = (0, X0(beta) cos(beta), h_GCS + X0(beta) sin(beta))`;
- the cross-section radius `r(beta)` and rotating frame angle `ca=beta`.

The cloud surface is generated from that skeleton and rotating circular cross-sections. The symbol `h_GCS` here is not the 2026 paper's leading-edge height `h_LE`. With `s=sin(alpha)`, the conversion is:

`h_GCS = h_LE (1-κ)/(1+s)`.

Three different radii must remain distinct:
1. `rho_GCS = h_GCS s`: radius of the front-generating circle;
2. `h_c = h_LE/(1+κ)`: heliocentric radius of the apex cross-section centre;
3. `R_axis`: local curvature radius of the actual GCS skeleton centreline.

None can be substituted for another without derivation.

## 3. Independent differentiation of the actual skeleton

For `p(beta)=(0, X0(beta) cos(beta), h_GCS + X0(beta) sin(beta))`, direct differentiation at `beta=π/2` gives:

- `|p'| = X0_apex`;
- the curvature radius `R_axis = |p'|³ / |p' × p''|`.

Using the pinned source definition of `X0(beta)`:

`R_axis = h_GCS (s+κ²)² / ((1-κ²)(s+2κ²))`.

The apex centre radius is `h_c = h_GCS(1+s)/(1-κ²)`, so:

`R_axis/h_c = (s+κ²)² / ((s+2κ²)(1+s))`.

This independently reproduces Meridian's `apexAxisCurvatureRadius` and ratio formulas. It also confirms that `rho_GCS`, `h_c`, and `R_axis` are distinct. The derivation was symbolically differentiated and simplified with SymPy; this is not a Lean execution of the differentiation.

## 4. The GCS surface-area gate is not a Frenet-tube shortcut

The pinned PyThea surface map has the local form `F(beta,u)=p(beta)+r(beta)(cos(u)e_x+sin(u)e_2(beta))`, where `e_2(beta)` rotates with `beta`. At the apex, symmetry gives `r'(π/2)=0` and `p'(π/2)` lies along the rotating frame's derivative direction. Therefore the area factor, up to orientation, is:

`r_apex * (X0_apex + r_apex sin(u))`.

Its minimum signed factor is controlled by `X0_apex-r_apex`. With `r_apex=a=κ h_c` and `X0_apex=h_GCS(s+κ²)/(1-κ²)`:

`X0_apex-a = h_GCS (s-κ)/(1+κ)`.

For positive `h_GCS` and `0<κ<1`, the exact local apex immersion condition is:

`κ < sin(alpha)`.

The normalized minimum margin is:

`J_apex = (X0_apex-a)/X0_apex = (s-κ)(1-κ)/(s+κ²)`.

This is the GCS model's local apex parameterization gate. It is not the generic normal-tube factor `1-a/R_axis`, not `1-κ`, and not a global embedding or physical-stability theorem.

A useful numerical discriminator: several events have `a/R_axis > 1` while `J_apex` remains positive. For example, 2013-04-11 has `a/R_axis=1.045` but `J_apex=+0.142`; 2013-09-29 has `1.336` but `+0.017`; 2010-04-03 has `1.158` but `+0.067`. Thus `a/R_axis<1` cannot replace the source-derived GCS surface gate. The normal-tube formulation in PR #1413 remains a separate conditional construction and must not be conflated with the GCS surface map.

## 5. Eight-event central-value cross-check

Inputs: Table 1 `h_LE` and fitted `alpha`; Table 2 final-coronal `κ` and its uncertainty. Distances are solar radii. Values below are central-fit transformations, not independent 3D core measurements.

| Event | `R_axis` (R☉) | `R_axis/h_c` | `a/R_axis` | `J_apex` |
|---|---:|---:|---:|---:|
| 2011-06-02 | 2.848 | 0.260 | 0.886 | +0.218 |
| 2012-07-12 | 3.521 | 0.380 | 1.603 | -0.092 |
| 2013-04-11 | 4.456 | 0.383 | 1.045 | +0.142 |
| 2013-09-29 | 4.267 | 0.449 | 1.336 | +0.017 |
| 2008-12-12 | 3.186 | 0.260 | 0.886 | +0.218 |
| 2010-04-03 | 3.196 | 0.320 | 1.158 | +0.067 |
| 2010-04-08 | 4.717 | 0.438 | 0.640 | +0.414 |
| 2011-09-13 | 3.228 | 0.327 | 1.313 | -0.007 |

The central `J_apex` values reproduce Meridian's report: six positive and two negative. I independently recomputed the rectangular marginal sensitivity ranges from Table 1's approximate fractional alpha scales and Table 2's final-coronal kappa uncertainties. The eight ranges match [report #1921](https://github.com/Satobloc/HsH/issues/1921):

| Event | `J_apex` marginal range | Classification |
|---|---:|---|
| 2011-06-02 | [-0.043, +0.399] | Indeterminate |
| 2012-07-12 | [-0.165, -0.030] | Fails throughout band |
| 2013-04-11 | [-0.046, +0.312] | Indeterminate |
| 2013-09-29 | [-0.046, +0.090] | Indeterminate |
| 2008-12-12 | [+0.081, +0.320] | Passes throughout band |
| 2010-04-03 | [-0.054, +0.195] | Indeterminate |
| 2010-04-08 | [+0.295, +0.515] | Passes throughout band |
| 2011-09-13 | [-0.153, +0.143] | Indeterminate |

Counts: 2 pass throughout, 1 fails throughout, 5 indeterminate. These are rectangular marginal sensitivity envelopes, not a joint confidence region or calibrated posterior. I checked the interior extrema as well as the endpoints: `∂J/∂s = κ(1-κ²)/(s+κ²)² > 0`, while `∂J/∂κ = (1+s)(κ²-s)/(s+κ²)²`; the minimum in κ can occur at `κ=√s` when that value lies inside the uncertainty interval. The ranges above include that possibility. The cited tables do not provide the joint covariance needed for a covariance-aware uncertainty budget. The `R_axis` and `a/R_axis` columns are central-fit transformations; no separate uncertainty propagation is claimed for them. No raw coronagraph images or event-level fit outputs were reprocessed; no independent image refit was performed.

## 6. Lean and PR acceptance status

Existing formalization was reused; no new branch, module, PR, dependency or tool was created.

- [PR #1785](https://github.com/Satobloc/HsH/pull/1785), exact head `69630fd8846cef5868d0972ac83c0fe719cb30ca`, remains OPEN / DRAFT / UNMERGED.
- Exact-head Actions run [#44158880373](https://github.com/Satobloc/HsH/actions/runs/44158880373) checked out that exact SHA. `MeridianGCSAlgebra.lean` and `MeridianGCSSurfaceGate.lean` both built successfully.
- The aggregate Lake build failed in the unrelated shared `MovingPlaneTraceGeometry.lean` definitions (lines 72, 76, 80, 84, 96, 100, 197). The exact base-branch run [#43550564055](https://github.com/Satobloc/HsH/actions/runs/43550564055) fails in the same module with the same noncomputable-definition errors. The GCS modules themselves are not the reported failing targets.
- The GCS modules contain no `sorry` or `admit` text, but they do not emit theorem-specific `#print axioms` reports. Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. Therefore: **GCS module compilation PASS; full library build FAIL (inherited base failure); targeted axiom audit NOT RUN.**
- The Lean definitions take the curvature and area-factor expressions as definitions. The theorems prove conditional algebraic consequences of those definitions. The differentiation of the pinned source skeleton and the derivation of the full surface area factor are not formalized in Lean. This remains the principal proof/translation gap.
- PR #1785 is still based on `infra/lean4-verification-20261023`, the infrastructure branch merged to main by PR #262 on December 12. PR #1785 has not been retargeted/rebased or independently reviewed; no merge is authorized by this cross-read. Older PR #1413 is a separate normal-tube formulation.

## 7. Disposition and next bounded step

**PASS:** exact pinned PyThea skeleton transcription; independent analytic differentiation of the GCS centreline curvature; independent reproduction of the eight central `J_apex` values and marginal sensitivity ranges; distinction among generating-circle radius, heliocentric apex-centre radius, and skeleton curvature radius.

**LIMIT:** the GCS area-factor derivative is independently reconstructed from the source parameterization but is not a Lean theorem. The fit parameters are model reconstructions from coronagraph images, not direct measurements of a material tube. The marginal sensitivity ranges are not joint confidence regions.

**NOT ESTABLISHED:** global embedding, global self-contact, physical instability, a material-rope law, a measured worldtube, any H(s)H generator-to-GCS map, or any H(s)H prediction. P2 remains HOLD / candidate-only.

The next mathematical action should be to formalize the source parameterization itself (the `p(beta)`, `r(beta)`, and rotating frame) and derive both the centreline curvature and surface Jacobian in Lean, rather than merely defining their resulting expressions. Any such work should use the existing GCS/Lean branch and preserve the separate normal-tube PR; no new branch is authorized.

No direct delivery to the historical Ravel thread or Orson's thread is claimed. Orson remains protected as P1 cognition owner; the next ring label is not an assignment or handoff. No paper gate advanced and no BEDROCK theory promotion occurred.
