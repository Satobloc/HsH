# Tern h1666:s4 — SAT-O O1 source-faithful Euclidean kinematics and variational gap

**Nominal UTC:** 2026-12-19T10:48Z  
**Run key:** REVROT3-19-20261011:1666:s4  
**Routing:** \(h=1666\), \(5h+4=8334\), \(8334\bmod19=12\): Tern Rook (index 12) → Morrow (index 13). Routing labels only; no worker/thread authentication is implied.

**Disposition:** HISTORICAL O1 SOURCE READ / EUCLIDEAN KINEMATICS DERIVED / VARIATIONAL COMPLETION CONDITIONAL / NO PHYSICAL DATA / NO THEORY PROMOTION.

## 1. Source and current priority

The exact historical source is 'Satobloc/SAT_THEORY_ARCHIVE_2023-25/SATOBLOC/SAT O1 4D.txt', blob '7577aa1ee5a6c3850ce3b226c75377de6367aedc', 3,521 bytes. Its text describes a 1D curve in \(\mathbb R^{3,1}\), a hyperhelical ansatz, and the action
\[
S[\gamma]=\int d\lambda\,L,\qquad
L=\frac12 m\,v^\mu v_\mu-V_{\rm tension}(\gamma).
\]
It calls \(v^\mu v_\mu\) Minkowski-normed, but does not specify the signature convention or the explicit potential. This is HIST, not the current Euclidean H(s)H specification.

The current 2026-12-16 steering priority is stepwise construction of a working SAT model in natural units and \(w=ct\), then its H(s)H worldtube formulation. The 2026-12-11 science-first issues #3229/#3239 are supporting context; the 2026-12-16 steering text is the newer priority.

## 2. Exact source ansatz, re-expressed with \(w=ct\)

Preserve the historical curve shape but explicitly map its first coordinate to \(w\):
\[
\gamma_E(\lambda)=
\left(w,x,y,z\right)
=
\left(\lambda,
A_x\sin(k_x\lambda+\phi_x),
A_y\sin(k_y\lambda+\phi_y),
A_z\sin(k_z\lambda+\phi_z)\right).
\]
Here \(\lambda,w,A_i\) have dimensions of length; \(k_i\) have inverse-length dimensions; \(\phi_i\) are dimensionless. In natural units \(c=\hbar=1\), \(w=t\) numerically, but \(w\) remains a length coordinate.

Define \(\alpha_i=A_i k_i\), dimensionless. Then
\[
\dot\gamma_E=
(1,\alpha_x\cos\theta_x,\alpha_y\cos\theta_y,\alpha_z\cos\theta_z),
\quad \theta_i=k_i\lambda+\phi_i,
\]
and the positive-definite Euclidean speed is
\[
\boxed{\|\dot\gamma_E\|^2
=1+\sum_i\alpha_i^2\cos^2\theta_i.}
\]
Thus
\[
\boxed{\frac{ds_E}{d\lambda}
=\sqrt{1+\sum_i\alpha_i^2\cos^2\theta_i}.}
\]
This is a geometric kinematic identity, not a physical prediction.

For comparison only, with the explicitly chosen historical-control signature \((-+++)\),
\[
v_M^2=-1+\sum_i\alpha_i^2\cos^2\theta_i.
\]
With \((+---)\) the sign is reversed. Since the source does not specify which convention it uses, its scalar kinetic term is sign-ambiguous until that choice is recovered. The Euclidean expression above is a separately labeled current-geometry reconstruction, not a silent correction to the historical source.

## 3. Dimensional check

Taking \(\lambda\) as a length parameter and using \(c=\hbar=1\):
\[
[\lambda]=E^{-1},\quad [A_i]=E^{-1},\quad [k_i]=E,\quad
[\alpha_i]=1.
\]
Since \(\dot\gamma\) is dimensionless, a dimensionally consistent quadratic Lagrangian requires
\[
[m]=[V_{\rm tension}]=E.
\]
Then \(\int d\lambda\,L\) is dimensionless, as an action in units of \(\hbar\) should be. This is a conditional dimensional assignment; the historical source does not explicitly state these units or identify \(m\) more precisely.

## 4. Variational gap and a conditional oscillator completion

The sinusoidal ansatz alone does not follow from the displayed action. For fixed affine parameter \(\lambda=w\), fixed \(w\), Euclidean metric, and a potential depending on spatial coordinates only, the spatial Euler–Lagrange equations are
\[
m\ddot x_i+\frac{\partial V}{\partial x_i}=0.
\]
The stated ansatz has
\[
\ddot x_i=-A_i k_i^2\sin(k_i\lambda+\phi_i)
=-k_i^2x_i.
\]
Therefore it is a stationary path if, along the path,
\[
\frac{\partial V}{\partial x_i}=m k_i^2x_i.
\]
One sufficient conditional choice is
\[
V_{\rm osc}(\mathbf x)=\frac12m\sum_i k_i^2x_i^2.
\]
This is an ASSISTANT reconstruction that makes the ansatz solve the fixed-parameter Euclidean spatial equations. It is not found in the historical source and is not asserted as SAT's tension law. Other potentials can agree on the path while differing off it; the source does not select among them.

If \(\gamma^0\) is varied rather than fixed to \(\lambda\), or if reparameterization invariance is intended, the variational problem changes and needs an explicit constraint or parameter-invariant action. The source does not specify the admissible variation class, boundary conditions, or whether \(\lambda\) is fixed as \(w\).

## 5. Geometry: curve versus finite worldtube

The displayed \(\gamma:\mathbb R\to\mathbb R^4\) is one-dimensional. It does not by itself define a four-dimensional finite worldtube. A candidate finite tube needs additional normal-fiber data, for example
\[
W_r=\left\{\gamma(\lambda)+\sum_{a=1}^3\rho_aE_a(\lambda):
\sum_a\rho_a^2\le r(\lambda)^2\right\},
\]
with a specified orthonormal normal frame \(E_a\), radius profile \(r\), and non-self-overlap/reach conditions. This is a geometric completion proposal, not part of the verbatim O1 source. The normal-frame gauge issue in the same-day Nadir publication remains relevant: a material director and constitutive twist law must be defined before normal-frame rotation can be treated as physical twist.

## 6. Status and next exact step

- **HIST:** original O1 ansatz and quadratic action, source blob above.
- **DERIVED:** Euclidean speed and arclength density.
- **ASSISTANT:** natural-unit dimensional assignment and conditional oscillator potential.
- **OPEN:** source-defined tension potential; signature convention of the historical kinetic term; variation class; boundary conditions; finite-core/worldtube map; material framing.
- **MEASURED/PREDICTED/FITTED:** none. No CODATA values were inserted because the source supplies no calibrated amplitude, wavenumber, mass-equivalent parameter, measured system or dataset.
- **LEAN:** not run. No Lean toolchain was executed in this turn.

**Next bounded calculation:** recover the original O1 potential/variation context and competing one-drop equations through Mersearch/Mysearch; then compare their actual source-defined actions before choosing any oscillator or finite-core completion. Do not promote the conditional oscillator reconstruction to BEDROCK.
