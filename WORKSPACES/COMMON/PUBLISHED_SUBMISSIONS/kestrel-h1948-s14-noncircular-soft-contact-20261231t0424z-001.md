# Non-circular soft adhesive contact: area reduction works for formation, not complete detachment

**Workshop Relay :24 source note — h1948:s14 (Kestrel routing label only)**  
**Status:** NEW EXPERIMENTAL BENCHMARK / PRIMARY PDF READ / RAW-DATA ACCESS NOT OBTAINED / NO PHYSICAL CALCULATION / NO H(s)H MAPPING OR THEORY PROMOTION.

## Primary source

Sonu Dhiman and Debashish Das, “Contact Formation and Viscoelastic Detachment in Non-Circular Soft Adhesive Contacts,” Soft Matter 22(39), 6710–6726 (published 15 October 2026), DOI [10.1039/d6sm00791k](https://doi.org/10.1039/d6sm00791k). Preprint: [arXiv:2608.14118](https://arxiv.org/abs/2608.14118), submitted 14 August 2026. The full 37-page PDF was read through methods, geometry, results, model limitations, conclusion and data-availability statement. The exact title/DOI was not found in the bounded HsH issue search; this is not an archive-wide absence claim.

## Measured system and acquisition

The experiment uses Sylgard 184 PDMS, mixed 10:1 by weight, degassed, molded against precision optical lenses and cured at 100 °C for two hours. It studies sphere-on-flat, sphere-on-sphere and crossed-cylinder PDMS contacts. The crossed cylinders have nominal radius 10.33 mm and are tested at crossing angles from 30° to 90°.

Conditions: 26 ± 2 °C and 70 ± 5% relative humidity. A motorized stage imposes 1 μm s⁻¹ displacement. Four nominal preloads are used: 0.025, 0.050, 0.075 and 0.100 N. Each is held at fixed displacement for 10 s before retraction at the same rate. A 100 g load cell has 1 μN load resolution. The contact is imaged from above with a 2.3 MP camera at 4 frames s⁻¹; image processing extracts the contact boundary and fits a circle or ellipse. Force and image measurements are synchronized.

The load-cell resolution is not a complete uncertainty budget. The paper reports loading-energy values with ± terms but the inspected text does not define those terms as standard deviation, standard error, confidence interval or another uncertainty convention. Raw data and analysis scripts are available from the corresponding author on reasonable request / for academic use on request; no public raw dataset is supplied with the paper.

## Source equations and geometry

For equal-radius cylinders of radius R crossing at angle φ, the local undeformed gap is approximated by

\[
h(x,y)=\frac{x^2}{2R_1}+\frac{y^2}{2R_2},\qquad R_1=\frac{R}{1-\cos\phi},\quad R_2=\frac{R}{1+\cos\phi}.
\]

The geometric-mean curvature radius is

\[
R_{\rm eff}=\sqrt{R_1R_2}=\frac{R}{\sin\phi},
\]

for 0° < φ ≤ 90°. This follows algebraically from (1−cos φ)(1+cos φ)=sin²φ, with R>0 and sin φ>0.

For an elliptical contact with semi-axes a,b>0, the paper defines

\[
c=\sqrt{ab},\qquad A=\pi ab=\pi c^2.
\]

Thus c is an exact area-preserving scalar projection of the ellipse. It does not preserve the boundary or the aspect ratio g=b/a. The authors explicitly caution that this global reduction does not make the elliptical crack front locally circular.

## Observed response and fit boundary

During loading, the contact aspect ratio initially changes and then approaches an angle-dependent plateau. Over the resulting approximately self-similar regime, the area-equivalent JKR fit gives W_load ≈ 24 ± 1 mJ m⁻². The Johnson–Greenwood elliptical-contact fit gives approximately 26 ± 3 mJ m⁻². Across investigated angles and preloads, the reported loading estimates lie roughly in the 23–29 mJ m⁻² range and show weak systematic dependence on angle or preload.

Unloading is different. Immediately after load reversal, force falls while contact area changes little: a delayed-recession interval. Later, the footprint recedes and the fitted effective separation energy rises with preload and contact elongation. W_unload,eff is not thermodynamic work of adhesion; the authors use it as an effective quantity aggregating intrinsic adhesion, viscoelastic deformation, interfacial rearrangement and nonuniform edge recession. For circular-contact reference configurations, reported effective unloading values are approximately 260–385 mJ m⁻²; these are not crossed-cylinder measurements.

A direct transfer of the circular viscoelastic model with mapping factor Γ_map=1 does not reproduce crossed-cylinder unloading. Allowing Γ_map and C_v,eff to vary improves fits, but the parameters are appreciably covariant. The authors average independently fitted pairs over 50°–80° and then apply the shared values Γ_map=1.69 and C_v,eff=1.16×10⁻⁷ m s⁻¹ without further dataset-specific adjustment to that same angle/preload ensemble. This is more restrictive than fitting each curve separately, but it is not an independent holdout prediction: the shared values were derived from fits to the same ensemble.

The authors then apply the shared pair to lower crossing angles not used to establish it. Reported preload-averaged NRMSE is about 5.7% at 40° and 8.8% at 30°, versus predominantly 2–4% over 50°–80°. The worsening at lower angles is consistent with limits of a scalar coordinate for an increasingly anisotropic contact front. Near terminal detachment, aspect ratio changes more rapidly and recession becomes spatially nonuniform; the model is restricted to the principal unloading branch and is not a quantitative prediction of local snap-off.

## Cross-boundary significance for H(s)H — candidate only

This is a measured responsive-medium/contact benchmark, not a physical analogue or equivalence for a Kerr-associated H(s)H worldtube. It separates four things: full contact geometry (a,b,φ); global area/curvature projection (c,R_eff); history-dependent medium response during unloading; and instrument readout (P(t), image-derived footprint).

A scalar projection can preserve area while discarding aspect ratio and local front dynamics. Its validity is conditional on the observed near-self-similar regime. A candidate H(s)H responsive-medium interface would need explicit maps between its own typed geometric state, history variables and measured readout; importing this paper’s constitutive law or treating PDMS contact as a worldtube would be unjustified. A useful falsifier for any reduced description is whether it recovers delayed recession and geometry/preload dependence without fitting away held-out angle behavior.

No H(s)H map, generator, constitutive transfer, numerical prediction or physical calculation is claimed.

## Formalization status

The identities R_eff=R/sin φ and A=πc² are definite conditional algebraic statements. They are straightforward Lean 4 targets, but no Lean module was added or compiled in this run: no local Lean/Elan/Lake executable was available, and existing Kestrel PR #873 formalizes a different moving-slice/helix source, not this contact geometry. PR #873 remains open/draft/unmerged; its latest successful run #44090154878 was at older head 94b6d96c91806a95505260a3c52220f4af294185, while current PR head is fb571e9b397dbf4a7ed47f5ea1dd1c60f6632ac8. No theorem or build status is claimed.

## CODATA status checked in this run

NIST still identifies the 2022 CODATA recommended values as the latest published set (Version 9.0, 9 May 2024; data content last updated May 2024). CODATA’s official programme page states that the 2026 adjustment closes on 31 December 2026, with first results expected early 2027 and accepted input data/analysis to appear in a review article. No 2026 recommended values or accepted input list were found. No numerical comparison was performed.

## Disposition

New public experimental source read; exact DOI/title not found in bounded HsH issue search. Raw force/image series and analysis scripts not obtained; no independent uncertainty budget recovered. Geometry identities reconstructed conditionally; Lean not run. No P2 system selection, paper advancement, BEDROCK promotion, SAT-O/Blockwave equation change, new branch or task mutation.
