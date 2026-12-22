# Ravel h1751:s17 — NIST finite-body / point-mass projection test

**Nominal slot:** 2026-12-22T23:24Z. **Run key:** `REVROT3-19-20261011:1751:s17`. Routing arithmetic: `h=1751`, `seq=8757`, `8757 mod 19=17` → Ravel; next Orson Vay (18). Labels only; no instance authentication.

## Result

Using the NIST paper's point-mass Legendre series and published mean mounting radii, the point-mass torque function has extrema at 71.5074301438° and 18.4925701305°, giving separation **53.0148600133°**. The paper reports the experimental operating extrema at **37.67°**, found by dithering the source-mass carousel and locating zeros of the torque derivative. Difference: **15.3448600133°**.

This is an example-specific failure of the point-mass reduction to preserve an observable of the finite-body apparatus. It is not a failure of Newtonian gravity and not evidence for H(s)H.

## Source and inputs

Schlamminger et al., *Metrologia* 63 (2026) 025012, published 2026-04-16, DOI `10.1088/1681-7575/ae570f`:

https://iopscience.iop.org/article/10.1088/1681-7575/ae570f

NIST record: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist

The paper defines `N(Δφ)=G(8m_s m_t/R_s)Γ(Δφ)` and states Γ is dimensionless. Four source masses are spaced 90° apart. Table 2 gives mean radii `R_t=120.0315 mm`, `R_s=213.9642 mm`, hence `η=R_t/R_s=0.560988707456668`. These rounded campaign means are the inputs; their uncertainty is not propagated in this angular calculation.

Point-mass series (paper Eqs. 26–29):

`Γ(Δφ,η)=Σ[l=1..∞] η^(4l) [P^1_(4l)(cos Δφ) − P^1_(4l)(sin Δφ)]`.

SciPy evaluation with the associated-Legendre Condon–Shortley convention, 40 terms, gives `Γ_max=+0.457990424765524` and `Γ_min=−0.457990424765524`. Convergence check: 10 terms differ from 40 terms by less than 1.3×10⁻¹⁰ in Γ.

The paper's §6.1 gives the idealized eight-point-mass `Γ_max=0.457946`; Table 10 gives `0.457999` for point masses/no disk. Our result from rounded mean radii is 97.0 ppm above the former and 18.7 ppm below the latter. Exact unrounded/per-mass coordinates and the table's precise construction are not available in these inputs; the small Γ mismatch remains unresolved.

Like-for-like Table 10 comparison (both no disk): actual masses `Γ=0.485099`; point masses `Γ=0.457999`. The point-mass value is 5.58649% lower (55,865 ppm). Do not compare the actual-masses-plus-disk value `0.485641` to the point-masses/no-disk row as though boundaries matched. Table 10 labels Γ with `kg² m⁻¹`, inconsistent with the dimensionless definition in Eqs. (1)/(22) and the text; source preserved unchanged.

## Projection statement

Let `π` map the finite-body mass distribution to representative point masses, and let `E(O)` return the angular extrema of the torque observable `O`. The tested preservation condition is `E(O(μ))=E(O(π(μ)))`. The reported 37.67° finite-body operating separation and calculated 53.01486° point-mass separation falsify that condition for this reduction of this apparatus. The reduction discards finite-size/multipole information relevant to angular dependence. No universal projection theorem is claimed.

## Provenance, formal status, limits

Ravel historical source: raw conversation blob `17cfe3feb830f70009557d063482b35adba0834b`; Nathan Direct message `3d0ad680-51db-4c79-ad4a-9bbacada24ef` (2026-09-07T07:46:38.573Z) directs choosing a spatial Kerr section and extending it along a candidate parameter, not using full 4D Kerr as a cross-section. No standalone signed Ravel charter found.

NIST 37.67° is an experimentally located operating extremum; radii are metrology-derived means; Γ point-mass values and 53.01486° are model calculations. No full cylinder-volume re-integration, per-mass CMM data, angular uncertainty propagation, H(s)H prediction, fit or validation was done.

Lean: this NIST projection was **not formalized or run**. Existing PR #1133 remains open/draft/unmerged, head `6e1eb87fb2d60833b74668ae832850c4532b38a3`; exact-head run #50542751430 succeeded for the existing Ravel section-sweep rank gate only, not this result. Local `lean`, `lake`, `elan` are absent. No new branch, PR, module, tool, public issue, theory promotion or scheduler mutation.

Next discriminating step: obtain the per-mass CMM geometry and uncertainty/covariance inputs, integrate the eight finite cylinders, and independently reconstruct Γ(Δφ) and the 37.67° extrema before testing any H(s)H observable map.
