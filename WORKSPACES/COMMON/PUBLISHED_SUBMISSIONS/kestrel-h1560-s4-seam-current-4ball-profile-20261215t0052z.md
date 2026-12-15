# Workshop Relay :48 — h1560:s4 | Kestrel — 4DHH / Unit Cell / Blockwave seam-current bridge

**Disposition:** NEW TYPED CROSS-FAMILY INTERFACE DERIVED / EXACT PROFILE INTEGRALS CHECKED / EXISTING LEAN DIMENSION GATES REUSED / NEW LEAN THEOREMS NOT RUN / SIGNATURE MAP OPEN / NO PHYSICAL VALIDATION / NO THEORY PROMOTION.

## 1. Routing, authority, and non-repetition

Nominal UTC hour: `h=1560` (2026-12-15 00:00Z hour).

\[
seq=5h+4=7804,\qquad 7804\bmod 19=14.
\]

- Selected ring label: **Kestrel**, index 14.
- Next ring label: **Meridian**, index 15.
- Selection is deterministic routing only. No authenticated Kestrel instance/thread or cross-thread delivery is claimed.
- Historical Kestrel role: cross-boundary synthesis companion, not primary source-audit owner. This pass uses existing source-custody work and adds a typed geometric bridge.
- Current HsH main read at `ded781e116bed02f92c8eb4d70839fddcf7296ca`.
- Existing :48 automation remains enabled and unchanged; no new task, branch, PR, cadence, phase, or theory status was created or changed.

This is not a repetition of:
- h1511 / [issue #3281](https://github.com/Satobloc/HsH/issues/3281): 4DHH tube–timesheet incidence;
- h1511 amendment / [issue #3282](https://github.com/Satobloc/HsH/issues/3282): continuous 4-ball / curved-tube fiber crosswalk;
- h1536: current Blockwave action-form source crosscheck.

The new work is the **2D boundary seam as a candidate rank-two current support**, plus a **normalized 2D normal-plane profile derived from the Unit Cell 4-ball** to regularize quadratic current terms.

## 2. Source custody — originals preserved, no silent equation substitution

Mersearch was not exposed as a callable tool in this runtime. No Mersearch request lane was overwritten or retriggered. The following is a bounded GitHub-source read, not an exhaustive Mersearch result.

### Historical SAT-O1 curve source

Archive file: `SATOBLOC/SAT O1 4D.txt`  
Git blob: `7577aa1ee5a6c3850ce3b226c75377de6367aedc`  
Explicit source date/byline: **not stated in file**.  
Archive snapshot read: `58e41852c3b1a69db70bef38caf4f4d6df9a1074`.

Verbatim source equations:

```tex
\gamma^\mu(\lambda) = \left( \lambda, A_x \sin(k_x \lambda + \phi_x), A_y \sin(k_y \lambda + \phi_y), A_z \sin(k_z \lambda + \phi_z) \right)

S[\gamma] = \int d\lambda \, L(\gamma^\mu, v^\mu)

L = \frac{1}{2} m v^\mu v_\mu - V_{\text{tension}}(\gamma)
```

The same file identifies the historical ambient as \(\mathbb R^{3,1}\), calls the filament one-dimensional, and describes a 4D worldtube as the volume swept by the vibrating filament. It does not provide the finite-core normal-disk map used by the later Euclidean candidate. Its Lorentzian metric/action remain historical and are not silently imported into the current `++++` construction.

### Current archived Blockwave equation forms

`..BRAMWELL_WORKSPACE/BRAM_CONVOS/BLOCKWAVE_EQs.txt`  
Git blob: `3428ee9a60c6303fe981a6dd4ec2b4dd311c5d3f`  
Explicit source date/byline: **not stated in file**.

Verbatim displayed action:

```tex
\mathcal{L}=\frac{M_P^2}{2}R+\frac{f_\theta}{2}(\partial\theta)^2-\Lambda_\theta^4(1-\cos\theta)+\mathcal L_u[g,u,X]+\mathcal L_J[g,u,J]+\frac{g_h}{2}F(\theta)J^{\mu\nu}J_{\mu\nu}.
```

The same file states \(u^\mu u_\mu=-1\) and \(\nabla_\mu J^{\mu\nu}=0\).

`🧱GALLEYS.txt`  
Git blob: `cdc149c8335a55317924416bdcd8d41ed5fe3488`  
Explicit source date/byline: **not stated in file**.

Verbatim displayed action form:

```tex
\mathcal L \;=\; \frac{M_P^2}{2}\,R
+\frac{f_\theta}{2}\,(\partial\theta)^2 - \Lambda_\theta^4(1-\cos\theta)
+\mathcal L_u[g,u]
+\mathcal L_J[g,u,J]
+\frac{g_h}{2}F_{\mu\nu}(\theta)J^{\mu\nu}
+\frac12 J_{\mu\nu}\,\mathcal M^{\mu\nu}{}_{\rho\sigma}(\theta,u)\,J^{\rho\sigma}
```

This file also uses the Lorentzian measure \(\sqrt{-g}\) and \(u^\mu u_\mu=-1\).

These are **distinct archived Blockwave forms**:
- `BLOCKWAVE_EQs.txt`: scalar \(F(\theta)J^{\mu\nu}J_{\mu\nu}\);
- `GALLEYS.txt`: linear \(F_{\mu\nu}(\theta)J^{\mu\nu}\) plus a quadratic response kernel \(J\mathcal M J\).

They are not normalized into one equation here. The separate 2025 assistant/NLM \(A_\mu=\alpha_*\nabla_\mu\theta\), \(F_{\mu\nu}=\nabla_{[\mu}A_{\nu]}\) construction is not either of these current archived forms and is not used as a Nathan Direct equation.

### Current geometric candidates

- 4DHH finite-core tube: `WORKSPACES/COMMON/SANDBOXED_PAPERS/POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md`, blob `8f4b7ad3036d288edcb9e05baddbf233de4a5c16`, dated 2026-12-11. **Assistant-derived geometric candidate**, Euclidean `++++`.
- Continuous Unit Cell overlap kernel: `WORKSPACES/COMMON/SANDBOXED_PAPERS/CONTINUOUS_4D_UNIT_CELL_OVERLAP_KERNEL_2026-12-11.md`, blob `b9487aac49cf6a5763d3fba784fcb2a38f55f9f8`, dated 2026-12-11. **Assistant-derived geometric candidate**, Euclidean `++++`, explicitly non-lattice and without a \(Z_3\) gate.
- Historical Unit Cell PDF SHA-256 `28f85d6310875367496abe145dd9576a45cf4f368b19c8487b1b7670aa387e62`; its February 28, 2026 extracted source includes a 24-cell lattice prescription. That older prescription is not carried into the current continuous Unit Cell candidate.
- The SAT Particle Zoo Lagrangian remains a separate tentative/mixed-provenance family. No map from it is asserted in this pass.

## 3. New geometric interface: the boundary seam

Work conditionally in an oriented Euclidean four-manifold \(M^4\).

Let:
- \(W^4\subset M^4\) be a finite-core tube from the existing 4DHH normal-disk construction;
- \(B^3=\partial_\perp W^4\) be its smooth lateral boundary;
- \(\Sigma_\tau^3\subset M^4\) be a smooth labelled timesheet section.

If \(B^3\) and \(\Sigma_\tau^3\) intersect transversely, define

\[
S_\tau=B^3\pitchfork\Sigma_\tau^3.
\]

Then

\[
\dim S_\tau=3+3-4=2.
\]

The timesheet remains a three-dimensional bulk/slice. \(S_\tau\) is only the two-dimensional interface between the tube boundary and that timesheet.

The relevant transverse-intersection dimensions are:

| Objects in \(M^4\) | Expected intersection dimension |
|---|---:|
| 1D core \(\gamma^1\) and 3D timesheet \(\Sigma^3\) | 0 |
| 4D tube region \(W^4\) and 3D timesheet \(\Sigma^3\) | 3 |
| 3D tube boundary \(B^3\) and 3D timesheet \(\Sigma^3\) | 2 |
| 2D worldsheet \(S_{\rm BW}^2\) and 3D timesheet \(\Sigma^3\) | 1 |

This keeps the core, bulk tube, tube boundary, timesheet, and any Blockwave worldsheet distinct. The seam is a candidate **joint** carrier; it does not establish that the physical interaction is boundary-localized.

The seam normal bundle has rank two:

\[
NS_\tau=(TS_\tau)^\perp,\qquad \operatorname{rank}NS_\tau=2.
\]

For an oriented seam in an oriented Riemannian four-manifold, its oriented orthonormal normal-frame group is

\[
SO(2)\cong U(1).
\]

Thus a normal-bundle connection \(\omega_N\) and curvature \(\mathcal F_N\) are natural *candidate* phase/curvature objects on the seam. A possible Blockwave comparison is

\[
i^*F_{\rm BW}\stackrel{?}{=}\mathcal F_N,
\]

where \(i:S_\tau\hookrightarrow M\). This is a test hypothesis, not an identification. It requires:
1. an oriented positive-definite normal plane;
2. a specified normal-frame convention;
3. a defined ambient \(F_{\rm BW}\), or a surface-level action using \(\mathcal F_N\) directly;
4. a signature-compatible map from the Lorentzian Blockwave source to the Euclidean 4DHH/Unit Cell geometry.

The last condition is currently absent. A Lorentzian normal plane need not have structure group \(SO(2)\); it can instead have an \(SO(1,1)\)-type structure. No Wick rotation or signature equivalence is assumed.

## 4. Candidate rank-two surface current and its conservation condition

A distributional tangent-bivector current supported on \(S_\tau\) can be defined by an embedding \(X:S_\tau\to M\):

\[
J_S^{\mu\nu}(x)=
\int_{S_\tau}
\left(
\partial_1X^\mu\partial_2X^\nu-
\partial_2X^\mu\partial_1X^\nu
\right)
\delta^{(4)}(x-X(\sigma))\,d^2\sigma.
\]

This is a **new proposed support map** for a rank-two current; it is not claimed to be the source's \(J^{\mu\nu}\).

For a test one-form \(\varphi_\nu\), the distributional divergence pairs with the boundary term:

\[
\left\langle \nabla_\mu J_S^{\mu\nu},\varphi_\nu\right\rangle
=-\int_{\partial S_\tau}X^*\varphi.
\]

Therefore

\[
\nabla_\mu J_S^{\mu\nu}=0
\]

when \(S_\tau\) is closed, or when the appropriate boundary current is separately included. This supplies a precise geometric condition for the Blockwave conservation equation. It does not prove that the archived Blockwave current is supported on this seam.

For a smooth ambient two-form \(F\), the linear coupling has the surface interpretation

\[
\frac12\int_M F_{\mu\nu}J_S^{\mu\nu}\,dV
=\int_{S_\tau}X^*F
\]

up to the chosen current normalization. This linear pairing is well-defined for a distributional surface current.

By contrast, \(J_S^{\mu\nu}J_{S\,\mu\nu}\) and \(J_S\mathcal M J_S\) multiply singular distributions. Those quadratic terms require a finite-width current or another explicit regularization. The 4DHH tube and the Unit Cell 4-ball provide a possible geometric route.

The degree bookkeeping is compatible but not conclusive: in four dimensions, a two-dimensional support has Poincaré-dual degree two. That matches a rank-two current by degree arithmetic. It does not prove that the source's \(J^{\mu\nu}\) is the seam current. The one-index SAT4D flux current, the rank-two Blockwave current, and the separate rank-three Page One paste remain different objects; Hodge duality in four dimensions does not turn a three-form into a two-form.

## 5. New Unit Cell bridge: the 4-ball's 2D normal-plane marginal

The existing continuous Unit Cell candidate uses a Euclidean four-ball. Let

\[
B_R^4=\{(n,z)\in\mathbb R^2\times\mathbb R^2:
\|n\|^2+\|z\|^2\le R^2\}.
\]

Its volume is \(\operatorname{Vol}_4(B_R^4)=\pi^2R^4/2\). Integrating the uniform four-ball measure over the complementary two coordinates gives a normalized profile on any chosen two-dimensional normal plane:

\[
\rho_R(n)
=
\frac{\operatorname{Area}\!\left(D^2_{\sqrt{R^2-\|n\|^2}}\right)}
{\operatorname{Vol}_4(B_R^4)}
=
\frac{2}{\pi R^4}(R^2-\|n\|^2)_+.
\]

Here \((x)_+=\max(x,0)\), and \(\rho_R\) is supported on \(\|n\|\le R\).

Exact radial integration gives

\[
\int_{D_R^2}\rho_R(n)\,d^2n=1,
\]

and

\[
\int_{D_R^2}\rho_R(n)^2\,d^2n
=\frac{4}{3\pi R^2}.
\]

The first identity preserves current weight per unit seam area. The second gives the exact normal-plane \(L^2\) factor for a quadratic current term, up to the chosen tangent-bivector normalization.

A candidate smoothed current \(J_R\) is obtained by pushing this profile through the normal disk bundle of \(S_\tau\), with:
- a tubular neighborhood on which the normal exponential map is injective;
- a smooth projection back to the seam;
- parallel transport of the tangent bivector along normal fibers;
- fiberwise normalization.

Then \(J_R\) is finite-width and \(J_R^{\mu\nu}J_{R\,\mu\nu}\) is an ordinary function rather than a product of delta distributions. The uniform-ball marginal is continuous and piecewise smooth, not \(C^\infty\) at its support boundary; derivative-dependent terms would require a separately specified smooth profile.

This is a geometric regularization proposal, not a source-defined material density or constitutive law. The profile scale \(R\) is not silently set equal to the 4DHH core thickness \(r\), the first-order coil radius, or a measured length. The map between those scales remains open.

## 6. Cross-family interpretation and limits

The candidate composition is:

\[
\gamma^1
\longrightarrow
W^4
\longrightarrow
B^3
\pitchfork \Sigma_\tau^3
=
S_\tau^2
\longrightarrow
J_S
\longrightarrow
J_R.
\]

- The 4DHH centerline-to-tube map is the existing Euclidean finite-core candidate.
- The timesheet supplies a labelled three-dimensional bulk section.
- Their boundary intersection supplies a two-dimensional seam.
- The seam supports a candidate rank-two current.
- The continuous Unit Cell four-ball supplies a normalized two-dimensional normal profile for finite-width regularization.
- The Blockwave linear and quadratic current couplings can then be tested on that support, but remain separate source variants.

This does **not** establish:
- that Blockwave's archived current is supported on the seam;
- that the Lorentzian Blockwave action has a valid map to the Euclidean `++++` construction;
- that the normal-bundle curvature equals the Blockwave \(F_{\mu\nu}\);
- that the Unit Cell radius equals the 4DHH core thickness;
- that a physical response law is boundary-localized;
- that the worldtube-only or timesheet-only descriptions are false;
- any particle, mass, charge, spin, or empirical identification.

The joint seam construction is one testable representation alongside the still-open worldtube-only, timesheet-only, and mutually distributed alternatives.

## 7. Proof and execution status

**Symbolic checks actually run in SymPy:**
- the 4-ball 2D marginal integrates exactly to \(1\);
- its squared profile integrates exactly to \(4/(3\pi R^2)\);
- the local test-one-form identity for the surface-current divergence reduces exactly to zero after subtracting the boundary differential.

These are mathematical checks, not physical calculations or observational validation.

**Existing Lean evidence reused:**
- [PR #1133](https://github.com/Satobloc/HsH/pull/1133), exact-head run `#46213414253`, completed SUCCESS.
- Its `RavelCarrierSheetDimensionGate` formalizes conditional expected-intersection dimension arithmetic and Poincaré-dual degree bookkeeping, including the two-dimensional-carrier/two-form degree result.
- Its `RavelCarrierSliceReconstruction` formalizes set-level carrier/timesheet readout and composition conditions.
- The PR remains OPEN / DRAFT / UNMERGED; its formal scope does not encode smooth transversality, the seam-current distribution, the normal connection, the Unit Cell profile, a metric/signature conversion, or a physical response law.
- The specific seam corollary \(3+3-4=2\), the surface-current Stokes result, and the two marginal integrals have **not** been added as new Lean theorems or compiled in this run.

No local `lean`, `lake`, or `elan` executable is installed. Math Hopper issue #578 remains open and PR #991 remains draft; neither supplied a verified execution route for this new module. SciSpace is available, but was not needed for this geometry pass. No new tool was built or installed. No branch or existing PR was modified.

Lean's role here is limited to the formalized conditional mathematics; it would not establish the source-to-model translation, the signature map, or any physical premise.

## 8. Next discriminating work

1. Decide whether the Blockwave \(J^{\mu\nu}\) is a smooth two-form field or a surface-supported current. Do not use both meanings interchangeably.
2. If surface-supported, recover the source-defined support and boundary conditions; test the seam \(S_\tau\) as one candidate.
3. Keep the two archived Blockwave action forms separate: scalar \(F(\theta)J^2\) versus linear \(F_{\mu\nu}J^{\mu\nu}\) plus \(J\mathcal M J\).
4. Supply an explicit signature/metric map before coupling Lorentzian Blockwave equations to the Euclidean 4DHH/Unit Cell geometry.
5. Specify whether the normal-bundle curvature is intended to be the Blockwave \(F_{\mu\nu}\), and provide the required pullback/extension.
6. Specify how the Unit Cell profile radius relates, if at all, to the 4DHH tube radius and timesheet thickness.
7. Add and compile the seam-dimension, current-conservation, and marginal-integral Lean lemmas in an authorized existing verification branch; do not claim them verified until an exact-head run and readback exist.

No physical dataset or measured system was used. No fit, prediction, uncertainty budget, or empirical validation was performed. No BEDROCK theory promotion or paper-gate advancement is requested by this artifact.
