# SAT-O → 4DHH / Blockwave translation skeleton v0.1

**Date:** 2026-12-11  
**Status:** WORKING TRANSLATION / SOURCE-PRESERVING / GEOMETRY-FIRST / NOT CANONICAL REPLACEMENT

## 1. Purpose and source hierarchy

SAT-O's historical backbone is retained, but its formalisms are out of date. This document begins the translation into the later 4DHH and H(s)H constructions, using Blockwave as a candidate sector grammar. It does not overwrite historical source files or promote assistant-generated equations to Nathan Direct.

The old SAT-O1 module defines a 1D curve \(\gamma:\mathbb R\to\mathbb R^{3,1}\), a hyperhelical parameterization, its tangent, and a line action. It then calls the four-dimensional volume swept by the vibrating filament a worldtube. The missing mathematical step is a finite-core thickening/sweep map: the curve is not itself a 4D volume.

The June 23, 2026 direct-source description prefers **one 4D helical worldline/worldtube with nested internal layers**. It leaves the scale factor's placement unresolved and distinguishes that nesting scale from the coupling that varies per interaction between multiple H(s)H structures. Superhelical self-nesting and braid nesting among multiple carriers are distinct.

The 4DHH Nth-order PDF contains an additive harmonic generator and bulk action but is marked **LLM DROP**. It is a candidate formalization, not authenticated Nathan-authored mathematics; an additive harmonic sum is not automatically recursive nesting. The 2025 Blockwave attachment is user-supplied but assistant-voiced, has malformed indices, and is not a drop-in master action. A later user message adopted its four-sector taxonomy as a working reference, not the full action.

Current H(s)H guidance uses worldline/worldtube and timesheet as the two minimal primitives; a responsive medium is a provisional third primitive. The working hypothesis is mutual worldtube–timesheet curvature. Worldline-only and timesheet-only forms remain possible equivalent representations, not established equivalences.

**Sources:** [SAT-O1 archive](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SATOBLOC/SAT%20O1%204D.txt) · [June 2025 SAT4D draft](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SATOBLOC/SAT4D_LIVE_DRAFT.txt) · [H968 4DHH source audit](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/KESTREL/2026-11-20T0800Z_H968_S0_4DHH_ACTION_DOMAIN_SIGNATURE_ONTOLOGY_FIDELITY.md) · [H987 4DHH crosswalk](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/KESTREL/2026-11-21T0300Z_H987_S0_4DHH_WORLDLINE_WORLDTUBE_ANGLE_CROSSWALK.md) · [Blockwave θ fidelity](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/2026-11-11T1300Z_LANE00_BLOCKWAVE_THETA_PARTICIPANT_PAIR_AND_MODE_FIDELITY.md).

## 2. Common geometry

### 2.1 Keep signatures separate

Declare the representation:

\[
(M,G_E),\quad \operatorname{sig}(G_E)=(+,+,+,+),
\]

or

\[
(M,g_L),\quad \operatorname{sig}(g_L)=(-,+,+,+).
\]

The map to an effective Lorentzian metric is separate and currently undefined:

\[
g_L=\mathcal I(G_E,W,\Sigma,\text{readout}).
\]

Minkowski equations remain the standard control representation; they do not supply this H(s)H map.

The historical SAT-O1 generator remains a possible centerline ansatz:

\[
\gamma^\mu(\lambda)=
(\lambda,A_x\sin(k_x\lambda+\phi_x),
A_y\sin(k_y\lambda+\phi_y),
A_z\sin(k_z\lambda+\phi_z)),
\qquad v^\mu=\dot\gamma^\mu.
\]

It is a 1D curve, not the finite-core carrier.

### 2.2 Finite-core worldtube: candidate construction

For a regular immersed curve \(\gamma:I\to M^4\), the normal bundle has rank three. Given a metric and an orthonormal normal frame \(E_a(\lambda)\), define

\[
X:I\times D^3_r\to M,\qquad
X(\lambda,y)=\exp_{\gamma(\lambda)}(y^aE_a(\lambda)).
\]

Then

\[
W^4=X(I\times D^3_r),\qquad
\partial_\perp W^4=X(I\times S^2_r).
\]

A 1D centerline plus a 3D normal disk gives a 4D tube; its lateral boundary is 3D. Finite parameter endpoints add end caps. The construction is local, limited by the tubular/injectivity radius and self-overlap. For a timelike Lorentzian centerline, the three normal directions are spacelike.

**Status:** mathematically typed candidate for the later 1D-core / 4D-tube / 3D-boundary description, not a source-authenticated unique core law. Radius, material frame, self-contact, shell constitutive law, and Kerr/ER mouth remain open.

### 2.3 One carrier, nested layers

A candidate realization of one superhelically nested carrier is a filtration in the same normal bundle:

\[
W_j=\{X(\lambda,y):\|y\|\le r_j(\lambda)\},
\quad W_0\subset W_1\subset\cdots\subset W_N,
\]

\[
s_j(\lambda)=r_{j+1}(\lambda)/r_j(\lambda).
\]

The direct source does not fix \(s_j\), its placement, or constancy. This is a bookkeeping parameterization, not a fitted law. Keep separate:

- \(s_j\): scale between nested levels of one carrier;
- \(\kappa_{ab}\): interaction-specific coupling between distinct carriers;
- superhelical nesting: internal hierarchy of one carrier;
- braid nesting: relation among multiple carriers.

### 2.4 Timesheet intersections

For a 3D timesheet \(\Sigma_s^3\subset M^4\), under transverse intersection:

\[
\dim(W^4\cap\Sigma_s^3)=3,\quad
\dim(\partial_\perp W^4\cap\Sigma_s^3)=2,\quad
\dim(\gamma^1\cap\Sigma_s^3)=0.
\]

A 2D worldsheet \(Q^2\) instead intersects the timesheet in a 1D curve. A 3D mouth identified with a 3D timesheet patch requires a separate non-transverse gluing map. These objects must not share one undifferentiated symbol.

### 2.5 θ₄ is not Blockwave θ

Direct θ₄ concerns centerline/timesheet incidence at an intersection; compact Blockwave θ is a phase field over a domain. A typed incidence descriptor is

\[
\theta_4(p)=\operatorname{angle}_{\mathfrak m}(T_\gamma(p),n_\Sigma(p)),
\qquad p\in\gamma\cap\Sigma.
\]

Use an ordinary arccosine only in a positive-definite metric. For timelike vectors in a Lorentzian representation, use a hyperbolic angle/rapidity. The current normal-relative working convention tends toward θ₄→0 in the straight/vacuum limit, but earlier direct statements preserve a plane-versus-normal convention conflict. No bulk θ₄(x) follows without an extension map; θ₄ is not automatically the angle between \(n_\Sigma\) and a separate \(u^\mu\).

## 3. Blockwave sector audit

Blockwave supplies a useful modular vocabulary: compact phase θ; connection/holonomy; time-flow \(u^\mu\); rank-two current \(J^{\mu\nu}\); optional response kernel. It does not yet supply one consistent action across current H(s)H geometry.

**Exact-form check.** The attachment defines

\[
A_\mu=\alpha_*\nabla_\mu\theta,\qquad F_{\mu\nu}=\nabla_{[\mu}A_{\nu]}.
\]

For constant \(\alpha_*\), smooth single-valued θ, and torsion-free connection,

\[
F=dA=\alpha_*d^2\theta=0
\]

on smooth patches. A nonzero local curvature needs an independent connection, nontrivial patch/bundle data, singular defects, or another non-exact construction. Circle-valued θ may still have \(\oint_\gamma d\theta=2\pi n\); winding is not local curvature.

**Current type.** The attachment defines

\[
J^{\mu\nu}=\tfrac12\epsilon^{\mu\nu\rho\sigma}\nabla_\rho B_\sigma,
\qquad \nabla_\mu J^{\mu\nu}=0.
\]

With metric, orientation, and conventions declared, this is a dualized 2-form current naturally associated with 2D worldsheet support, not the 4D worldtube interior. The 4DHH LLM-DROP's 3-form \(J_{\mu\nu\rho}\) is a different source object; conversion requires an explicit Hodge dual and support map.

**Time-flow.** \(u^\mu u_\mu=-1\) and \(P^\mu{}_\nu=\delta^\mu{}_\nu+u^\mu u_\nu\) are Lorentzian unit-timelike definitions. They cannot be imported unchanged into native \((++++)\) geometry. For a Euclidean unit vector, the orthogonal projector is \(P_E{}^\mu{}_\nu=\delta^\mu{}_\nu-u_E^\mu(u_E)_\nu\), with \(G_E(u_E,u_E)=+1\). The map among \(u_E\), timesheet normal, propagation along \(w\), and effective \(u_L\) remains open.

**Action domain.** SAT-O1 integrates over a curve parameter \(d\lambda\); Blockwave and the 4DHH LLM-DROP integrate over a 4D bulk. They are not the same variational problem. A tube action would need a defined bulk and/or boundary density, e.g.

\[
S_W=\int_{W^4}\mathcal L_W\,dV+\int_{\partial W^4}\mathcal L_{\partial W}\,dA,
\]

which is only an action-domain template until its fields, measures, constitutive laws, and boundary conditions are derived.

## 4. Cross-sector translation

| Module | Updated formal target | First issue to resolve |
|---|---|---|
| O1 | 4DHH centerline + finite-core tube + nested layers + timesheet section | Old curve does not define the claimed tube; line action is not a tube action |
| O2 gravity | \(g_L=\mathcal I(G_E,W,\Sigma,\text{readout})\), then Einstein-Hilbert control | Positive averages of real tangent outer products are positive semidefinite, not Lorentzian |
| O3 gauge/topology | Bundle, connection, holonomy, correctly typed currents | Hopf/Borromean loop links do not transfer unchanged to 1D curves in full 4D; group map absent |
| O4 stability | Configuration-space exchange and support-appropriate invariants | Old \(\mathcal S(n)\) is not a derived stability law |
| O5 couplings | Interaction-specific response with explicit density units | \(\rho_{\rm link}\ell_f^2\) is not dimensionless if \(\rho_{\rm link}\sim L^{-3}\) |
| O6 unified action | Modular sector family with explicit interfaces | Do not concatenate terms with incompatible domains/signatures/supports |
| O7 time/θ₄ | Intersection-local angle; separately defined timewave/readout | No source map makes event θ₄ a bulk scalar or curvature law |
| O8 mass | Dimensionally valid core scale + discrete topological invariant | Writhe is continuous; raw winding + linking + writhe is not generally integer |

### Standard comparator equations

Gravity:

\[
S_{\rm EH}=\frac{1}{16\pi G}\int d^4x\sqrt{-g_L}R[g_L],
\qquad G_{\mu\nu}=8\pi G T_{\mu\nu}.
\]

Gauge theory:

\[
\mathcal F=d\mathcal A+\mathcal A\wedge\mathcal A,
\qquad
S_{\rm YM}=-\frac{1}{2g^2}\int\operatorname{Tr}(\mathcal F\wedge *\mathcal F).
\]

Exchange topology in three spatial dimensions:

\[
\mathcal C_N(\mathbb R^3)=((\mathbb R^3)^N-\Delta)/S_N,
\qquad \pi_1(\mathcal C_N(\mathbb R^3))=S_N.
\]

In two spatial dimensions the exchange group is \(B_N\). This is an exchange-history comparator, not a derivation of binding, SU(3), or mass.

For O8, if \(T\) is force and \(\ell_f\) length, \(m_0\sim T\ell_f/c^2\) has mass dimensions; \(T/\ell_f\) does not. The candidate \(m_{\rm eff}\sim m_0/Q\) still requires a defined discrete invariant \(Q\). Writhe is generally continuous and must not be silently added to integer linking/winding data.

## 5. Next work order

1. Render and hostile-check O1 geometry: centerline, normal disk, tube, lateral boundary, nested layers, timesheet, intersections, signature-specific angle.
2. Define worldtube/worldsheet/timesheet current types and explicit maps.
3. Re-derive Blockwave θ/u/J variations only after fixing signature, action domain, index placement, and current support.
4. Rebuild O2/O6 from effective metric and stress-energy maps.
5. Rebuild O3/O5/O4 from actual bundle, connection, and support topology.
6. Rebuild O7/O8 from incidence, timewave, and dimensionally valid scale/topological labels.
7. Propagate corrections across sectors. No Factory Floor admission until geometry is rendered and receives hostile fidelity review.

**Disposition:** historical SAT-O preserved; 4DHH/H(s)H translation begun; Blockwave retained as candidate sector grammar; no master action, empirical validation, physical prediction, theory promotion, or Factory Floor submission.