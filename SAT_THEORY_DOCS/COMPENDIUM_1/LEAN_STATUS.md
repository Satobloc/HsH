# Lean status and exact source distinctions

## Environment
`lean` and `lake` executables are absent in this runtime. The Lean file is a draft and has **not** been compiled. Status: `LEAN_DRAFT_UNCOMPILED`.

## Historical source A: July 2025 SAT compilation
- Path: `Satobloc/SAT_THEORY_ARCHIVE_2023-25/_AUTO_EXTRACTED_TEXT/25 SAT VERSIONS.txt`
- Git blob: `f32305875aa22144468f2926bd347438277f72aa`
- Extent: 5,226 lines, 237,798 characters; relevant equation at page 31, retrieved lines 1225-1245.
- Formula: `X''(λ) + (|X'(λ)|²/R²) X(λ) = 0`.
- Interpretation: round Euclidean sphere constrained-geodesic equation, provided `||X||²=R²`, `X'` tangent, and affine parameterization is specified consistently. Its algebraic sign is the standard inward normal acceleration. For unit-speed arclength, `X''=-X/R²`.
- Dimensions: with `X,R` length and λ arclength, both terms have inverse-length dimensions; under a general affine parameter, both terms carry `length / parameter²`.

## Historical source B: March 2026 / later geodesic expression audited by Nadir
- Primary cited historical SAT source: `HsH-SAT Roundup 3/THE_WHIRLIGIG.txt`, blob `e244a2187ab3fbf0d55ddeffa71aa3e4cbc97057`.
- HsH compilation cross-reference: `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/Interconn.txt`, blob `02312fbb23167e8ce1c996451199ee0e498437b1`.
- Original printed target as recovered in Nadir's 2026-10-23-0624 packet: `X''(s) + (X''(s)·X(s)) X(s)/R² = 0`, with `X·X=R²` and arclength `|X'|=1`.
- This printed PLUS sign is incorrect for a nonconstant great-circle geodesic. Differentiate `X·X=R²` twice: `X·X''=-|X'|²=-1`. Tangential acceleration is `X''-(X''·X)X/R²`; it must vanish for a geodesic. **Correction:** `X''-(X''·X)X/R²=0`.
- This is a different source formula from Source A. Do not conflate them.

## Current H(s)H construction crosswalk
- Current BEDROCK uses Minkowski kinematics as default exact control, real-world measured data first, no invented data-free calculations without specific Nathan permission, and separate mathematical clearance / H(s)H candidacy / physical verification gates.
- The archived Universal Indicatrix configuration (`2026/SAT CORE — UI CONFIG.txt`, blob `6817caf68943593f31d72d51798e0ba4589624a4`) defines `y=r R x0`, `R∈SO(4)`, `Ω=Rdot R^{-1}`, and `ydot=rdot yhat+Ω y`. This is a **kinematic generator**, not a geodesic condition.
- Ideal H(s)H adaptation should preserve a geodesic identity as a special constrained limit, while the actual finite-core worldtube must separately specify (i) centerline, (ii) full normal-fiber map and Jacobian, (iii) material transport/director if physical, (iv) Minkowski/time-sheet/simultaneity map, (v) metric induced by that map, and (vi) action/dynamics only when source-grounded and dimensionally typed.
- Do not automatically append a bending term or a restoring potential; prior H(s)H audits identify instability/ambiguity in historical soft sphere penalties and distinguish unconstrained from hard-constrained variations.

## Proof obligations remaining
1. Compile the Lean code against a pinned Lean 4 + mathlib project.
2. Replace the explicit second-derivative constraint premise with a formal curve-level theorem using `HasDerivAt`/`ContDiff` or a suitable smooth-curve API.
3. Formalize Nadir's sign correction and provide a verified concrete great-circle counterexample to the erroneous plus-sign formula.
4. Formalize UI `R(λ)∈SO(4)` consequences: skew symmetry of `Ω=R'R⁻¹`, norm decomposition, and stabilizer/gauge distinction.
5. Formalize finite normal-core local Jacobian and global embedding separately.
6. Only then propose a minimal H(s)H theorem stack. Empirical physical correspondence remains open until an actual system and dataset are sourced.
