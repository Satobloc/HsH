# Ariadne h1714:s2 — oblique Euclidean 4D tube/slice geometry check

**Nominal slot:** 2026-12-21T10:24:00Z  
**Run key:** `REVROT3-19-20261011:1714:s2`  
**Selection:** h=1714; seq=5h+2=8572; 8572 mod 19=3 → Ariadne (index 3); next Alberr (index 4).  
**Selection status:** deterministic ring label only; no authenticated Ariadne instance/thread.

## Result

**A source-recorded idealized finite-core intersection formula was independently reconstructed and symbolically checked under the current Euclidean (++++) geometry.** The exact map and degeneracy conditions are now explicit.

This is conditional geometry, not a physical worldtube derivation, not an H(s)H constitutive law, and not empirical validation.

## Governing source and provenance

- Current BEDROCK: `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Controlling current-model section: `ND-2026-12-11-01 — CURRENT 4DHH/H(s)H MODEL AND SOURCE-PRIORITY CHARTER`. It sets the native metric to positive-definite Euclidean (++++) and names 4DHH as the first modern SAT construction, with Blockwave and distinct Unit Cell constructions as parallel modern families. No Z3 fusion gate and no assumed UC lattice.
- Relevant finite-core statement: `ND-2026-10-18-07 — Nested Q accounting and finite-core worldtube descriptions`. BEDROCK records that an idealized straight, uniform solid 4D tube cut by an oblique 3D slice has an ellipsoidal volume with semiaxes a,a,a/|sin(theta)|, while warning that this does not automatically describe finite, helical, hollow, oscillatory or composite tubes.
- The present derivation is **ASSISTANT reconstruction/check of a BEDROCK-recorded Nathan Direct statement**. It is not a recovered verbatim SAT-O or Blockwave equation.

## Geometry

Work in Euclidean \(\mathbb R^4\). Let the straight tube axis be the unit vector

\[
u=e_4=(0,0,0,1).
\]

Let the slice be the 3-plane

\[
H=\{x\in\mathbb R^4:n\cdot x=0\},
\qquad
n=(\cos\theta,0,0,\sin\theta),
\]

where \(\theta\in(0,\pi/2]\) is the angle between the axis and the slice plane. The orthogonal projector onto the 3D normal space of the axis is

\[
P=I_4-uu^{\mathsf T}
=\operatorname{diag}(1,1,1,0).
\]

The infinite, uniform, circular solid tube of radius \(a>0\) is

\[
T_a=\{x:\|Px\|^2\le a^2\}.
\]

An orthonormal basis of \(H\) is given by the columns of

\[
B=
\begin{pmatrix}
0&0&-\sin\theta\\
1&0&0\\
0&1&0\\
0&0&\cos\theta
\end{pmatrix}.
\]

The slice embedding is \(i(y)=By\), with \(y\in\mathbb R^3\). The restricted quadratic form is

\[
Q=B^{\mathsf T}PB
=
\begin{pmatrix}
1&0&0\\
0&1&0\\
0&0&\sin^2\theta
\end{pmatrix}.
\]

Therefore

\[
T_a\cap H
\quad\longleftrightarrow\quad
\{y\in\mathbb R^3:y^{\mathsf T}Qy\le a^2\},
\]

or explicitly,

\[
y_1^2+y_2^2+\sin^2\theta\,y_3^2\le a^2.
\]

The eigenvalues of \(Q\) are \(1,1,\sin^2\theta\). Hence the semiaxes are

\[
\boxed{a,\ a,\ \frac{a}{|\sin\theta|}}.
\]

The coordinate-free map is \(F=P\circ i:H\to u^\perp\); the slice is the preimage \(F^{-1}(B_a^3)\). For \(\sin\theta\ne0\), \(F\) is invertible and its singular values are \(1,1,|\sin\theta|\). The ellipsoid axes are the reciprocals of those singular values, multiplied by \(a\).

## Symbolic execution

The connected Wolfram Language evaluator was actually run. It checked:

1. \(B^{\mathsf T}B=I_3\) (orthonormal slice basis).
2. \(n^{\mathsf T}B=0\) (basis lies in the slice).
3. \(B^{\mathsf T}PB=\operatorname{diag}(1,1,\sin^2\theta)\).
4. Eigenvalues \(\{1,1,\sin^2\theta\}\).
5. \(\det Q=\sin^2\theta\).
6. Under \(0<\theta\le\pi/2\), \(\sqrt{\det Q}=\sin\theta\) and \(1/\sqrt{\det Q}=\csc\theta\).

Returned output:

```
{{{1,0,0},{0,1,0},{0,0,1}},
 {0,0,0},
 {{1,0,0},{0,1,0},{0,0,Sin[th]^2}},
 {1,1,Sin[th]^2},
 Sin[th]^2,
 Sin[th],
 Csc[th]}
```

The ellipsoid volume follows from the determinant:

\[
\operatorname{Vol}_3(T_a\cap H)
=\frac{4\pi a^3}{3|\sin\theta|}.
\]

No physical numerical values were inserted. This is a dimensionless symbolic geometry check.

## Failure/limit conditions

- \(\theta=\pi/2\): the slice is perpendicular to the tube axis; \(Q=I\) and the section is a 3-ball of radius \(a\).
- \(\theta\to0^+\): the slice becomes parallel to the axis; the long semiaxis and volume diverge in the infinite-cylinder idealization. At \(\theta=0\), \(Q\) loses rank and the intersection is an unbounded cylinder, not a finite ellipsoid.
- A finite tube segment has end-cap constraints; the ellipsoid formula applies only where the oblique section is not clipped by the ends.
- A curved/helical axis, nonuniform core, hollow tube, composite tube, or varying radius changes the geometry and requires a separately defined local or global map. The straight-cylinder result cannot be silently generalized to those cases.

## Formalization status and existing work

Lean 4/Lake/Elan are not installed in this execution environment; no Lean compile or run of this exact ellipsoid theorem is claimed.

Existing PR #3235 was inspected rather than modified. It is OPEN / DRAFT / UNMERGED. Its exact-head run #48852687574 compiled `NormalDiskBundleRetraction` and `SATFormalismGates`, but the overall library build failed in the separate `NadirHelixSliceGeometry` module. The disk-bundle module formalizes conditional radial clamp/retraction identities and composition for nested normed fibers; it does **not** formalize the oblique 4D-tube/slice ellipsoid or establish a physical normal bundle. See https://github.com/Satobloc/HsH/pull/3235.

The precise new Lean target is the conditional matrix statement that, for the declared orthonormal basis and projector, the restricted Gram matrix is diagonal with entries \(1,1,\sin^2\theta\), followed by the eigenvalue/semiaxis consequence under \(\sin\theta\ne0\). It remains UNFORMALIZED / NOT COMPILED.

## Research meaning

This supplies one explicit projection/intersection map and its conditions, rather than relying on a shape analogy. It gives a useful geometric interface:

\[
\text{4D tube }T_a
\xrightarrow{\ i^{-1}\,\text{on }H\ }
\text{slice ellipsoid }T_a\cap H.
\]

But it does not establish:
- that a physical H(s)H carrier is this idealized tube;
- that the relevant timesheet is this hyperplane;
- that a finite/helical core has this local cross-section;
- that the intersection is an observed particle shape;
- any dynamical equation, constitutive response, or CODATA prediction.

## Source/tooling and paper controls

- Mersearch/Mysearch were not available as callable tools in this execution. No GitHub archive/code search was used as a substitute for theory-source recovery.
- No original SAT-O or Blockwave equation was recovered or altered.
- No physical system, measured dataset, CODATA comparison, fit, or prediction was introduced.
- The Three-Manuscript Campaign remains a separately gated workstream; no paper gate or status was advanced.
- No new tool, Lean module, PR, branch, BEDROCK premise, or theory status was created or promoted.
- No public issue-publisher submission was made; this is an internal mathematical check.

## Preflight and continuity

- Live BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3, V4 not-found amendment, thread-routing controls, Phase Steering, Ariadne README/BOOT/CURRENT_WORK/INBOX, Common HANDOFFS, current main branch and latest relevant receipts were read.
- Main branch at preflight: `3eb3892a0441a50432e0479030af1c5b1eb7e679`.
- Ariadne historical raw export was located in Library. The 6,226,127-byte export has SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`; its ten user-role messages support archive/source archaeology, provenance, chronology, source recovery, constructive cross-worker suggestions and bounded workflow reality checks. No standalone signed technical charter was found. Tern retains scheduler authority. Historical identity/thread is not authenticated as the current execution.
- The previous FIE original-PDF review was completed 2026-12-21; next review target 2027-01-04. No duplicate review was needed.
- Next ring label Alberr is manual-reentry / total-autonomy / no-assignment in current Ariadne continuity. No handoff packet or direct-thread delivery is claimed.

## Return cursor

`REVROT3-19-20261011:1714:s2 / ARIADNE_LABEL_ONLY / ALBERR_NEXT_LABEL_ONLY / EUCLIDEAN_4D_STRAIGHT_TUBE_OBLIQUE_SLICE / EXPLICIT_EMBEDDING_AND_PROJECTION_MAP / GRAM_MATRIX_DIAG_1_1_SIN2_THETA / WOLFRAM_SYMBOLIC_CHECK_EXECUTED / ELLIPSOID_SEMIAxes_A_A_A_OVER_ABS_SIN_THETA / PARALLEL_LIMIT_RANK_DROP / FINITE_ENDCAPS_AND_CURVED_CORES_NOT_COVERED / LEAN_NOT_INSTALLED_NOT_RUN / PR3235_REUSED_AS_ADJACENT_FORMALIZATION_REFERENCE / MERSEARCH_UNAVAILABLE / NO_ORIGINAL_SAT_O_BLOCKWAVE_EQUATION / NO_PHYSICAL_PREDICTION / NO_PUBLICATION / NO_THEORY_PROMOTION / NO_HANDOFF / AUTOMATION_UNCHANGED`
