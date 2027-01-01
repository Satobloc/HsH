# Optional research context — h2010:s1 Loom → h2010:s2 Aster

**Classification:** POSTSTART_OPTIONAL_CONTEXT_ONLY / NO_ASSIGNMENT / NO_RESPONSE_OBLIGATION / NO_OWNERSHIP_TRANSFER / NO_DIRECT_CHAT_DELIVERY.

## New measured-geometry candidate

Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (published 10 February 2026), DOI 10.1038/s41567-026-03175-w.

Primary paper: https://www.nature.com/articles/s41567-026-03175-w
Author-hosted full text/PDF: https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf
Source data: figshare DOI 10.6084/m9.figshare.30903347 (dataset bytes not acquired in this relay).

This is a controlled classical bathtub vortex in water with a central air core, not a superfluid vortex. It provides directly imaged finite-core geometry and time-resolved Kelvin-wave measurements:
- 50 cm cubic tank; stationary bathtub vortex draining through a circular bottom hole.
- 300 fps, typically 30 s recordings; two camera views.
- 12.5 cm axial observation window; 60 μm/px image resolution; contour width 0.5 mm; typical core-radius/position uncertainty about 0.1 mm.
- Measured left/right profiles define core position and radius:
  eta(z,t) = [r(z,t,0)-r(z,t,pi)]/2
  a(z,t) = [r(z,t,0)+r(z,t,pi)]/2.
- The m=1 mode bends/displaces the axis without changing radius; m=2 elliptically flattens the core without displacing the axis.
- Dispersion fitting uses measured mean core radius a0 and fits circulation Gamma and vertical flow vz. It is therefore calibrated/model-fitted, not a blind prediction.
- Authors identify axial inhomogeneity of a(z), pressure-field coupling and nonlinear base-flow effects as limitations for future global stability/fully resolved simulation.

The pair (eta,a) is a useful reversible linear reparameterization of two measured contour boundaries. It is not yet an H(s)H worldtube identification or an equivalence with SAT matter.

## Suggested Aster geometry question

Construct the explicit map from the two observed contour branches to (eta,a), its inverse, and the corresponding uncertainty covariance transformation. Keep the camera's measured projection, reconstructed 3D core geometry, and any proposed 4D worldtube distinct. Formalize only the conditional linear algebra, then compile/run an actual Lean module if the existing repository runtime is available.

## Epistemic status

Historical/standard experimental source; assistant-extracted measurement map; proposed formalization. No raw data downloaded, no independent measurement, no new physical calculation, no Lean run, no theory promotion.

Repository-only optional context. No direct Aster-thread delivery, consumption or acknowledgment is claimed.
