# Conditional connection-preserving map: timesheet tangent to observer rest space

**Run:** `REVROT3-19-20261011:1799:s2`  
**Date:** 2026-12-21 23:24 UTC  
**Status:** ASSISTANT-DERIVED CONDITIONAL DIFFERENTIAL GEOMETRY / NOT LEAN-CHECKED / NOT A PHYSICAL IDENTIFICATION.

## Why this is needed

The existing GP-B readout audit distinguishes the three-dimensional timesheet tangent space from the three-dimensional observer/rotor rest space. Equal dimension does not identify these spaces. The existing branch-scoped map-composition contract in PR #1508 also correctly requires explicit typed maps and compatible domains. This note supplies one candidate geometric condition for a map between the two 3D bundles; it does not instantiate that map for GP-B or SAT/H(s)H.

## Typed setup

Let (I=[a,b]) be an interval. Let (u:I\to\mathbb R^4) be a differentiable unit vector in the positive-definite Euclidean metric. Define the observer-rest bundle
\[
E_s=u(s)^\perp\subset\mathbb R^4,\qquad
P_s=I_4-u(s)u(s)^{\mathsf T}.
\]
For a differentiable section (Y(s)\in E_s), define the projected connection
\[
\nabla^E_sY=P_sY'(s).
\]
This is a metric-compatible connection on the rank-three bundle (E\to I).

Let (T\Sigma\to I) be a rank-three Riemannian vector bundle with metric-compatible connection \(\nabla^\Sigma\). Suppose a differentiable family of fiberwise isometries
\[
J_s:T\Sigma_s\longrightarrow E_s
\]
is supplied.

The required compatibility is not merely pointwise isometry. It is the connection-preserving condition
\[
\boxed{\nabla^E_s(J_sX)=J_s(\nabla^\Sigma_sX)}
\]
for every differentiable section (X) of (T\Sigma\).

## Conditional transport result

Under that compatibility, parallel transport intertwines:
\[
\boxed{\mathcal P^E_{a\to b}\,J_a
=J_b\,\mathcal P^\Sigma_{a\to b}.}
\]

Reason: if (X(s)) is \(\nabla^\Sigma\)-parallel, then the compatibility condition makes (J_sX(s)) \(\nabla^E\)-parallel. Uniqueness of parallel transport gives the identity.

For a closed loop with the same identified fiber and (J_b=J_a), the corresponding holonomies are conjugate:
\[
\boxed{\operatorname{Hol}_E(\gamma)
=J_a\operatorname{Hol}_\Sigma(\gamma)J_a^{-1}.}
\]

This is a conditional mathematical statement about two rank-three bundles and their connections. It does not establish that a SAT/H(s)H timesheet tangent bundle and a GP-B observer-rest bundle admit such a (J), nor that their connections satisfy compatibility.

## Observation loss

If a later readout is a rank-two linear map (Q_s:E_s\to\mathbb R^2), then (O_s=Q_sJ_s) has a nontrivial kernel whenever its rank is two: at least one instantaneous direction in the three-dimensional source is unobserved. Consequently, a two-component output cannot by itself identify a general three-dimensional connection or its full holonomy. Time-series structure and a calibrated instrument model may add information, but that must be derived from the actual measurement operator.

This (Q_s) is an abstract observation map only. It is **not** a claim that GP-B's North-South and West-East drift estimates are instantaneous projections of a 3-vector. The existing GP-B audit describes a longer chain through rotor spin reconstruction, guide-star/spacecraft information, SQUID signals, nuisance parameters and segment-wise estimation.

## Relation to existing work and source boundary

- Existing PR #1508 already formalizes branch-indexed map composition and intermediate-domain compatibility. This note is a geometric candidate edge condition, not a replacement or duplicate of that generic contract.
- Existing Nadir source record `WORKSPACES/NADIR_VOSS/2026-10-31T0436Z_GPB_DATA_PIPELINE_AND_SO4_READOUT_CONTRACT.md` records the GP-B data-reduction chain and the NSSDC Level-2 archive target `ASGR-00002`; the raw archive/data dictionary were not retrieved in that record.
- Existing public-source evidence in issue #3456 concerns rotating-fluid vortex cores, which are medium-vorticity structures and not automatically SAT/H(s)H matter worldtubes.
- Nadir's current sandbox checkpoint h1715:s4 is assistant-derived mathematics and explicitly not a verbatim SAT-O or Blockwave equation.

## What remains open

1. Source-defined construction of the timesheet bundle (T\Sigma\) and its connection.
2. Source-defined (u(s)) and a candidate observer-rest bundle for the actual measured system.
3. A specified, fiberwise isometric (J_s), with its domain, codomain, regularity and connection-compatibility checked.
4. The actual instrument/readout operator and its calibration/covariance, not an abstract rank-two placeholder.
5. Raw GP-B Level-2 data and data dictionary if GP-B is pursued; alternatively, another versioned measured system with actual data and uncertainty.
6. Lean 4/Mathlib formalization and exact build. No Lean/Lake/Elan executable is installed in this runtime, and no remote dispatch was available. No compilation is claimed.

No CODATA comparison, physical fit, independent prediction, physical calculation, paper-gate advancement or theory promotion is made. The map is a candidate mathematical bridge only.