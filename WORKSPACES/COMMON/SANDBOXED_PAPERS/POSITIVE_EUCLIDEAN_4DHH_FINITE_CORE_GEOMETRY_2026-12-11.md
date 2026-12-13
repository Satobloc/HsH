# Positive-definite 4D hyperhelix and finite-core tube: first geometry kernel

**Date:** 2026-12-11  
**Status:** DERIVED GEOMETRIC CANDIDATE / SYMBOLICALLY CHECKED / NUMERICAL UNIT TESTS PENDING  
**Lane:** 4DHH → finite-core tube  
**Signature:** native Euclidean (++++) only  
**Excluded:** Lorentzian metric, timelike normalization, lattice, (Z_3), fusion gates, (Q\leq3), and any imported SAT-X action.

## 1. Source custody and scope

The historical SAT-O1 file `SATOBLOC/SAT O1 4D.txt` (archive blob `7577aa1ee5a6c3850ce3b226c75377de6367aedc`) supplies the *shape* of a one-parameter sinusoidal 4-coordinate centerline. Its original metric and action are explicitly Lorentzian and are **not** carried over. This artifact re-embeds only the coordinate ansatz in a positive-definite Euclidean four-space as a new, clearly labeled construction.

The archived `4DHH LAGRANGIAN (nolat).pdf` extraction (blob `24d202bdbc79f3c0d83cfd8a9db584479eed5444`) is not accepted as a native-signature specification: despite its filename, its text contains `\sqrt{-g}`, Lorentzian inversion, a 24-cell lattice, (Z_3), and a (Q\leq3) gate. Its opening is assistant/collaborator-voiced. It remains a historical candidate document only.

The same-day Ariadne translation (blob `882cf8102c9ddce4d2d8c1c246ba679227ef1676`) already identifies the key missing map: a 1D centerline is not itself a 4D finite-core tube. This artifact takes the next narrow step: derive the Euclidean tube metric and its local validity condition. It does not claim uniqueness or physical validation.

## 2. Euclidean centerline

Let ((\mathbb R^4,\delta)) be the native geometry, with
[
\delta=\operatorname{diag}(1,1,1,1).
]
Use a length parameter (s\in I\subset\mathbb R), amplitudes (A_i\) with length units, wave numbers (k_i\) with inverse-length units, and phases (\phi_i\):
[
\gamma(s)=
\begin{pmatrix}
s\\
A_1\sin(k_1s+\phi_1)\\
A_2\sin(k_2s+\phi_2)\\
A_3\sin(k_3s+\phi_3)
\end{pmatrix}.
]
This is a re-embedded candidate ansatz, not a claim that the old Lorentzian interpretation survives.

Its first and second derivatives are
[
v=\gamma'=
\begin{pmatrix}
1\\ A_1k_1\cos\psi_1\\ A_2k_2\cos\psi_2\\ A_3k_3\cos\psi_3
\end{pmatrix},
\quad
a=\gamma''=
\begin{pmatrix}
0\\-A_1k_1^2\sin\psi_1\\-A_2k_2^2\sin\psi_2\\-A_3k_3^2\sin\psi_3
\end{pmatrix},
\quad \psi_i=k_is+\phi_i.
]
The Euclidean speed is
[
q(s)^2=\langle v,v\rangle
=1+\sum_{i=1}^3(A_ik_i)^2\cos^2\psi_i\geq1.
]
Therefore the curve is regular everywhere on its parameter domain. The Euclidean curvature is
[
\kappa(s)=
\frac{\sqrt{\langle a,a\rangle\langle v,v\rangle-
\langle v,a\rangle^2}}{\langle v,v\rangle^{3/2}}.
]
This expression is nonnegative and has units (L^{-1}). No Lorentzian norm or timelike condition appears.

## 3. Finite-core lift by the normal bundle

For any smooth regular curve in Euclidean (\mathbb R^4), its normal space has dimension three. Let
[
T(s)=\frac{v(s)}{q(s)}
]
and choose a local orthonormal **Bishop (parallel normal) frame**
(E_1,E_2,E_3) satisfying
[
\langle E_a,T\rangle=0,\quad
\langle E_a,E_b\rangle=\delta_{ab},\quad
T'=\sum_{a=1}^3\kappa_a E_a,\quad
E_a'=-\kappa_a T.
]
Here (s) is arc length; equivalently reparameterize the curve by
(\ell(s)=\int^s q(\xi)d\xi). The components obey
(\sum_a\kappa_a^2=\kappa^2).

Define the normal-disk map
[
X(\ell,y)=\gamma(\ell)+\sum_{a=1}^3 y^aE_a(\ell),
\qquad y\in D_r^3=\{y\in\mathbb R^3:\|y\|<r\}.
]
Its image
[
W^4=X(I_\ell\times D_r^3)
]
is a four-dimensional finite-core tube. The lateral boundary is
[
\partial_\perp W^4=X(I_\ell\times S_r^2),
]
a three-dimensional hypersurface. This is the dimensionally correct lift of a 1D core into a 4D volume; it is not a 5D construction.

## 4. Induced tube metric and volume element

Differentiate the tube map:
[
\partial_\ell X
=T+\sum_a y^aE_a'
=\left(1-\sum_a\kappa_a y^a\right)T,
\qquad
\partial_{y^a}X=E_a.
]
Consequently the pullback of the positive-definite ambient metric is
[
h=(1-\boldsymbol\kappa\cdot y)^2d\ell^2+
\sum_{a=1}^3(dy^a)^2,
\qquad
[h_{ij}]=\operatorname{diag}((1-\boldsymbol\kappa\cdot y)^2,1,1,1).
]
Thus
[
\det h=(1-\boldsymbol\kappa\cdot y)^2,
\qquad
dV_W=\sqrt{\det h}\,d\ell\,d^3y
=|1-\boldsymbol\kappa\cdot y|\,d\ell\,d^3y.
]
On a tube domain satisfying (r\,\kappa_{\max}<1), the factor is strictly positive, the local coordinate map has no focal degeneracy, and
[
dV_W=(1-\boldsymbol\kappa\cdot y)\,d\ell\,d^3y.
]
The condition is sufficient and local. It does not prevent distant self-intersection of a highly coiled centerline; global injectivity must be checked separately.

A useful cross-sectional identity follows by integrating over the centered ball:
[
\int_{D_r^3}(1-\boldsymbol\kappa\cdot y)\,d^3y
=\operatorname{Vol}(D_r^3)
=\frac{4\pi r^3}{3},
]
because the odd linear term integrates to zero. Therefore, where the tube is embedded and the Bishop construction is valid, its local 4-volume per unit centerline arc length equals the Euclidean cross-sectional 3-ball volume. Curvature changes the pointwise Jacobian and the admissible radius, but not this centered cross-sectional integral.

## 5. Nested core layers without a lattice

A nested one-carrier construction can be represented by radii
[
0<r_0(\ell)<r_1(\ell)<\cdots<r_N(\ell),
\qquad
W_j=X(I_\ell\times D^3_{r_j}).
]
Then (W_0\subset W_1\subset\cdots\subset W_N), subject to the same local and global injectivity conditions. This is a continuous nested-tube representation; it introduces neither a discrete lattice nor a (Z_3) fusion rule. It does **not** yet specify what the layers physically are, how their radii are selected, or what dynamics/constitutive law governs them.

## 6. Explicit unresolved items

1. **Parameter and scale:** whether (s) is a geometric coordinate, arc length, or another source-defined parameter; how the (A_i,k_i) are fixed.
2. **Core profile:** constant radius versus (r_j(\ell)), and whether the cross-section is a ball or a more general positive-definite normal profile.
3. **Global embedding:** nonlocal self-approach/self-intersection and injectivity radius for a coiled centerline.
4. **Dynamics/action:** no action has been asserted. A line action and a bulk tube action have different integration domains and must not be conflated.
5. **Timesheet/readout:** no timesheet embedding or intersection law is added here.
6. **Blockwave interface:** no phase, connection, current, or response term is imported until its tensor type and Euclidean transformation law are specified.
7. **Physical identification:** this geometric construction alone does not identify particles, mass, charge, spin, or an empirical observable.

## 7. Reproducibility

The companion `euclidean_4dhh_tube.py` uses only the Python standard library. It evaluates (q^2), curvature, the local tube metric determinant, and the sufficient (r\kappa<1) condition. The tests are algebraic/numerical checks of this construction, not empirical tests of SAT/H(s)H.

**Current result:** the 1D → 4D tube lift is now explicitly defined in (++++) geometry, with a derived pullback metric, volume Jacobian, and a sufficient local regularity bound. The remaining physical and cross-sector maps stay open.
