# Universal Indicatrix: theory-independent core and fitting instructions

**Working specification recovered from the supplied descriptions.** This is not a replacement of the user's two-hypersphere jig with a different solver. Equations below make distinctions explicit where historical documents combined several configurations.

## 1. What the core contains

1. A reference orthogonal frame in four dimensions, with an attached marked unit hypersphere.
2. A second registered frame/hypersphere, initially coincident, with relative rotation and scale controls.
3. Marked attachments and the connecting curve/filament that the chosen Lagrangian and coupling govern.
4. A declared readout: endpoint path, connector shape, swept surface, projected geometry, or another specified observable.

A rotationally symmetric surface alone does not show its orientation. Keep the grids/marks attached to the frames.

No SAT-specific constant, particle identification, lattice size, massless-ray rule, no-slip condition, sphere geodesic test or hydrogen spectrum belongs in the theory-independent definition.

## 2. Minimal state sheet

Write down:

\[
A_i=a_iQ_i,\quad a_i>0,\quad Q_i\in SO(4),\quad
G=A_1^{-1}A_2.
\]

The fixed-reference convention is A₁=I and A₂=rR. The general expression permits both frames to carry scale/orientation while keeping their relative state explicit. Translated origins or anisotropic/local scale are extensions to declare separately.

For fixed material attachment directions u₁,u₂, set pᵢ=Aᵢuᵢ. For sliding attachments, give the actual uᵢ(λ) laws or constraints; do not quietly change a fixed material mark into an arbitrary controlled point.

Retain the connector:

\[
C(\sigma,\lambda),\quad 0\le\sigma\le1,
\quad C(0,\lambda)=p_1(\lambda),\quad C(1,\lambda)=p_2(\lambda).
\]

Decide whether the connector is a freely shaped filament, a ray in its baseline state, a rod, a prescribed superhelix, or another primitive. These choices are not equivalent.

## 3. Select a configuration before operating

| Mode | Input | Unknowns to solve | Output |
|---|---|---|---|
| Forward mapper | Complete controls and primitive/connector definition | Geometry implied by them | Exact path/shape and derivatives |
| Inverse mapper | Target path and interpretation | Scale and a consistent frame lift | Controls plus retained frame freedom |
| Action evaluator | A fixed path/connector and supplied functional | None unless explicitly requested | Action/residuals, not a newly solved trajectory |
| Variational solver | Lagrangian, couplings, boundary data, free controls | Stationary admissible geometry/controls | Solutions and residuals |
| Fitted helical default | Seed/recursive coiling definition and scale coupling | Those parameters left free by the fitting | Helical or nested-filament family |
| Comparison/derivation search | Two faithfully represented objects, allowed transforms and cost | Admissible connecting targets/transforms | Candidate relations, conventionally checked afterward |
| Sweep/primitive generator | A primitive, parameter family and transformations | Defined swept geometry | Locus, surface or family—not automatically a field theory |
| Geometric index | Typed objects, charts, labels and precision policy | Address transforms and incidence queries | Geometric addresses and links |

Do not call the action-evaluator mode a variational solve. Do not call a selected solution curve the whole original equation unless its representation genuinely carries that object.

## 4. Fit a point-path Lagrangian correctly

For the moving marked point,

\[
y=rRx_0,\qquad n=Rx_0,\qquad \Omega=R'R^T.
\]

Retain

\[
y'=r'n+r\Omega n,
\]

\[
y''=r''n+2r'\Omega n+r(\Omega'+\Omega^2)n.
\]

1. Declare the supplied action \(S=\int L(y,y',y'',\ldots;\lambda)d\lambda\), parameter convention and units.
2. Substitute the exact UI expressions, including all cross terms and all derivative orders.
3. Label each control **prescribed**, **variational**, or **derived from a coupling law**.
4. Vary the resulting action with respect to the free controls. Rotational variations must remain in SO(4), for example δR=AR with A skew-symmetric.
5. Use the proper higher-order Euler–Lagrange equations. For second-derivative actions:

\[
\frac{\partial L}{\partial y}-\frac{d}{d\lambda}\frac{\partial L}{\partial y'}
+\frac{d^2}{d\lambda^2}\frac{\partial L}{\partial y''}=0.
\]

6. Supply the appropriate boundary or initial data. A fourth-order path equation needs more than position and velocity; do not omit the required data or natural boundary conditions.
7. Verify the solution in the **original** action equations, not only the reduced parameter equations.

Unrestricted radial and rotational variations reproduce all point variations away from the origin. Fixed scale, finite harmonics or another ansatz restrict the problem. Such a fitting can be useful, but its restricted status must be explicit.

## 5. Fit the connecting filament rather than substituting an endpoint

If the Lagrangian belongs to the connector, specify an appropriate functional such as

\[
S[C,A_1,A_2]=\int d\lambda\int_0^1d\sigma\,
\mathcal L(C,\partial_\lambda C,\partial_\sigma C,
\partial_\sigma^2C,\ldots;A_1,A_2),
\]

or a static line action for an instantaneous-shape configuration. This is a template, not a compulsory physical model.

State:

- which derivatives encode the intended bending/kinetic/other terms;
- how scale controls affect coil radii, pitch and attachments;
- whether rotations carry a frame or a material primitive;
- whether endpoints are fixed, sliding, linked or subject to forces;
- which endpoint slopes, torques or natural boundary conditions apply;
- which constraints are exact versus finite penalties.

Then vary the complete coupled action/constraints. Merely displaying the connector between two moving sphere marks does not establish that its scaling obeys the desired Lagrangian.

The current sources do not determine one unique filament-coupling law for every use. Preserve that configurability, but require a concrete law for each claimed solve.

## 6. Set up the helical default explicitly

A simple four-dimensional carrier uses two orthogonal planar rotations:

\[
y=(a\cos\omega\lambda,a\sin\omega\lambda,
 b\cos\nu\lambda,b\sin\nu\lambda).
\]

Its full radius is √(a²+b²), not a. A nested filament needs a recursive displacement and its local orientation rule, for example

\[
C_{j+1}=C_j+\rho_j(e_{j1}\cos\phi_j+e_{j2}\sin\phi_j).
\]

Record the local frames, their transport/order, the scale dependence of ρⱼ,φⱼ, and the chosen Lagrangian. Do not assert that any external action must preserve this helical seed. A valid action may select a different shape.

A declared helix-favoring fitting is the way to make helices the **default** while retaining the general-purpose jig.

## 7. Inverse mapping and retained information

For a nonzero target history y:

1. Extract r=|y| using the declared auxiliary Euclidean norm.
2. Extract n=y/r.
3. Construct a frame lift with Rx₀=n, retaining the rotation freedom that fixes x₀.
4. Preserve units, original parameter/time labels and any physical metric separately.
5. At an origin crossing, use the declared continuation/initial frame rather than pretending the direction is observable at zero radius.

Full transform inversion is x=Rᵀy/r for r>0. A 3D rendering normally discards information. A single point does not recover the entire orientation of a marked four-dimensional grid. Use sufficient independent marks or a retained frame convention if full-frame state is required.

Two controls describing the same point path may differ by rotations that leave the point fixed. Do not mistake that ambiguity for a failure of point-path reconstruction, or silently treat it as a physical difference.

## 8. Validate the actual fitting

Use tests appropriate to the supplied action and intended output:

- coordinate round trip and derivative identities;
- preservation of known frame/scale invariants;
- original Euler–Lagrange residuals;
- exact attachment satisfaction;
- expected symmetry/conservation checks;
- scale-coupling consistency;
- admissible-domain and boundary-data checks;
- stability/minimization only if actually established;
- conventional verification of any proposed equation-to-equation connection.

A squared penalty does not enforce exact attachment at a finite fixed coefficient. Curvature equals |C″| only under the relevant unit-speed assumptions. Distinguish a round-sphere geodesic from a general filament, and an SO(4) frame cost from point kinetic energy.

A correct coordinate representation of an action is a legitimate success for a theory-independent instrument. It need not derive that action from bare geometry. But do not then claim a new physical law was obtained without supplying it.

## 9. Register extensions without conflating them

For every extension, record primitive, additional degrees of freedom, attachment/coupling, preserved information and output:

- sliding/scanning hyperplanes;
- nested curves and worldtubes;
- local surface deformation/metric fields;
- multiple independent filaments;
- Moiré/grid readouts;
- field/ensemble or path-integral configurations;
- deformation-cost search;
- Hagalaz/similarity-transform interfaces;
- geometric addresses and incidence graphs.

A scan through a preconstructed worldline can reproduce that worldline; it does not alone derive its dynamics. A spatial volume integral and an integral over all control histories are different operations. A global similarity does not provide arbitrary local metric deformation.

## 10. Filing-cabinet mode

Store addresses as typed tuples, for example

> frame ID → primitive ID → curve/patch ID → local parameters → branch → optional time/scale label.

Record a crossing as a relationship between two such addresses. Do not merge the branches merely because their spatial coordinates agree.

Distinguish:

- self-crossings along the instantaneous connector parameter σ;
- repeated points along the evolution parameter λ;
- crossings only in a projection.

Strictly increasing endpoint radius forbids repeated full 4D endpoint positions but does not forbid connector crossings. Continuous ideal coordinates allow indefinite refinement; finite-precision storage still requires enough address and payload bits. A geometric scrambling transform is not a security proof.

## 11. Minimum record for a reproducible use

Keep the mechanism version, frames and units; chosen configuration; primitive/connector definition; marked attachments; complete Lagrangian and coupling; free/prescribed controls; scale law; parameter conventions; initial/boundary data; readout/projection; exact versus approximate status; inverse/gauge conventions; and validation results.

**Unresolved core implementation choice:** the sources and current request identify the filament as Lagrangian constrained, but do not yet specify one canonical endpoint/connector/scale coupling applicable to every configuration. The next build should choose and verify one explicit fitting rather than treating several historical versions as a single finished engine.
