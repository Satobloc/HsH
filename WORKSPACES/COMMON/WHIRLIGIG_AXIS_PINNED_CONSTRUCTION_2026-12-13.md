# Whirligig: axis-pinned equatorial pen construction

**Date:** 2026-12-13  
**Status:** candidate mathematical construction; reference implementation and default-profile checks executed. Not merged into or deployed as the canonical browser instrument.

## 1. Design requirements

The construction has two primary requirements, in order:

1. **Complete information coverage:** one crossbar sweep must carry its R follower through one complete ordered circuit of R and its Q follower through one complete ordered circuit of Q. Their material speeds and total lengths are independent.
2. **Minimum-period closure:** the composite mechanism and pen return to their initial state after one torus orbit.

The pen must remain continuously on the torus wall by construction. The output should be a continuous toroidal curve that can be unwrapped into a straight helical baseline plus a periodic deviation.

No no-slip condition, rolling law, contact-friction condition, or angular-velocity equality is assumed. The former browser's selected-contact no-slip equation and the derived `R/b` gear ratio are not part of this construction.

## 2. Torus and tangent-pinned sphere

Let `R` be the torus major radius and `b` its tube radius. The sphere has radius `b` and its center follows the torus centerline:

\[
C(\psi)=R e_r(\psi),\qquad
 e_r=(\cos\psi,\sin\psi,0),\quad
 e_\phi=(-\sin\psi,\cos\psi,0),\quad e_z=(0,0,1).
\]

The sphere's polar axis is pinned to the centerline tangent `e_phi`. Its equatorial plane is therefore perpendicular to `e_phi` and coincides with the torus tube's cross-sectional plane. Because the sphere radius equals the tube radius, the complete sphere equator is also the torus wall's cross-sectional circle.

Use the right-handed body-to-world frame

\[
Q_\psi(x,y,z)=x e_r-y e_z+z e_\phi.
\]

Thus the body polar axis maps to `e_phi`, while the body equator maps to the cross-sectional plane.

A body-equatorial unit vector `p=(p_x,p_y,0)` gives the pen point

\[
\boxed{P(\psi)=C(\psi)+b Q_\psi(p)}
\]

or, with `alpha = atan2(-p_y,p_x)`,

\[
\boxed{P(\psi)=(R+b\cos\alpha)e_r+b\sin\alpha e_z.}
\]

This lies on the torus wall identically. There is no torus-ray intersection and no inner/outer wall root selection.

Only the geometric ring-torus condition `R>b>0` remains. `R/b` is a free shape ratio, not a gear law. The former browser ratio `5.2236968642` may be retained as a reference viewport setting only.

## 3. R and Q source curves

Each source supplies a periodic scalar profile `f_i(t)`, with its own gain `g_i` and phase offset `delta_i`. The current browser's polar-aperture mapping is retained:

\[
F_i(t)=g_i f_i(t+\delta_i),\qquad
\rho_i(t)=0.78+0.20\tanh F_i(t).
\]

Hence `0.58 < rho_i < 0.98` radians: R remains wholly in the northern body hemisphere, Q wholly in the southern one.

The browser's monotone azimuth adapters are

\[
\beta_i(t)=t+0.11\left[\sin(2t+\kappa_i)-\sin\kappa_i\right]
+0.03\left[\tanh F_i(t)-\tanh F_i(0)\right],
\]

with `kappa_R=0` and `kappa_Q=0.7`. Their derivatives are

\[
\beta_i'(t)=1+0.22\cos(2t+\kappa_i)
+0.03 g_i f_i'(t+\delta_i)\operatorname{sech}^2(F_i(t)).
\]

A sufficient global monotonicity certificate is

\[
\boxed{0.78-0.03g_i\|f_i'\|_\infty>0.}
\]

This is a condition on admissible input profiles, not a sampled guess. If it fails, the adapter must be changed or its source gain reduced before the profile is admitted. The reference implementation requires a valid derivative bound.

The two closed curves on the unit body sphere are

\[
A_i(t)=
(\sin\rho_i\cos\beta_i,\;\sin\rho_i\sin\beta_i,\;\cos\rho_i)
\]

for R, and

\[
B_i(t)=
(-\sin\rho_i\cos\beta_i,\;-\sin\rho_i\sin\beta_i,\;-\cos\rho_i)
\]

for Q. In the second expression, the actual azimuth is `beta_Q + pi` and the south-polar sign is reversed.

## 4. One crossbar sweep; independent follower rates

Let `chi` be the rotating meridional-plane angle. The plane contains the body polar axis and has equatorial bearing `chi`:

\[
\Pi_\chi=\operatorname{span}\{(0,0,1),(\cos\chi,\sin\chi,0)\}.
\]

The R and Q followers are the unique intersections

\[
\boxed{t_R(\chi)=\beta_R^{-1}(\chi),\qquad
 t_Q(\chi)=\beta_Q^{-1}(\chi).}
\]

For one torus orbit set `chi=psi`, with `0 <= psi <= 2 pi`. Since each bearing map is strictly increasing and advances by `2 pi` over one material period,

\[
t_R(0)=t_Q(0)=0,\qquad
 t_R(2\pi)=t_Q(2\pi)=2\pi.
\]

Thus each follower completes exactly one full ordered circuit. Their instantaneous material rates are

\[
\frac{dt_R}{d\psi}=\frac{1}{\beta_R'(t_R)},\qquad
\frac{dt_Q}{d\psi}=\frac{1}{\beta_Q'(t_Q)},
\]

and their arclength rates are independently

\[
\frac{ds_i}{d\psi}=
\frac{\|A_i'(t_i)\|}{\beta_i'(t_i)}.
\]

No equality of these rates or of the total lengths `L_R` and `L_Q` is imposed. Each curve can be normalized by its own arclength if a unit-progress coordinate is needed; spatially scaling the curves to equalize length is unnecessary.

For each `psi`, define the R and Q points

\[
A=A_R(t_R(\psi)),\qquad B=B_Q(t_Q(\psi)).
\]

The crossbar midpoint and unit direction are

\[
M=\frac{A+B}{2},\qquad d=\frac{B-A}{\|B-A\|}.
\]

Because `A` and `B` are unit sphere points, `M dot d=0` and `|M|<1`. The labelled pair is recoverable from `M` and the oriented unit direction `d`: since `M dot d=0` and both endpoints are unit vectors, `h=sqrt(1-|M|^2)` and `A=M-h d`, `B=M+h d`. No antipodal-endpoint assumption is used.

## 5. Analemma forcing of the perpendicular elbow

The retained equal-area spherical Analemma is

\[
\beta_A(t)=k\sin t\cos^2t,\qquad \phi_A(t)=2t,
\]

\[
G(t)=
(\cos\beta_A\cos 2t,\;\cos\beta_A\sin 2t,\;\sin\beta_A),
\qquad k=2.6349970962925298.
\]

Its spherical speed and one-circuit length on the unit sphere are

\[
v_A(t)=\sqrt{\beta_A'(t)^2+4\cos^2\beta_A(t)},
\qquad L_A=13.269135039606383.
\]

Choose the minimum one-circuit return: the Analemma makes one complete material traversal during one torus orbit. Its parameter is determined continuously by

\[
\boxed{\int_0^{t_A(\psi)}v_A(u)\,du
=\frac{L_A}{2\pi}\psi.}
\]

The Analemma longitude provides the elbow's rotational forcing phase:

\[
\boxed{\gamma(\psi)=\phi_A(t_A(\psi))=2t_A(\psi).}
\]

Thus the Analemma completes one material circuit and drives two elbow rotations. This is not the former two-Analemma-circuit rolling gear; that relation depended on the discarded no-slip construction.

Construct a smooth orthonormal frame perpendicular to the crossbar:

\[
u=\frac{e_3-(e_3\cdot d)d}{\|e_3-(e_3\cdot d)d\|},\qquad
v=\frac{d\times u}{\|d\times u\|},\qquad e_3=(0,0,1).
\]

The denominator is nonzero because `d` has both nonzero equatorial and axial components for `0<rho_R,rho_Q<pi/2`. The perpendicular elbow is

\[
\boxed{E(\psi)=\cos\gamma(\psi)u(\psi)+\sin\gamma(\psi)v(\psi).}
\]

It is unit and perpendicular to the crossbar. No threshold-based reference-axis switch is used.

The frame also gives a useful explicit winding calculation. Write

\[
N=\sqrt{(\sin\rho_R+\sin\rho_Q)^2+
          (\cos\rho_R+\cos\rho_Q)^2},\quad
\sin\delta=\frac{\sin\rho_R+\sin\rho_Q}{N},\quad
\cos\delta=\frac{\cos\rho_R+\cos\rho_Q}{N}.
\]

Because both apertures remain in `(0, pi/2)`, `0 < delta < pi/2`, and the crossbar direction is

\[
d=-\sin\delta\,e_r(\chi)-\cos\delta\,e_3.
\]

The chosen frame therefore reduces to

\[
u=-\cos\delta\,e_r(\chi)+\sin\delta\,e_3,
\qquad v=e_\phi(\chi).
\]

Consequently, the elbow's equatorial component is

\[
E_{\rm eq}=-\cos\delta\cos\gamma\,e_r(\chi)
             +\sin\gamma\,e_\phi(\chi).
\]

As `chi` makes one positive turn, the local meridional frame turns once. As `gamma=2t_A` makes two positive turns, the vector's angle in that local equatorial frame makes two turns in the opposite sense. Thus `E_eq` has net winding `-1` in the body equatorial plane. The positive ray from `M` to the sphere and its equatorial projection preserve this winding: continuously moving `M` to the origin cannot make the projected point singular, since `d dot e_3` remains nonzero. The defined pen angle `alpha=atan2(-p_y,p_x)` therefore has winding `+1`. This is a geometric winding result for the stated opposite-hemisphere, monotone-bearing construction, not a gear law.

## 6. Analytic sphere pin and equatorial pen

The elbow starts at the crossbar midpoint `M` and intersects the unit sphere along its positive ray. Since `|M|<1`, the positive intersection is the single quadratic root

\[
\lambda=-M\cdot E+
\sqrt{(M\cdot E)^2+1-\|M\|^2},
\qquad
S=M+\lambda E.
\]

This is an analytic sphere intersection, not a sampled torus-ray search. It gives `|S|=1`.

The projection pen is the meridional projection of `S` onto the sphere equator:

\[
\boxed{p=\frac{S-(S\cdot e_3)e_3}
{\|S-(S\cdot e_3)e_3\|}.}
\]

This is a point on the sphere surface and on its equator, hence continuously on the torus wall after the tangent-pinned frame map.

The equatorial denominator cannot vanish. `M dot d=0` and `E dot d=0`, so `S dot d=0`. Also `d dot e_3<0` because the two followers remain in opposite polar hemispheres. If `S` were either pole `+e_3` or `-e_3`, then `S dot d` would be nonzero, a contradiction. Therefore the equatorial projection is defined everywhere in the admissible domain.

## 7. One-orbit closure and helical unwrapping

Over `psi: 0 -> 2 pi`:

- the torus centerline completes one orbit;
- `chi` completes one crossbar sweep;
- R completes one material circuit;
- Q completes one material circuit;
- the Analemma completes one material circuit;
- its longitude phase `gamma=2 t_A` completes two turns;
- the crossbar frame and sphere intersection return to their initial states;
- the equatorial pen point returns to its initial state.

For the stated handedness, the moving crossbar frame contributes one turn and the projected two-turn elbow forcing contributes two turns in the opposite sense. The net pen winding around the tube is one. Thus the closed output is a `(1,1)` torus curve with a helical baseline plus periodic modulation.

Let `alpha(psi)` be the continuously unwrapped pen angle. Then

\[
\boxed{\alpha(\psi)=\psi+\alpha_0+\eta(\psi),\qquad
\eta(\psi+2\pi)=\eta(\psi).}
\]

Unwrap the torus using

\[
X=R\psi,\qquad Y=b\alpha(\psi).
\]

The baseline is the straight line

\[
Y_H=\frac{b}{R}X+b\alpha_0,
\]

and the residual is the ordinary periodic graph

\[
Y-Y_H=b\eta(X/R).
\]

A display may vertically magnify `eta` without changing the calculated curve. This coordinate unwrap is for reconstruction, not an isometric flattening of the curved torus.

## 8. Default-pair numerical checks

The reference implementation uses the browser's default demonstration pair:

- `R`: `f_R(t)=cos(2t)+(3/11)sin(3t)`, gain `0.55`;
- `Q`: `f_Q(t)=sin(3t)+(1/6)cos(5t)`, gain `0.60`;
- `kappa_R=0`, `kappa_Q=0.7`.

Global derivative bounds give

\[
\beta_R'\ge 0.7335>0,\qquad \beta_Q'\ge 0.711>0.
\]

The two spherical source-curve lengths are different (`L_R ~= 4.56197324`, `L_Q ~= 4.65272375` unit-sphere radii), and their initial material parameter rates differ (`dt_R/dpsi ~= 0.81293`, `dt_Q/dpsi ~= 0.81851`). Both nevertheless complete exactly one circuit.

A 1,401-point diagnostic evaluation of the continuous formula gave:

| Check | Result |
|---|---:|
| R material turns | 1 |
| Q material turns | 1 |
| Analemma material turns | 1 |
| Pen winding | 1 |
| Maximum torus implicit residual | `8.9e-16` |
| Maximum sphere residual | `4.4e-16` |
| Maximum elbow/bar orthogonality residual | `5.6e-16` |
| Minimum equatorial projection norm | `0.6626` |
| Trace seam distance | `2.8e-15` |
| Periodic helix deviation range | about `[-0.2023, +0.1820]` rad |

The 1,401 points are diagnostic/render evaluations of the parametric curve. They are not used to discover torus intersections, choose among roots, or infer continuity.

## 9. Scope and remaining tests

Established by this candidate:

- direct, continuous pen placement on the torus wall;
- one-circuit coverage of both R and Q;
- independent follower rates and unequal curve lengths;
- one-orbit closure for the default pair;
- analytic crossbar-normal sphere intersection;
- a smooth unwrapped single-helix baseline with periodic deviation.

Still to test across the full equation catalogue:

- global monotonicity certificates for each source adapter;
- degeneracies or collisions in the final pen trace across distinct R/Q pairs;
- sensitivity/conditioning of reconstructing the source pair from the composite trace alone.

Complete ordered follower coverage is the construction's information-coverage condition. A claim that the final scalar pen trace is a globally injective code for every arbitrary pair of source functions would be a stronger claim and is not asserted by these default-pair tests.

## 10. Reference implementation

The accompanying release bundle contains:

- `axis_pinned_analemma.py` — standard-library reference engine;
- `test_axis_pinned_analemma.py` — executable regression tests;
- the default unwrapped-curve CSV and SVG plots.

Run the tests from the extracted bundle directory:

```bash
python -m unittest -v test_axis_pinned_analemma.py
python axis_pinned_analemma.py
```

The intended HsH placement for later integration is `tools/whirligig_rq/`. The construction note is committed on the candidate branch; the reference engine and tests are supplied in the accompanying bundle and have not yet been copied into that branch. The canonical browser on `main` has not been changed.

The reference engine inverts each monotone bearing equation directly and computes the midpoint-to-sphere intersection analytically. Arclength quadrature is used only to evaluate the Analemma's continuous material-phase law.

## Provenance and supersession

This is a new construction assembled from the 2026-12-13 design discussion and the current R/Q and equal-area Analemma definitions in `PUBLIC_SITE/instruments/whirligig/index.html` and `ANALEMMA_CORRECTION_2026-10-21.md`. It is a candidate model, not a claim that these choices are uniquely forced by the historical Whirligig source. The old browser implementation remains unchanged on `main` pending review and browser integration.