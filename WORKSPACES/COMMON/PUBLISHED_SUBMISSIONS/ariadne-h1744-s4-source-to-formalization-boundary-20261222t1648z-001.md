# Source-to-formalization boundary: 3D helix slice versus 4D tube slice

**Disposition:** SOURCE BOUNDARY CLARIFIED / EXISTING 3D LEAN RESULTS CONFIRMED / 4D OBLIQUE-TUBE FORMULA REMAINS UNFORMALIZED AND ITS OCTOBER 18 PRIMARY LOCATOR UNRECOVERED.

## 1. Nathan Direct 2024 source

Raw HsH source:

- `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_11/24.03.22•26.06.01•DIMENSIONAL GRAVITY — raw.json`
- Conversation: `252d05c0-22ed-4ea2-a474-7966ab13145a`
- Git blob SHA-1: `2cea1924266418e19b825b95ae51e6b7cbace7e1`

The user-role messages establish a specific 3D construction:

- `aaa2269b-7eab-4781-9454-647098d6747f` (2024-03-22T15:20:20.623Z): a fixed transverse plane meets the straight line and helix at individual points; the helix does not draw a spiral inside that plane.
- `aaa20670-fd77-4577-8e31-0a33a9e358c6` (15:23:19.544Z): introduces a plane moving along the lines while remaining perpendicular to the straight axis.
- `aaa2d0b1-017d-453e-b95a-b23915f87d32` (15:29:30.774Z): the helix intersection point traces a circular path in the plane.
- `aaa2a1cc-e884-4f6a-800f-8afc29ab221a` (15:35:10.461Z): the orbit radius is the helix's distance from its straight axis and is independent of pitch.
- `aaa28a9a-dcfc-4835-8359-e7da7b36911c` (17:07:55.781Z): proposes a 3D time surface intersecting 4D strings, with “now” as the current intersection / propagating wavefront.

This source is descriptive geometry. It does not provide a 4D finite-core region, an oblique 3D hyperslice of that region, a metric, a normal-bundle thickening, or the ellipsoid formula below.

## 2. Existing formalization already covers the 3D source geometry


`FORMAL_VERIFICATION/HsHVerification/NadirHelixSliceGeometry.lean` (blob `3daa578fde5f5f00f2185cf8cc929629f360fdeb`) is the closer source-anchored formalization: it cites the same 2024 raw conversation and proves a conditional all-plus affine 4D line/hyperplane intersection result plus the 3D circular-helix slice-radius identity. Its own module header explicitly classifies the displayed equations as assistant reconstructions, not verbatim Nathan equations, and says no signature-change or projection map to the 2025 Lorentzian SAT4D draft is supplied. The exact-head PR #2683 build also compiled this module. This is a formalized 4D affine-line/3D-slice result, not a finite-core 4D tube section.

`FORMAL_VERIFICATION/HsHVerification/MovingPlaneTraceGeometry.lean` (blob `80115a0d6ffc580ea4c775056b808bd008c6a5e0`) formalizes assistant-reconstructed line/slice kinematics and an oblique projection of a circular cross-section into a fixed 3D slice. Its `obliqueCircleSection_on_ellipse` and `obliqueCircleSection_vertical_semiaxis` declarations establish a 2D ellipse relation under the declared 3D projection model. This is not a 4D tube/slice theorem.

PR #2683, `Ariadne: helix cross-section projection loses turn coordinate`, adds `AriadneHelixProjectionFactorization.lean`. Its current head is `9e18c11f2b93920476166229b2feb205f69c5445`; exact-head Actions run #46090045197, job 140808596687, checked out that exact SHA and completed the full 8,948-job build with Lean 4.34.0 / Lake 5.0.0.

The module proves, for its assistant-defined ideal constant-pitch 3D helix:

- the 2D cross-section point repeats after one turn and is non-injective;
- a turn-sensitive readout cannot factor through that point alone;
- adding the assistant-defined axial slice coordinate makes the ideal parameterization injective when pitch is nonzero;
- an explicit decoder recovers any phase readout from that augmented observation.

All ten target `#print axioms` reports list only `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or `admit` appears in the retrieved job log. Tests, lint, leanchecker, nanoda, and the global axiom audit were skipped. The module's parameterization and axial coordinate are explicitly assistant reconstructions, not Nathan Direct equations. This verifies the formalized 3D statements, not their physical interpretation.

## 3. Separate 4D oblique finite-core slice

Current BEDROCK `ND-2026-10-18-07` records the conditional statement that an ideal straight, uniform, solid 4D tube cut by an oblique 3D slice has semiaxes

\[
a,\quad a,\quad \frac{a}{|\sin\theta|}.
\]

The existing Ariadne h1714 derivation reconstructs this in Euclidean \(\mathbb R^4\) using an axis projector \(P=I-uu^{\mathsf T}\), a slice embedding \(B\), and

\[
B^{\mathsf T}PB=\operatorname{diag}(1,1,\sin^2\theta).
\]

The resulting ellipsoid volume is \(4\pi a^3/(3|\sin\theta|)\). The construction is internally consistent under its declared straight, uniform, infinite-tube and Euclidean assumptions; the parallel limit loses rank and is unbounded. It does not automatically apply to finite, curved, helical, hollow, oscillatory, or composite cores.

Crucially, the original October 18 Nathan message UUID and raw-export SHA for this specific oblique 4D slice statement remain unrecovered in the existing source audit. The BEDROCK record is the current attribution record; the h1714 matrix derivation is an assistant reconstruction. The March 2024 `DIMENSIONAL GRAVITY` source above is not the primary source of this 4D formula.

Existing PR #3235's `NormalDiskBundleRetraction` supplies conditional fiberwise radial-clamp and composition identities, but not the oblique 4D tube/slice Gram matrix or its semiaxis theorem. Its whole-library exact-head run was not a successful build. No existing checked Lean result closes the 4D slice formalization gap.

## 4. Correct source and proof boundary

Keep three objects distinct:

1. Nathan Direct 2024: a 1D straight axis, a 1D helix, and a moving transverse 2D plane; the helix intersection traces a circle of pitch-independent radius.
2. Assistant reconstruction formally checked in PR #2683: an ideal 3D helix observation map with an added axial coordinate.
3. BEDROCK-recorded 4D finite-core slice statement: an ideal 4D solid tube intersected by an oblique 3D hyperplane, with an assistant-derived Gram-matrix calculation and no exact October 18 raw locator yet.

The 3D ellipse theorems and 3D helix projection theorems must not be cited as Lean proofs of the 4D finite-core slice. The latter needs its own explicit Euclidean 4D embedding/projector statement, hypotheses, matrix theorem, rank/degeneracy cases, and semiaxis consequence.

## 5. Next source-first action

When an existing Mersearch lane becomes free, recover the October 18 raw conversation and exact Nathan user-role message for the oblique 4D slice. Do not overwrite or replace any occupied request lane. Then formalize the already-existing 4D matrix derivation on an appropriate existing Lean branch/PR, compile the exact head, and record the source-to-formalization boundary.

No SAT-O or Blockwave equation was recovered or changed. No physical system, measured dataset, CODATA comparison, fit, prediction, independent measurement, or theory promotion is claimed.
