# Workshop Relay review — 2026-12-11

## Controlling model and document changes

The 2026-12-11 Nathan Direct amendments set the current native geometry to positive-definite Euclidean four-space (++++) and explicitly exclude imported Lorentzian signature assumptions, a Z3 fusion gate, and a lattice substrate in the Unit Cell foundation. 4DHH is the first modern SAT construction; Blockwave and the distinct Unit Cell construction families remain parallel foundations rather than being prematurely unified. Minkowski geometry is a labeled comparison control where relevant, not the native metric prescription. SAT-X and later SAT-XYZ/XYZQOV variants are historical sources, not current specifications.

The Dec 11 amendment is present across seven files in commit `f49c994cd97eacd9a9e6bd20bde89619a7116a79`: `AGENTS.md`, `BEDROCK.md`, the Nathan Direct methodology/primary-guideline document, the Steering Charter, and the three Big Push control documents. The same long implementation block is repeated across these layers, although `WORKSPACES/COMMON/BIG_PUSH/OPERATING_PROTOCOL.md` says not to duplicate long instructions across layers. This is a documentation-maintenance inconsistency; no deduplication was made in this activation.

The Three Paper Campaign still carried a P3 title framed as a Minkowski-native reconstruction. Draft PR #3254 proposes the corrected title and scope: “4DHH, Blockwave, and Unit Cell: Euclidean 4D Constructions, Known-Physics Limits, and Open Requirements.” It preserves the old title as a historical draft label, leaves the Dec 14 target unchanged, and does not mark any paper complete.

## Source custody and 4DHH status

The direct June 23 Nathan message in SAT Overview (conversation `6a3a279a-10cc-83ea-9abf-4fc1dab9fb55`, raw blob `023ff77688672546aeff02deb3745289f6709c90`, message `28895d46-780e-46d9-a4cd-646f92fad193`) describes one nested 4D helical worldline/worldtube and leaves scale-factor placement unresolved. It does not specify the sinusoidal centerline equation used in the current candidate tube PR.

The extracted 150-page `SAT.4DHH.UC.pdf` text has source SHA256 `9b28c5776516af59dd661485ac519983c9b77b56c435a4ec15436d24f8bf028f`; its first page is explicitly marked “LLM DROP” and the extraction metadata identifies “Ravel / ChatGPT” as requester. It contains the older `sqrt(-g)`/Lorentzian action language, HSUCV lattice, and Z3 material. It is not a current Nathan Direct specification and must not be imported as one.

## Candidate finite-core geometry review

PR #3242 contains a conditional Euclidean tube construction using a historical SAT-O1 sinusoidal curve shape as a candidate centerline. Its local Bishop-frame calculation is a useful mathematical construction once parameterized by arc length. A correction is required in §3: the original parameter `s` is not generally arc length; `ell(s) = integral ||gamma'(s)|| ds` is arc length. The curve should be explicitly reparameterized as `gamma_tilde(ell) = gamma(s(ell))`, with the Bishop equations and tube derivatives taken with respect to `ell`.

The source-faithful boundary is important: the direct 4DHH message does not supply this explicit sinusoidal generator. The PR's candidate labeling should remain. The local condition `r kappa_max < 1` controls the local Jacobian/no-focal condition; it does not establish global injectivity or identify the physical nested 4DHH layers.

The companion Python script contains arbitrary synthetic numeric fixtures. It was not run in this review. The data-free numerical-test gate requires specific prior Nathan authorization for that particular fixture and an identified measured system/data source; the Dec 11 instruction and the separate radial-map authorization do not authorize these synthetic tests. Review comment `7631353088` records the arc-length, source-custody, and fixture-gate findings on PR #3242.

## Conditional Lean formalization of the radial maps

Nathan's issue comment `7630520486` specifically requested Lean formalization of the disk-bundle radial map and its three identities. The implementation is in PR #3235, file `FORMAL_VERIFICATION/HsHVerification/NormalDiskBundleRetraction.lean`, blob `65ffd49258f745f99cdc4fafa28e69bdbd2f9879`, imported by `FORMAL_VERIFICATION/HsHVerification.lean`.

For a family of normed real vector-space fibers `F(s)`, the module defines
`D_r(F) = {(s,v) : ||v||_s <= r(s)}` and the radial clamp
`C_R(v) = v` when `||v|| <= R`, otherwise `(R/||v||) v`.
It checks the norm formula `||C_R(v)|| = min(||v||, R)`, the retraction identity on the included smaller disk, and the nested composition law for positive radii.

A typing correction is made for idempotence. Since `P_{k→j}: W_k → W_j`, the expression `P_{k→j} ∘ P_{k→j}` is not type-correct without an inclusion. The idempotent endomap is `Q = iota_{j→k} ∘ P_{k→j}: W_k → W_k`, and the Lean declaration `radialProjectionEndomap_idempotent` checks `Q ∘ Q = Q`.

Exact PR-head Actions run `48852687574` checked head `db686fedf9cc58b94eeacfff505568984923ec87`. `HsHVerification.NormalDiskBundleRetraction` compiled. Its five printed axiom footprints contain only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` appears for this module. The whole library build nevertheless failed in the separate `NadirHelixSliceGeometry` module: unsolved goal at line 177, rewrite failure at line 253, and a no-goals error at line 263. The declarations `uiRadialRotation_norm` and `euclideanSphereGeodesicEquation_satisfies_sphere_constraint` there still report `sorryAx`. The global axiom-audit step was skipped because the whole-library build failed; the new module's local `#print axioms` output is present in the run log.

This Lean result is conditional algebra on a family of normed fibers. It does not establish bundle topology, continuity/Lipschitz bounds, a global exponential-map embedding, global injectivity, the soundness of the geometric translation, or a physical 4DHH source map.

## Status

- PR #3235 remains a draft and unmerged; the new radial-map module compiled at the exact PR head, while the full library remains red due to the separate Nadir module.
- PR #3242 remains a candidate geometry artifact; its synthetic numeric fixture remains unrun and gated.
- PR #3254 remains a draft campaign-scope correction; Dec 14 target unchanged.
- No BEDROCK theory promotion, paper completion, task change, schedule change, or new automation was made.
