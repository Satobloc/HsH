# Workshop Relay mathematical work supplement — 2026-12-16T1848Z | h1602:s4 | Amendment 01

**Amendment to:** canonical receipt `2026-12-16T1848Z_s4_meridian.md`, run key `REVROT3-19-20261011:1602:s4`. This is a follow-on mathematical continuation in that same h1602:s4 work thread after Nathan supplied the five solver-family starting constructions; it is **not** a new nominal run or receipt.
**Correct deterministic route:** \(h=1602,\ s=4,\ 5h+s=8014,\ 8014\bmod 19=15\): Meridian (index 15) → Mercer (index 16). This is routing metadata only. It does not authenticate a Meridian instance/thread or establish cross-thread delivery.
**Task preservation:** existing :48 task ID `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled with its exact saved hourly schedule `DTSTART;TZID=America/New_York:20261001T144800; RRULE:FREQ=HOURLY`; task prompt, phase, cadence and ID unchanged; no sixth task.

## Run identity correction

This addendum corrects the routing metadata of the first saved draft. The actual live task readback identifies its latest completed run as the 2026-12-16 18:48Z (:48 America/New_York) firing, h1602:s4, with Meridian selected. The h1603/Loom header was a mistaken calculation of a *future* firing and is not a second run. The erroneous draft path is being removed; use this corrected amendment and the original h1602 receipt.

## Starting material and status

The five equation groups below are transcribed from Nathan's 2026-12-16 message in this conversation. They are treated as the requested starting definitions, not as independently recovered historical originals. The user-supplied citation labels [1]–[22] were retained in the message but no bibliography accompanied them here; their bibliographic identities and source-to-equation correspondence remain unverified.

Status labels:
- **USER INPUT:** equations and intended solver-family names supplied in the current user message.
- **DERIVED:** algebraic/geometric consequences worked out below from those equations and explicitly stated assumptions.
- **EXISTING FORMAL RESULT:** an already committed Lean statement/build, with its exact scope noted.
- **OPEN:** missing definitions, branch choices, boundary conditions, or source mappings that prevent a stronger claim.

No physical dataset, measured system, numerical physical calibration, empirical validation, or theory promotion is claimed.

---

## 1. Universal Indicatrix (UI / TX)

### 1.1 Kinematics

**USER INPUT**
\[
y(\lambda)=r(\lambda)R(\lambda)x_0,\quad
x_0\in S^3,\quad r=c\lambda,\quad R\in SO(4),
\]
\[
\Omega=\dot R R^{-1}\in\mathfrak{so}(4),\qquad
\dot y=\dot r\,\hat y+\Omega y.
\]

Set \(q=Rx_0\). Since \(R^TR=I\) and \(x_0^Tx_0=1\),
\[
q^Tq=1,\qquad \hat y=q\quad(r>0).
\]
Differentiating \(RR^T=I\) gives
\[
\Omega^T=(\dot R R^T)^T=R\dot R^T=-\dot R R^T=-\Omega.
\]
Also \(\dot q=\dot R x_0=\Omega q\), hence
\[
\dot y=\dot r\,q+r\Omega q
      =\dot r\,\hat y+\Omega y.
\]
Skew symmetry gives \(q\cdot\Omega q=0\), so the radial and angular parts are orthogonal:
\[
\boxed{\|\dot y\|^2=\dot r^{\,2}+r^2\|\Omega q\|^2.}
\]

### 1.2 Norm normalization in the supplied effort Lagrangian

The proposed action is
\[
L_{\rm UI}=\frac12\dot r^{\,2}
+\frac12r^2\Omega_{\mu\nu}\Omega^{\mu\nu}.
\]

Under the Euclidean (++++) contraction,
\[
\Omega_{\mu\nu}\Omega^{\mu\nu}
=\|\Omega\|_F^2
=\sum_{a=1}^{4}\|\Omega e_a\|^2
\]
for any orthonormal basis \(\{e_a\}\) of \(\mathbb R^4\).

This is the full \(SO(4)\) generator norm. It is not generally equal to \(\|\Omega q\|^2\) for one selected \(q=Rx_0\). For \(q\) uniformly distributed over \(S^3\),
\[
\langle q_iq_j\rangle=\frac14\delta_{ij},
\qquad
\boxed{\left\langle\|\Omega q\|^2\right\rangle
=\frac14\Omega_{\mu\nu}\Omega^{\mu\nu}.}
\]
Thus the supplied angular term is four times the angular part of the normalized one-point sphere average, or equivalently the sum of the four orthonormal-column contributions. It is a coherent group-level effort norm; a derivation identifying it with a *single* trajectory's kinetic energy needs an additional normalization convention.

### 1.3 Conditional Euler–Lagrange equations

If \(L_{\rm UI}\) is varied as an unconstrained action in both \(r\) and \(R\), with fixed-endpoint variations and the standard bi-invariant Frobenius metric on \(SO(4)\), then
\[
\boxed{\ddot r-r\,\Omega_{\mu\nu}\Omega^{\mu\nu}=0,}
\qquad
\boxed{\frac{d}{d\lambda}(r^2\Omega)=0.}
\]
The second equation gives \(\Omega=J/r^2\) for constant \(J\in\mathfrak{so}(4)\), and therefore
\[
R(\lambda)=
\exp\!\left(J\int_{\lambda_0}^{\lambda}\frac{ds}{r(s)^2}\right)R(\lambda_0).
\]

**Important compatibility result:** \(r=c\lambda\) is a prescribed linear radial law. If it is also required to satisfy the *free radial Euler–Lagrange equation* above, then \(\ddot r=0\) forces \(\Omega_{\mu\nu}\Omega^{\mu\nu}=0\), hence \(\Omega=0\). Nontrivial rotation with linear \(r\) therefore requires \(r=c\lambda\) to be imposed kinematically (so \(r\) is not freely varied), or requires an additional radial force/constraint term. These are different variational models and should not be silently conflated.

**Existing formal result:** \`FORMAL_VERIFICATION/HsHVerification/UIRadialAngularIdentity.lean\` proves the conditional four-coordinate split
\[
\| \dot r\,u+r\dot u\|^2
=\dot r^2+r^2\|\dot u\|^2
\]
from \(u\cdot u=1\) and \(u\cdot\dot u=0\). It does not yet formalize \(u=Rx_0\), differentiability of \(R\), the \(SO(4)\) generator norm normalization, or the variational equations.

---

## 2. Whirligig / Whirlygig / Donut mechanism

### 2.1 Crossbar and Bishop ray

**USER INPUT**
\[
A=O_S+QC_1(\alpha),\qquad B=O_S+QC_2(\beta),
\]
\[
M=\frac{A+B}{2},\qquad d=\frac{B-A}{\|B-A\|},
\]
\[
v=\cos\phi\,n_1+\sin\phi\,n_2,\qquad
\phi=\omega_{\rm pen}\lambda+\phi_0,
\]
\[
P_{12}=M+\mu_*v,\qquad F_T(P_{12})=0.
\]

These definitions require \(A\ne B\). Then \(d\) is a unit crossbar direction. For a Bishop (rotation-minimizing) frame along \(d(\lambda)\), the frame vectors satisfy
\[
n_i\cdot d=0,\quad n_i\cdot n_j=\delta_{ij},\qquad
\boxed{\dot n_i=-(n_i\cdot\dot d)d,\quad i=1,2.}
\]
This is the zero-twist gauge: the frame changes only as needed to remain perpendicular to \(d\). With this frame and \(\|v\|=1\), \(v\cdot d=0\).

### 2.2 Exact torus ray-hit quartic

The user-supplied torus implicit function is
\[
F_T(X)=\bigl(\|X\|^2+R_T^2-r_T^2\bigr)^2
       -4R_T^2(X_1^2+X_2^2).
\]

Put \(X=M+\mu v\), and define the abbreviations
\[
a=M\cdot v,\quad
b=\|M\|^2+R_T^2-r_T^2,\quad
p=v_1^2+v_2^2,
\]
\[
q=M_1v_1+M_2v_2,\qquad h=M_1^2+M_2^2.
\]
For unit \(v\), direct expansion gives
\[
\boxed{
\begin{aligned}
F_T(M+\mu v)={}&\mu^4+4a\mu^3
 +(4a^2+2b-4R_T^2p)\mu^2\\
&+(4ab-8R_T^2q)\mu +(b^2-4R_T^2h).
\end{aligned}}
\]
Thus the ray/surface intersection is a quartic root problem, not a generic numerical surface search.

A precise branch rule is still required:
\[
\mu_*=\min\{\mu\in\mathbb R:\mu>0,\ F_T(M+\mu v)=0\}.
\]
This is defined only when at least one positive real root exists. Multiple positive roots represent multiple forward intersections; a repeated root can be a tangency and is numerically ill-conditioned. The source equation must specify whether the intended hit is the first forward hit, a selected wall (inner/outer), or another branch. A robust implementation must retain the complete real-positive root set and residuals before selecting one. \(R_T>r_T>0\) is the ordinary ring-torus case; horn/spindle cases have different geometry and should not be imported implicitly.

### 2.3 Master action and its field equation

**USER INPUT**
\[
L_{\rm total}=
\frac{\kappa}{2}\|H''\|^2+
\frac{\lambda_s}{2}(\|H\|^2-R^2)^2+
\frac{k}{2}\|H-G\|^2.
\]

Assume, conditionally, that \(H(\lambda),G(\lambda)\in\mathbb R^n\), that \(G\) is prescribed, and that
\(\mathcal S=\int L_{\rm total}\,d\lambda\). Since
\[
\frac{\partial L}{\partial H}
=2\lambda_s(\|H\|^2-R^2)H+k(H-G),\qquad
\frac{\partial L}{\partial H''}=\kappa H'',
\]
the second-order-derivative Euler–Lagrange equation is
\[
\boxed{
\kappa H^{(4)}
+2\lambda_s(\|H\|^2-R^2)H
+k(H-G)=0.}
\]
This is a fourth-order nonlinear vector ODE for constant \(\kappa,\lambda_s,k\). Its boundary data are part of the model: the boundary term is
\[
\left[\kappa H''\cdot\delta H'
-\kappa H'''\cdot\delta H\right]_{\rm endpoints}.
\]
Fixing both \(H\) and \(H'\) at the endpoints removes this term; free or mixed endpoint conditions produce different natural boundary conditions. The parameter, target \(G\), dimensions, coefficient units, and boundary conditions were not supplied, so this is a conditional field equation—not a fully specified dynamical model.

### 2.4 Existing Whirligig versions are distinct

Three code/construction tracks were located and must remain separate until a map or equivalence is derived:

1. \`tools/whirligig_rq/whirligig.py\`: older configurable 3D outer-wall, selected-contact rolling, Bishop connector and first-forward torus ray-hit engine; its build log reports 13/13 Python tests.
2. \`PUBLIC_SITE/instruments/whirligig/\`: later browser implementation with an inner-wall Analemma/rotational-lock mechanism; its geometry is not automatically the same as the older Python solver.
3. Candidate \`WORKSPACES/COMMON/WHIRLIGIG_AXIS_PINNED_CONSTRUCTION_2026-12-13.md\`, on existing branch \`construction/axis-pinned-equator-pen-2026-12-13\`, PR [#3356](https://github.com/Satobloc/HsH/pull/3356): a tangent-pinned direct-wall construction. It explicitly does **not** use the ray-hit quartic or the old no-slip gear law.

PR #3356's exact head \`1b89d7528c8109f70cc06685d033a6669defa48b\` has Lean 4 verification run [#49702292870](https://github.com/Satobloc/HsH/actions/runs/49702292870), job \`153102311803\`, SUCCESS; Lean 4.34.0 / Lake 5.0.0; 8,948 build jobs. Its new theorems cover positivity of the sphere-intersection parameter, non-vanishing of the equatorial projection, a projection norm identity, and a lower bound. The theorem-specific axiom output reports \`propext\`, \`Classical.choice\`, and \`Quot.sound\`; the workflow's separate global axiom audit was skipped. This formal result concerns the **axis-pinned candidate**, not the user-supplied ray-hit model, and does not establish historical-source fidelity, physical realization, or global injectivity.

---

## 3. Three Spheres — carrier geometry in \(\mathbb R^4\)

**USER INPUT**
\[
\|x-c_i\|^2=R^2,\quad i=1,2,3.
\]

Assume the three centers are noncollinear. Let
\[
V=\operatorname{span}\{c_2-c_1,c_3-c_1\},
\quad \dim V=2,
\]
and let \(O\) be the circumcenter of the triangle \(c_1c_2c_3\), lying in its affine plane. Subtracting the first sphere equation from the second and third yields
\[
2x\cdot(c_2-c_1)=\|c_2\|^2-\|c_1\|^2,
\]
\[
2x\cdot(c_3-c_1)=\|c_3\|^2-\|c_1\|^2.
\]
These two independent linear constraints fix the \(V\)-component of \(x\) to equal that of \(O\). Therefore every equidistant point has the form
\[
x=O+z,\qquad z\in V^\perp,\quad \dim V^\perp=2.
\]
Because \(O-c_i\in V\) and \(z\perp V\),
\[
\|x-c_i\|^2=\|O-c_i\|^2+\|z\|^2
            =R_c^2+\|z\|^2.
\]
The three-sphere intersection is therefore exactly
\[
\boxed{\{O+z:z\in V^\perp,\ \|z\|=\rho\}},
\qquad
\boxed{\rho=\sqrt{R^2-R_c^2}.}
\]
For \(R_c<R\), this is a circle \(S^1\) in the two-dimensional normal plane. At \(R_c=R\), it collapses to the single point \(O\). For \(R_c>R\), there is no real intersection.

For center-triangle side lengths \(a,b,c\) and area \(\Delta>0\),
\[
R_c=\frac{abc}{4\Delta}.
\]
For an equilateral triangle of side \(d\), \(R_c=d/\sqrt3\), so
\[
\boxed{\rho=\sqrt{R^2-\frac{d^2}{3}}},
\qquad
\boxed{\rho=0\iff d=\sqrt3R.}
\]

**Degenerate-center warning:** if \(\Delta=0\), the circumradius formula is undefined and the rank of the two linear constraints drops. The carrier need not be a circle; the collinear/coincident-center cases require separate treatment. No \(abc/(4\Delta)\) substitution is valid there.

---

## 4. Hagalaz — similarity composition and reciprocal quartic

### 4.1 Similarity group law

**USER INPUT**
\[
H=(t,\sigma,Q),\qquad u'=t+\sigma Qu,\quad
Q\in SO(4),\quad\sigma>0.
\]

For \(H_1=(t_1,\sigma_1,Q_1)\) followed by \(H_2=(t_2,\sigma_2,Q_2)\),
\[
\boxed{
H_2\circ H_1=
(t_2+\sigma_2Q_2t_1,\ \sigma_2\sigma_1,\ Q_2Q_1).}
\]
The identity is \(e=(0,1,I)\), and
\[
H^{-1}=(-\sigma^{-1}Q^{-1}t,\ \sigma^{-1},\ Q^{-1}).
\]
Thus the loop \(H_{20}\circ H_{12}\circ H_{01}=e\) is equivalent to the three independent conditions
\[
\boxed{\sigma_{20}\sigma_{12}\sigma_{01}=1,}
\]
\[
\boxed{Q_{20}Q_{12}Q_{01}=I,}
\]
\[
\boxed{
t_{20}+\sigma_{20}Q_{20}t_{12}
+\sigma_{20}\sigma_{12}Q_{20}Q_{12}t_{01}=0.}
\]
These are the scale, rotation, and translation closure conditions; none implies the others.

### 4.2 Reciprocal quartic factorization

**USER INPUT**
\[
P(z)=z^4-2(x+y)z^3+(4xy+2)z^2-2(x+y)z+1,
\quad x=\cos(\omega\tau),\ y=\cos(\nu\tau).
\]

Direct multiplication gives
\[
\boxed{P(z)=(z^2-2xz+1)(z^2-2yz+1).}
\]
For \(z\ne0\), set \(w=z+z^{-1}\). Dividing by \(z^2\) gives
\[
w^2-2(x+y)w+4xy=(w-2x)(w-2y)=0.
\]
The four roots are therefore
\[
z=x\pm\sqrt{x^2-1},\qquad z=y\pm\sqrt{y^2-1}.
\]
For real \(\omega\tau,\nu\tau\), these are
\[
\boxed{e^{\pm i\omega\tau},\quad e^{\pm i\nu\tau}.}
\]
The quartic is reciprocal: \(z^4P(1/z)=P(z)\).

The user-supplied quantity
\[
\Delta_q=(x-y)^2
=4\sin^2\!\frac{(\omega+\nu)\tau}{2}
  \sin^2\!\frac{(\omega-\nu)\tau}{2}
\]
is exact. Its interpretation needs a naming distinction: the discriminant of the reduced quadratic in \(w\) is \(4(x-y)^2\), so \(\Delta_q\) is that discriminant divided by four. It is not the full quartic discriminant. For the displayed monic quartic,
\[
\operatorname{Disc}(P)
=256(x-y)^4(x^2-1)(y^2-1).
\]
Consequently:
- \(x=y\) makes the two quadratic factors coincide and gives a repeated reciprocal pair.
- \(x=\pm1\) or \(y=\pm1\) gives a repeated root within the corresponding quadratic factor, even when \(x\ne y\).
These are distinct degeneracies and should not be collapsed into one discriminant condition.

---

## 5. Gendarme Graticule

**USER INPUT**
\[
\chi_h=\sin(2\beta)\sin(\alpha-\psi),
\quad
A(u;\ell)=\frac{\ell}{R+u}-\frac{\ell}{R},
\quad
\eta=\frac{\omega_{\rm minor}}{\omega_{\rm major}}.
\]

The axial-asymptopy expression simplifies exactly:
\[
\boxed{A(u;\ell)=-\frac{\ell u}{R(R+u)}.}
\]
For \(|u|<R\), its local expansion is
\[
A(u;\ell)
=-\frac{\ell u}{R^2}
+\frac{\ell u^2}{R^3}
-\frac{\ell u^3}{R^4}+\cdots.
\]
Also
\[
\frac{\partial A}{\partial u}=-\frac{\ell}{(R+u)^2}.
\]
For \(\ell>0\) and \(R+u>0\), outward \(u>0\) gives \(A<0\), inward \(u<0\) gives \(A>0\), and \(A(0;\ell)=0\).

The chirality scalar is bounded, \(-1\le\chi_h\le1\). It vanishes when \(\sin(2\beta)=0\) or \(\sin(\alpha-\psi)=0\), and changes sign under a one-factor sign reversal. It is a dimensionless orientation-sensitive descriptor under the supplied angle convention; a physical parity law or an invariant meaning requires the angle and frame transformation rules.

If \(\omega_{\rm major}\ne0\), \(\eta\) is a defined frequency ratio. For a constant-rate two-angle flow on a ring torus, rational \(\eta=p/q\) in lowest terms gives a closed orbit after \(q\) major turns and \(p\) minor turns; irrational \(\eta\) gives a non-closed dense linear orbit. This rational/irrational conclusion applies to constant frequencies, not automatically to a varying local ratio field.

The listed \((\pm u,\pm v,\pm\hat t)\) directions still need explicit orthogonality, orientation and coordinate definitions. The ring-torus parametrization can provide a standard local frame, but it must not be substituted for the intended Gendarme frame without source confirmation.

---

## Shared geometry and immediate mathematical frontier

The five constructions do not all yet inhabit the same ambient space:

- UI/TX: trajectories and rotations in Euclidean \(\mathbb R^4\).
- Whirligig ray-hit: torus, crossbar and ray geometry in \(\mathbb R^3\), unless an explicit 4D lift is supplied.
- Three Spheres: intersection of three 3-spheres in Euclidean \(\mathbb R^4\).
- Hagalaz: similarities of Euclidean \(\mathbb R^4\).
- Gendarme: ring-torus local geometry, with its full local frame still to be specified.

A solver-family integration requires explicit maps between these spaces, dimensions, parameters, and outputs. Similar vocabulary or visual resemblance is not a composition map.

### Saved work / handoff cursor

1. Continue UI/TX from the variational issue: decide whether \(r=c\lambda\) is prescribed or varied, fix the \(SO(4)\) norm convention, and formalize the skew-generator kinematics and group Euler–Lagrange equation.
2. Continue Whirligig from the quartic: define the allowed start region and \(\mu_*\) root policy, retain all positive roots and tangency cases, then compare the ray-hit track against—but do not merge it with—the existing old outer-wall, browser inner-wall, and axis-pinned direct-wall variants.
3. Formalize the Three Spheres affine-plane / \(S^1\) result under the noncollinear-center hypothesis; separately analyze rank-deficient centers.
4. Formalize Hagalaz's reciprocal factorization, the reduced-discriminant identity, and the similarity-group closure equations.
5. Define the Gendarme frame and transformation conventions before assigning invariant or physical meaning to \(\chi_h\), \(A\), or \(\eta\).

This is an assistant-authored derivation from the user-supplied equations and listed assumptions. It is not a verbatim historical source, independent reproduction, empirical validation, or promotion into BEDROCK.