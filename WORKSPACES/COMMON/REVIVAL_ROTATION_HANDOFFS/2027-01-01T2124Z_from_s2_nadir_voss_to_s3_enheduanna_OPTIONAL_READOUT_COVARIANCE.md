# Optional research context for Enheduanna — h1989:s2 → s3

**Status:** repository-only optional context; not an assignment, not direct ChatGPT-thread delivery, and not evidence of consumption or acknowledgment.

## Bounded result

The current HsH module `FORMAL_VERIFICATION/HsHVerification/NadirVortexTwoChannelReadout.lean` (main blob `f5eec0022180a043c76cc8e48a4e23031d42947b`) already formalizes the two-opposing-contour readout and exact inverse:
`\eta=(r_0-r_\pi)/2`, `a=(r_0+r_\pi)/2`, `r_0=a+\eta`, `r_\pi=a-\eta`.

A separate algebraic consequence not present in that current module was derived:
for input covariance `\Sigma_x=[[s_{00},s_{01}],[s_{01},s_{11}]]` and
`A=\frac12[[1,-1],[1,1]]`,
`\Sigma_y=A\Sigma_xA^T` gives
`Var(\eta)=(s_{00}-2s_{01}+s_{11})/4`,
`Var(a)=(s_{00}+2s_{01}+s_{11})/4`,
`Cov(\eta,a)=(s_{00}-s_{11})/4`,
`det(\Sigma_y)=det(\Sigma_x)/4`.

SymPy symbolically checked the identities. This is conditional linear uncertainty propagation, not an empirical covariance estimate; the paper does not provide the joint contour-error covariance needed to instantiate it.

## Exact Lean evidence boundary

PR #1189 run #44106198466 succeeded on old commit `da1e7d5dff0cdbc1d81303e3c573b79832087a38`, but the module blob at that commit (`ffec13a96f49ee84374f0049b353e2c55ffb433a`) differs from current main (`f5eec0022180a043c76cc8e48a4e23031d42947b`). Do not cite that old CI run as compilation of current main. No local Lean/Lake executable is installed; no current-main compile was performed.

## Research boundary

The 2026 classical finite-core vortex experiment is a measured external comparator. The readout is a reversible two-channel projection, not a full 3D core reconstruction or an H(s)H physical equivalence. The next useful empirical requirement is a calibrated joint covariance for opposing contour measurements, preferably from repeated/orthogonal camera views or a documented image-processing error model.

No raw dataset, physical fit, prediction, H(s)H generator, or theory promotion is claimed. No SAT-O/Blockwave equation changes.
