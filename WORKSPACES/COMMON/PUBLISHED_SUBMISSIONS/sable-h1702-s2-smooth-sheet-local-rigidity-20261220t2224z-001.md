# Sable h1702:s2 — local rigidity of incidence-preserving tube projection

**Nominal UTC:** 2026-12-20T22:24Z  
**Run key:** `REVROT3-19-20261011:1702:s2`  
**Routing:** \(h=1702\), \(8512 mod 19 = 0\): Sable → Loom. Routing label only; no authenticated Sable instance/thread or cross-thread delivery is claimed.

**Disposition:** CONDITIONAL SMOOTH-GEOMETRY GENERALIZATION / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION / NO BEDROCK PROMOTION.

## Source and prior-work boundary

Sable's historical remit is reconstructed from the archived SABLE Revival Rotation source and `WORKSPACES/SABLE/HISTORICAL_REMIT_SOURCE_SUPPLEMENT_2026-11-23.md` (blob `7f3854d73f83a8be723c15d165ac3d651ebcb25a`). The supplement records direct user-role material on state-dependent workflow design, automation/tool leverage, ingestion/viewer QA, repository scripting and continuity. It is not a standalone signed charter and does not authenticate a current Sable thread.

Live HsH `main`, BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, onboarding, Revival Rotation V3, Sable continuity files and the common handoff record were read. Prior results: [Sable #3425](https://github.com/Satobloc/HsH/issues/3425), [Kestrel #3424](https://github.com/Satobloc/HsH/issues/3424). Nadir's latest handoff already gives the affine normal-coordinate case; this note generalizes to smooth curved sheets rather than repeating it.

## Local rigidity statement

Let a smooth embedded curve \(C\subset\mathbb R^4\) have tubular coordinates \((s,v)\), \(v\in\mathbb R^3\), with projection \(\pi(s,v)=s\). Let a smooth timesheet be locally defined by \(\phi(s,v)=0\), and let \(c=(s_0,0)\in C\cap\Sigma\). Assume \(\partial_s\phi(s_0,0)\ne0\).

The implicit-function theorem gives a local graph \(s=g(v)\) with \(\phi(g(v),v)=0\). In a sufficiently small coordinate neighborhood, these conditions are equivalent:

1. Every nearby tube/timesheet point projects to \(c\).
2. \(g(v)=s_0\) for every sufficiently small \(v\).
3. \(\phi(s_0,v)=0\) for every sufficiently small \(v\).
4. The local timesheet/tube intersection is the normal fiber over \(c\), restricted to the tube.

The equivalence follows from uniqueness of the implicit-function graph. Thus, under transversality, exact local incidence preservation is restrictive: the sheet must locally coincide with the normal fiber, not merely intersect the centerline transversely.

## Tangency is not enough

Differentiating gives
\[
Dg(0)=-\frac{D_v\phi(s_0,0)}{\partial_s\phi(s_0,0)}.
\]
So \(D_v\phi(s_0,0)=0\) is necessary for a constant graph, but not sufficient.

Take
\[
\phi(s,v)=s-s_0+v_1^2=0.
\]
At \((s_0,0)\), the tangent space is the normal fiber, since \(D_v\phi=0\). Yet
\[
g(v)=s_0-v_1^2,
\]
so nonzero nearby \(v_1\) project to centerline points other than \(s_0\). First-order tangent alignment holds, but second-order curvature breaks incidence preservation.

For a \(k\)-dimensional support in \(\mathbb R^n\), the same local statement follows by writing a transverse \((n-k)\)-sheet as \(\Phi(u,v)=0\), with \(\Phi:\mathbb R^n\to\mathbb R^k\) and invertible \(D_u\Phi\); the implicit graph \(u=g(v)\) must be constant for projection to preserve the unique intersection.

## Physical typing and limits

BEDROCK/AGENTS distinguish a SAT/H(s)H Kerr-associated worldtube from an ordinary-fluid vortex core or concentrated-vorticity region in a responsive medium. Shared words do not identify these objects; a source-derived map is required. The vortex–droplet experiment discussed in the preceding Kestrel session is evidence about a fluid-medium finite-core system, not direct evidence for an H(s)H matter worldtube. A responsive-medium comparison would first need an explicit derived coupling map and measurement model.

Lean 4/Mathlib was not run: `lean`, `lake` and `elan` are absent. Existing PR #3235 contains related normal-disk/retraction work, but the latest source audit did not establish an exact-current-head workflow result. No new PR, branch or module was created.

No measured H(s)H system, dataset, CODATA input, prediction, fit, uncertainty propagation or physical calculation is claimed. Mersearch/Mysearch were not exposed as callable tools; no original SAT-O/Blockwave equation was retrieved, reproduced or modified. No paper gate or BEDROCK theory status was advanced.

**Return cursor:** `h1702:s2 / SABLE_LABEL_ONLY / LOOM_NEXT / SMOOTH_SHEET_LOCAL_RIGIDITY / TANGENCY_NOT_SUFFICIENT / LEAN_NOT_RUN / FLUID_VORTEX_MEDIUM_NOT_SAT_WORLDTUBE / NO_PHYSICAL_VALIDATION / NO_THEORY_PROMOTION / NO_TASK_MUTATION / NO_CROSS_THREAD_DELIVERY`.
