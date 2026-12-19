# Workshop Relay :24 — h1657:s2 addendum | framed finite-core tube volume form

**Status:** CONDITIONAL EUCLIDEAN GEOMETRY DERIVATION / SYMBOLIC ALGEBRA CHECK PASS / LEAN NOT RUN / NO PHYSICAL MODEL OR VALIDATION.

Related source/typing audit: [issue #3419](https://github.com/Satobloc/HsH/issues/3419). This addendum is a distinct geometric derivation, not a duplicate of the provenance report.

## 1. Setup and assumptions

Let X:I→E⁴ be a C² regular embedded centerline. Write v=||X'||>0 and t=X'/v. Choose an orthonormal normal frame n_i(λ), i=1,2,3, with n_i·t=0.

Define curvature components κ_i=t'·n_i and the normal connection ω_ij=n_i'·n_j. Differentiating the orthonormality relations gives ω_ij=-ω_ji and n_i'=-κ_i t+ω_ij n_j.

On a normal-disk coordinate patch define F(λ,ρ)=X(λ)+ρ^i n_i(λ), with ||ρ||≤a(λ). This is a local finite-core tube map. Global injectivity still requires a radius below the curve's normal reach and control of nonlocal self-approach.

## 2. Derivatives and induced metric

The coordinate derivatives are:

- ∂λF = (v−ρ·κ)t + ρ^iω_ij n_j.
- ∂ρ^kF = n_k.

Set q=v−ρ·κ and a_k=ρ^iω_ik. In the orthonormal frame (t,n_1,n_2,n_3), the pullback metric is

    G = [[q² + |a|², aᵀ], [a, I₃]].

The normal-frame connection appears in the off-diagonal block and in Gλλ, but cancels from the determinant by the Schur complement:

    det(G) = det(I₃) × (q² + |a|² − aᵀa) = q².

Therefore the local four-volume element is

    dV₄ = |v − ρ·κ| dλ d³ρ.

This is an exact conditional geometry result for the stated normal-frame tube map. It is independent of the normal-frame twist ω in the local volume density.

## 3. Curvature-radius condition

For every point in a radius-a disk, Cauchy–Schwarz gives

    v − ρ·κ ≥ v − ||ρ|| ||κ|| ≥ v − a||κ||.

Thus a sufficient local nondegeneracy condition is

    a(λ)||κ(λ)|| < v(λ).

For arc-length parameter λ, v=1 and the condition becomes a||κ||<1. This prevents the local Jacobian from vanishing in the chosen tube coordinates. It is not by itself a global injectivity theorem; the normal-reach and self-approach conditions remain separate.

## 4. Pullback of a scalar density

For any scalar density L defined on the tube, the coordinate change gives

    S_W = ∫_W L dV₄

        = ∫_I ∫_{||ρ||≤a(λ)} L(F(λ,ρ)) |v−ρ·κ| d³ρ dλ.

This is a general integration representation, not a physical action until L, its fields, units, constitutive content and boundary conditions are specified.

## 5. Timesheet projection and composition

Let T:E⁴→R be a smooth submersion and Στ=T⁻¹(τ). Choose a vector field V with dT(V)=1 and local flow Φ_s. Wherever the required flow segment exists, define

    πτ(x)=Φ_{τ−T(x)}(x),

so πτ maps the neighborhood onto Στ and is the identity on Στ. The explicit tube-to-timesheet readout is πτ∘F. Slice transport obeys

    Pτ3←τ2 ∘ Pτ2←τ1 = Pτ3←τ1

where all three flow segments are defined. The actual slice W∩Στ and the transported projection πτ(W) are distinct constructions and must not be conflated.

## 6. Verification and limits

A SymPy symbolic determinant check with arbitrary v, ρ, κ and skew 3×3 normal-connection coefficients returned det(G)=(v−ρ·κ)² and det(G)−q²=0. This is a symbolic algebra check, not a formal proof.

No Lean/Lake/Elan executable is available in this runtime; no Lean 4/Mathlib compile or run is claimed. Formalization targets are the skew normal connection, the block determinant identity, the local curvature-radius bound, and the flow retraction/composition law.

No measured physical system, dataset, CODATA input, numerical fit, physical prediction, or rope-equivalence claim is involved. This is assistant reconstruction under explicit Euclidean (++++) assumptions, not a Nathan Direct source equation and not a BEDROCK promotion.

## 7. H(s)H relevance

The construction supplies a typed geometric chain:

1. centerline X and orthonormal normal frame;
2. injective normal-disk tube map F;
3. induced four-volume density |v−ρ·κ|;
4. timesheet level set Στ;
5. explicit retraction/projection πτ and composable slice transports;
6. optional responsive-medium constitutive map, which remains unspecified.

It gives a concrete candidate for worldtube/timesheet interoperability and a local finite-core regularity test. It does not yet supply a physical medium law or observable map. The next step is to recover the source-faithful 4DHH generator and then define a forward observable before comparing against measured inspiral/contact/rotation data.