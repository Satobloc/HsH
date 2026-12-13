# Torus geodesic with finite-thickness secondary helix: closure equations v0.1

**Date:** 2026-12-11  
**Status:** DERIVED KINEMATIC FAMILY / NUMERICAL SOLVER NOT YET IMPLEMENTED  
**Lane:** mechanical comma / torus-coil  
**Native geometry:** Euclidean (++++) ambient metric  
**Excluded:** fitted comma angles, Lorentzian constraints, lattice, (Z_3), and un-derived material forces.

## 1. Primary source requirements

Nathan Direct, Bramwell conversation `..BRAMWELL_WORKSPACE/BRAM_CONVOS/FAILURE_RIGIDITY.txt`, source blob `521314930d0ab9ecc8a87cc5276f06ce1f3085fa`, messages [49]–[54] on 2026-10-22:

- A steel helix is wrapped around a torus along a geodesic that wraps both circumferences at least once.
- The possible number of additional interscrewed coils depends on coil thickness, total winding count, and torus dimensions.
- The wire itself has thickness and is already a helix before it is wrapped around the torus.
- The rung spacing of that secondary helix is exactly twice the wire diameter.

Messages [60]–[64] add the distinction between flavor/relative configuration and vibration mode/apparent slice footprint, and describe the vacuum/matter limits as instantaneous approximations whose tangent should be examined. Those are source-level interpretive constraints, not yet equations for this mechanical model.

This artifact derives the torus geodesic family and the closure bookkeeping. It does not yet assert that the Pythagorean comma is the resulting mismatch.

## 2. Torus geometry and geodesic first integral

Embed a ring torus in Euclidean (mathbb R^3subsetmathbb R^4):
[
X(u,v)=((R+rcos v)cos u,(R+rcos v)sin u,rsin v,0),
quad R>r>0.
]
Here (u) is the azimuthal angle around the large circumference and (v) is the angle around the tube. The induced metric is
[
d\ell^2=(R+r\cos v)^2du^2+r^2dv^2.
]
For a unit-speed geodesic parameterized by arc length (s), (u) is cyclic. Its conserved Clairaut quantity is
[
c=(R+r\cos v)^2\frac{du}{ds}.
]
The unit-speed constraint gives
[
r^2\left(\frac{dv}{ds}\right)^2+
\frac{c^2}{(R+r\cos v)^2}=1.
]
Thus
[
\frac{du}{dv}=
\frac{cr}{(R+r\cos v)^2
\sqrt{1-c^2/(R+r\cos v)^2}},
\qquad
\frac{ds}{dv}=
\frac{r}{\sqrt{1-c^2/(R+r\cos v)^2}},
]
on a monotone segment where the square root is real. These equations are dimensionally consistent: (c,R,r,s) have length units except angles (u,v), and (du/dv) is dimensionless.

### 2.1 Oscillating geodesics and closure

For a non-equatorial oscillating geodesic, let (v_-,v_+) be consecutive turning points satisfying
[
R+r\cos v_-=|c|=R+r\cos v_+.
]
One complete oscillation in (v) has increments
[
\Delta u(c;R,r)=
2\int_{v_-}^{v_+}
\frac{cr\,dv}{(R+r\cos v)^2
\sqrt{1-c^2/(R+r\cos v)^2}},
]
[
\Delta s(c;R,r)=
2\int_{v_-}^{v_+}
\frac{r\,dv}{\sqrt{1-c^2/(R+r\cos v)^2}}.
]
The geodesic closes after (q) such oscillations and (p) azimuthal revolutions exactly when
[
q\,\Delta u=2\pi p,
\qquad p,q\in\mathbb Z_{>0}.
]
Equivalently its rotation number
[
\rho(c;R,r)=\frac{\Delta u}{2\pi}
]
must equal the rational (p/q). Its length is then
[
L_{p,q}=q\,\Delta s.
]
This is the first genuine closure condition. It is not an adjustable phase fit: for fixed aspect ratio (R/r), it selects allowed Clairaut values (c), if such values exist in the oscillating branch.

Special cases must be handled separately:
- Equatorial geodesics (v=0) and (v=\pi) are constant-(v) solutions; the integral turning-point formula degenerates there.
- A meridian has (c=0), but does not wind azimuthally.
- A generic irrational rotation number gives a non-closing geodesic on the torus.
- The torus aspect ratio and the integer pair ((p,q)) are geometric inputs. No universal values are assigned here.

## 3. Secondary helix around the geodesic

Let (\gamma(s)=X(u(s),v(s))\) be a closed primary geodesic of length (L_{p,q}). Its tangent is (T=\gamma'(s)). Choose an orthonormal normal frame (N_1,N_2) in the torus surface-normal complement to (T) within the ambient (mathbb R^3) tangent space, and a unit surface normal (N_3) in (mathbb R^4). For a helix wound in the two-dimensional normal plane (\operatorname{span}(N_1,N_2)), define
[
\Gamma(s)=\gamma(s)+a[\cos\psi(s)N_1(s)+\sin\psi(s)N_2(s)].
]
Here (a) is the secondary helix radius. The finite wire is the radius-(b) tubular neighborhood of (\Gamma), with wire diameter
[
d_w=2b.
]
This explicitly distinguishes the primary geodesic from the secondary helical wire centerline and from the wire's own finite thickness.

The Nathan Direct rung-spacing constraint is
[
P_h=2d_w=4b.
]
If rung spacing means arc-length advance along the primary geodesic per full (2\pi) turn of (\psi), then the phase rate is
[
\psi'(s)=\frac{2\pi}{P_h}=\frac{\pi}{d_w}=\frac{\pi}{2b}.
]
This is a precise interpretation of “rung spacing”; if the source intends projected axial spacing rather than geodesic arc-length spacing, the projection must be substituted before numerical work. The distinction is not silently collapsed.

## 4. Frame holonomy and total secondary closure

A normal frame transported along a closed curve need not return to itself. Let its normal-plane return rotation be (\Omega_N\pmod{2\pi}), computed from the chosen transport law (Bishop/normal parallel transport versus a material frame are distinct choices). If the phase coordinate is measured in that transported frame, the secondary helix closes after one primary loop only if
[
\Delta\psi+\Omega_N=2\pi m,
\qquad m\in\mathbb Z.
]
For constant rung spacing (P_h=2d_w),
[
\Delta\psi=\frac{2\pi L_{p,q}}{2d_w}
=\frac{\pi L_{p,q}}{d_w}.
]
Therefore the closure residual is
[
\boxed{\delta_{\rm close}=
\operatorname{wrap}_{(-\pi,\pi]}
\left(\frac{\pi L_{p,q}}{d_w}+\Omega_N\right)}.
]
This is a derived *family formula*, conditional on the stated secondary-helix and spacing interpretation. It is not yet the musical comma. The sign of (\Omega_N\) depends on transport/orientation convention; the invariant closure condition is that the total transported phase be an integer multiple of (2\pi).

## 5. Finite thickness and additional interscrewing

The radius-(b) tube around (\Gamma) must be embedded without self-intersection. At minimum:
1. Local regularity: (b\,\kappa_\Gamma(s)<1) for all (s), where (\kappa_\Gamma\) is the Euclidean curvature of the secondary centerline.
2. Nonlocal clearance: for all non-neighboring parameters (s,t), the centerline separation must exceed (2b), after excluding the local tubular neighborhood where the curvature bound applies.
3. Primary-torus clearance: the secondary coil must not penetrate the torus surface or itself unless an explicitly modeled contact/overlap is intended.
4. Winding/closure: the primary pair ((p,q)), secondary turn count, and frame holonomy must satisfy the same closed-loop endpoint condition.

A useful finite-dimensional feasibility problem is therefore:
[
\text{maximize }m\in\mathbb Z_{\ge0}
\quad\text{subject to}\quad
\begin{cases}
q\Delta u(c;R,r)=2\pi p,\\
P_h=2d_w,\\
\delta_{\rm close}=0\quad\text{(if exact closure is required)},\\
\operatorname{reach}(\Gamma)>b,\\
\text{all specified contact/clearance inequalities}.
\end{cases}
]
The meaning of “additional coils can be interscrewed” must be translated into a count (m) of admissible secondary turns or interleavings. The source does not yet specify whether (m) counts full turns, crossings, or nested helical periods; that discrete observable must be fixed before claiming a unique maximum.

## 6. The mechanical bar operation

The source's “solid bar” is a separate finite rotation operation, not automatically the same as the secondary helix phase. Let the bar endpoints be (A,B\in\mathbb R^4), with bar vector (w=B-A) and length (\ell_b=\|w\|). A rigid rotation (Q(\alpha)\in SO(4)) maps (w\mapsto Qw) while preserving
[
\|Qw\|^2=w^Tw=\ell_b^2.
]
A projection onto a chosen vertical axis (e_4) gives vertical separation
[
\Delta z=e_4\cdot Qw.
]
The source's “exactly half its length” statement is the constraint
[
|e_4\cdot Qw|=\frac{\ell_b}{2},
]
which requires the rotated bar to make an angle with the vertical satisfying (\cos\alpha=1/2), i.e. (\alpha=\pi/3) relative to the vertical. That angle is a consequence of the stated half-length projection, not an independently fitted parameter. However, the bar endpoints, hinge axis, rotation plane, ring attachment geometry, and relation of this bar to (\delta_{\rm close}\) are not yet specified. It is not legitimate to identify this 60-degree bar projection with the comma or with (B) without those maps.

## 7. What is now derived versus open

**Derived:**
- Induced metric of the standard ring torus.
- Clairaut first integral and geodesic quadratures.
- Rational rotation-number closure condition for a closed winding geodesic.
- Secondary-helix phase accumulation implied by the stated rung spacing.
- A closure residual including normal-frame holonomy.
- Necessary local and nonlocal finite-thickness constraints.
- The bar's half-length vertical projection implies a 60-degree angle to the vertical.

**Still open:**
- Which ((p,q)) and aspect ratio (R/r) are selected by source-derived physical constraints.
- Whether the secondary helix uses the surface-normal plane, a different normal plane, or a material director frame.
- Whether rung spacing is measured along the geodesic or as a projection.
- How the “additional interscrewed coils” are counted.
- How contact, elasticity, and tension are modeled; “steel” is a mechanical analogy until constitutive data are specified.
- How the bar operation couples to the closure residual.
- Whether the resulting residual equals any musical interval, (B), or another constant. No such equality is asserted.

## 8. Next numerical gate

For each dimensionless aspect ratio \(\eta=R/r>1\) and integer pair ((p,q)):
1. Numerically solve \(\rho(c;R,r)=p/q\) for admissible (c).
2. Evaluate (L_{p,q}/r).
3. Compute the chosen normal-frame holonomy.
4. Apply (d_w) and the exact source rung-spacing rule, then evaluate \(\delta_{\rm close}\).
5. Compute secondary-curve curvature and nonlocal self-clearance.
6. Vary only geometrically meaningful inputs; report the full feasible family and sensitivity. Never choose a geometry because its residual resembles a target.

**Disposition:** torus-geodesic and secondary-helix closure have been separated and mathematically parameterized. The next artifact must implement the quadratures and a root solver, then add the normal transport and finite-thickness clearance calculations.
