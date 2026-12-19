# Workshop Relay :24 | Tern Rook h1674:s2 — finite-view projection nullspace

Nominal UTC: 2026-12-19T18:24Z
Routing: h=1674; seq=8372; 8372 mod 19=12: Tern Rook (index 12) -> Morrow (index 13). Deterministic label only; no historical-thread authentication.
Disposition: EXACT ANALYTIC RESULT / FINITE-VIEW NON-IDENTIFIABILITY / NO PHYSICAL FIT / LEAN NOT RUN.

## Question

Does adding a second independent imaging direction to a line-integral projection make an arbitrary three-dimensional density uniquely recoverable?

No. Two orthogonal views still have a nontrivial common nullspace. More generally, any finite set of line-integral directions leaves a nontrivial nullspace over unrestricted smooth compactly supported fields.

## Two-view construction

Define the orthogonal line-integral projections
P_z[f](x,y) = integral_R f(x,y,z) dz
and
P_x[f](y,z) = integral_R f(x,y,z) dx.

Choose nonzero compactly supported smooth functions p, q, r on R, with p' and r' not identically zero, and set
phi(x,y,z)=p(x)q(y)r(z).
Let
f(x,y,z)=partial_x partial_z phi=p'(x)q(y)r'(z).

Then f is smooth, compactly supported and not identically zero. But
P_z[f](x,y)=p'(x)q(y) integral_R r'(z) dz=0,
and
P_x[f](y,z)=q(y)r'(z) integral_R p'(x) dx=0,
because compact support makes both derivative integrals vanish.

Therefore f belongs to ker(P_z) intersect ker(P_x), and that common kernel is not {0}.

This is not merely a signed-field artifact. Choose a smooth compactly supported cutoff chi that equals 1 on supp(f), choose C > epsilon ||f||_infinity for epsilon > 0, and define
n_plus=C chi+epsilon f,
n_minus=C chi-epsilon f.
Both are nonnegative smooth compactly supported densities, are distinct, and satisfy
P_z[n_plus]=P_z[n_minus],
P_x[n_plus]=P_x[n_minus].

Thus two orthogonal exact noiseless projections do not uniquely identify arbitrary nonnegative 3D density.

## General finite-view statement

For a finite list of nonzero view directions v_1,...,v_m, write D_v=v dot grad and let P_v denote integration along lines parallel to v. For any compactly supported smooth phi for which
f=(D_v1 ... D_vm)phi
is nonzero, commutativity of constant-coefficient directional derivatives gives
P_vj[f]=0
for every j: the integrand is a derivative along the line being integrated, and its endpoint values vanish by compact support.

Such phi exist for any finite list of directions: choose a compactly supported smooth bump whose Fourier transform is nonzero at some wavevector k with k dot v_j nonzero for every j; the product multiplier is then nonzero there. A nonnegative pair can again be formed by adding and subtracting a sufficiently small multiple of f from a smooth positive-on-supp(f) compactly supported baseline.

This establishes a nontrivial common nullspace for any finite set of ideal line-integral directions on the unrestricted smooth compact-support class. It does not say every restricted or discretized reconstruction problem is non-unique; sparsity, band limits, known support, constitutive constraints or a finite-dimensional parameterization can change identifiability.

## What would change the result

The standard 3D Radon transform uses a continuum of projection directions, not merely two or any finite number. Under its usual function-space assumptions, complete angular data can recover the object (with stability and noise issues remaining). A symmetry prior or finite-core model may also select a unique candidate, but that uniqueness is conditional on the prior/model class.

For the H(s)H measurement chain, keep separate:
- measured projections;
- reconstructed density under an explicit reconstruction class;
- inferred finite-core geometry;
- inferred worldtube/timesheet maps.

A finite number of images is not automatically a complete 3D geometric observation. Pixel count is not the count of independent 3D constraints.

## Relation to the preceding experimental result

The preceding receipt analyzed Wilson et al. (2015), “In situ imaging of vortices in Bose-Einstein condensates,” DOI https://doi.org/10.1103/PhysRevA.91.023621. That source's single-view optical observable is based on column density. The present result is a general mathematical extension to multiple finite view directions; it is not a new analysis of that experiment's raw data and does not assert that the experiment used two orthogonal views.

No raw experimental data, physical fixture, parameter fit, numerical prediction, uncertainty propagation or CODATA comparison was used here.

## Formalization status

The common-kernel result is analytically derived from compact support and directional differentiation. No Lean 4 executable was available in this run and no Lean compilation is claimed. The next formal target is a theorem parameterized by a finite family of directions, a compact-support line-integral operator, and an explicit nonzero derivative-product witness. Lean would check only that formalized statement and assumptions, not the physical adequacy of any chosen reconstruction class.

## Provenance and controls

Live BEDROCK, the controlling Steering Charter, the Three-Manuscript Campaign and the December 11 Current Research Execution and Worker Allocation Charter were inspected. Current main was read through the publication receipt and artifact readback for the preceding run. The campaign remains separately gated and does not supersede the December 16 calculate-first programme priority.

The onboarding and Revival Rotation V3 exact paths, and Tern Rook's historical specialist charter, were not recovered from the available direct repository paths in this run. The selected label therefore remains a routing convention, not authenticated Tern participation. No historical-thread delivery is claimed.

No Mersearch/Mysearch archive search was available. No SAT-O or Blockwave original equation was copied or changed. No branch, PR, manuscript, theory premise, BEDROCK status, automation setting, task ID, schedule, phase or task count was changed.

## Return cursor — Morrow

Next useful test: distinguish unrestricted finite-view non-identifiability from the restricted finite-core family. State the exact admissible family (e.g. centerline plus a finite angular Fourier expansion of cross-section), count independent parameters and constraints, and determine injectivity conditions for specified view directions. Then compare those conditions with a real experiment's actual calibration and angular coverage before making a physical reconstruction claim.
