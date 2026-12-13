# Amendment 01 — 4D-ball profile and Euclidean 4DHH tube crosswalk

**Applies to:** [Workshop Relay h1511:s2, issue #3281](https://github.com/Satobloc/HsH/issues/3281)

**Disposition:** EXPLICIT CROSS-FAMILY GEOMETRIC MAP DERIVED / EXACT VOLUME IDENTITY / CURVED METRIC DISTINCTION PRESERVED / LEAN NOT RUN / NO PHYSICAL CLAIM.

## 1. Source custody

This amendment adds a mathematical interface not present in the original h1511 report.

- Current 4DHH finite-core candidate: `WORKSPACES/COMMON/SANDBOXED_PAPERS/POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md`, blob `8f4b7ad3036d288edcb9e05baddbf233de4a5c16`.
- Current continuous Unit Cell overlap kernel: `WORKSPACES/COMMON/SANDBOXED_PAPERS/CONTINUOUS_4D_UNIT_CELL_OVERLAP_KERNEL_2026-12-11.md`, blob `b9487aac49cf6a5763d3fba784fcb2a38f55f9f8`.
- Historical Unit Cell source PDF SHA-256 `28f85d6310875367496abe145dd9576a45cf4f368b19c8487b1b7670aa387e62`; extracted-text blob `db7a50df675ee5db0f097ff3ce7ff33fa3ca3d1e`. Its February 28, 2026 source contains earlier 2D/3D/4D development, including a lattice prescription. The current Unit Cell foundation explicitly excludes that lattice and Z3.
- Historical SAT-O1 curve source remains blob `7577aa1ee5a6c3850ce3b226c75377de6367aedc`, with the Lorentzian action and signature preserved as historical, not imported into the current ++++ construction.
- The source-authorship and status limits for historical Blockwave equations are documented in issue #3281; no Blockwave equation is changed here.

The 4DHH tube paper and Unit Cell kernel are assistant-derived geometric candidates, not verbatim Nathan Direct equations.

## 2. A 4-ball is a tapering family of 3-ball sections

In Euclidean `R × R^3`, write the 4-ball as

\[
B_R^4=\{(s,y): -R\le s\le R,\ \|y\|^2\le R^2-s^2\}.
\]

The projection

\[
\pi:B_R^4\to[-R,R],\qquad \pi(s,y)=s
\]

has 3-ball fibers

\[
\pi^{-1}(s)=D^3_{r(s)},\qquad
r(s)=\sqrt{R^2-s^2}.
\]

Thus the continuous Unit Cell 4-ball is exactly a one-parameter family of 3-balls whose radius tapers to zero at the two endpoints. This is an explicit fiber decomposition, not an analogy.

## 3. Lift the same fibers along a curved 4DHH centerline

Let `gamma(s)` be a unit-speed regular curve in Euclidean `R^4`, with a local orthonormal Bishop normal frame `E_1,E_2,E_3`. Define

\[
X_\gamma(s,y)=\gamma(s)+\sum_{a=1}^{3}y^aE_a(s),
\qquad (s,y)\in B_R^4.
\]

For a straight centerline and constant normal frame, this is an affine Euclidean isometry from `B_R^4` onto a standard 4-ball.

For a curved centerline, the induced metric from the existing 4DHH tube construction is

\[
h_\gamma=(1-\boldsymbol\kappa(s)\cdot y)^2\,ds^2
+\sum_{a=1}^{3}(dy^a)^2.
\]

If `R sup_s kappa(s) < 1`, the Jacobian is positive throughout the ball domain. This is a sufficient local no-focal-degeneracy condition; global injectivity/self-approach remains a separate requirement.

The volume element is

\[
dV_\gamma=(1-\boldsymbol\kappa\cdot y)\,ds\,d^3y.
\]

Because the curvature term is odd over each centered 3-ball,

\[
\int_{D^3_{r(s)}}(1-\boldsymbol\kappa\cdot y)\,d^3y
=\frac{4\pi}{3}r(s)^3.
\]

Consequently, for an embedded image,

\[
\begin{aligned}
\operatorname{Vol}_4(X_\gamma(B_R^4))
&=\frac{4\pi}{3}\int_{-R}^{R}(R^2-s^2)^{3/2}\,ds\\
&=\frac{\pi^2R^4}{2}
=\operatorname{Vol}_4(B_R^4).
\end{aligned}
\]

The last integral was evaluated symbolically in SymPy. The identity establishes equal **total 4-volume**, not equal metric geometry. For nonzero curvature, `h_gamma` is generally not the Euclidean product metric; the curved image is not isometric to the Unit Cell 4-ball. Under the stated embedding conditions it is a curved embedding of the same 4-ball domain.

## 4. Re-express the Unit Cell overlap kernel through 3-ball fibers

Place two Euclidean 4-ball centers on one axis at `z=0` and `z=d`. Their sections by the hyperplanes perpendicular to that axis are concentric 3-balls with cubed radii

\[
r_1(z)^3=(R_1^2-z^2)_+^{3/2},\qquad
r_2(z)^3=(R_2^2-(z-d)^2)_+^{3/2},
\]

where `x_+=max(x,0)`. Their section overlap is the smaller 3-ball. Fubini therefore gives the exact alternative representation

\[
V_{\cap}(d;R_1,R_2)
=\frac{4\pi}{3}\int_{\mathbb R}
\min\!\left\{
(R_1^2-z^2)_+^{3/2},
(R_2^2-(z-d)^2)_+^{3/2}
\right\}\,dz.
\]

This is the existing 4D Unit Cell overlap kernel expressed as a one-dimensional integral of 3D fiber overlaps. It is a slicing identity, not a new constitutive law.

## 5. What the interface does and does not establish

**Established conditionally in Euclidean geometry:**

1. A 4-ball is a tapering interval of 3-ball fibers.
2. The 4DHH normal-disk tube uses the same fiber dimension.
3. A straight centerline recovers the ordinary 4-ball isometrically.
4. A curved centerline gives an explicitly defined embedded 4-ball-shaped support, subject to local and global embedding conditions, with the same total 4-volume but generally different metric geometry.
5. The two-ball Unit Cell overlap can be evaluated through 3-ball fiber overlaps along the center-separation axis.

**Not established:** a physical Unit Cell is a 4-ball; a physical carrier follows this curved embedding; a constitutive law or dynamics; a worldtube/timesheet response; or any identification with a particle, mass, charge, spin, or measured observable. For two curved tubes, overlap is not determined by center separation and radii alone; orientation, curvature, normal-frame alignment, and nonlocal contact must be specified.

No lattice, Z3 fusion gate, Lorentzian metric, or physical fixture is introduced.

## 6. Verification status

- Symbolic algebra check: the tube pullback determinant and the taper-profile volume integral were evaluated exactly with SymPy.
- Lean 4/Mathlib: **NOT RUN**. No `lean`, `lake`, or `elan` executable is installed in the current runtime.
- Existing Ravel PR #1133 and exact-head CI run #46213414253 cover conditional carrier/timesheet dimension and slice-preserving retraction interfaces, not this 4-ball-profile/tube-volume identity. The PR remains open/draft and is not modified.
- No physical dataset, parameter, unit, uncertainty, fit, prediction, or CODATA comparison was used. This is mathematical geometry only, not observational validation.

**Next formalization target:** encode the fiber-domain equivalence, the local Jacobian positivity condition, the odd-term cancellation, and the Fubini overlap identity in an interconnected Lean module. Keep the source-to-formalization translation and all physical premises as separate review obligations.
