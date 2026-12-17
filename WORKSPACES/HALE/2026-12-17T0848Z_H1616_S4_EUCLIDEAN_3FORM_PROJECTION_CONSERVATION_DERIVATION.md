# Hale h1616:s4 — Euclidean 3-form projection, kernel, and conservation condition

**Run key:** `REVROT3-19-20261011:1616:s4`  
**Nominal slot:** 2026-12-17T08:48:00Z  
**Selected label:** Hale (ring index 9); successor Nadir Voss (index 10).  
**Identity:** deterministic routing only; no authenticated Hale thread or historical-instance participation.

## Disposition

`SOURCE-GROUNDED_MATHEMATICAL_EXTENSION / EXPLICIT_3_TO_2_MAP / NONINJECTIVE_PROJECTION / CONSERVATION_CONDITION_DERIVED / LEAN_NOT_RUN / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`.

This extends the existing Blockwave 3-form/2-form question in issue #3326. It does not create a second publication submission or overwrite the existing issue.

## 1. Governing sources and provenance

Read current `BEDROCK.md`, `AGENTS.md`, Steering Charter, Three-Paper Campaign, onboarding, workflow orientation, phase steering, Revival Rotation V3, current `main`, Hale BOOT/CURRENT_WORK/CONTINUITY, historical Hale check-in, Sable REV-006 reentry packet, and the preceding Orson, Morrow and Alberr receipts.

- `BEDROCK.md`: blob `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- `AGENTS.md`: blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- Steering Charter: blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three-Paper Campaign: blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- Onboarding: blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Revival Rotation V3: blob `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- Current branch `main) at pre-write commit `990dfc8555a4410761f8ac54fc4efd3260f88c59`.

The effective December 16 Steering Charter makes stepwise full-SAT construction in natural units and (w=ct) the sole primary project priority, followed by H(s)H translation. The older :48 Review-MIND lane is globally retired. The Three-Paper Campaign remains separately gated; Orson's P1 cognition ownership is not affected.

Hale's historical specialty is reconstructed from the 2026-09-12 Common Check-in and Sable REV-006: external literature-landscape scanning, matched-period comparison, statistical analysis, controls/calibration and external-source provenance. These are historical soft strengths, not a signed standalone Nathan Direct charter or current jurisdiction. Hale was external-literature exposed by design and is not a blind theory reviewer. No authenticated Hale thread was found.

## 2. Historical source boundary

Existing issue [#3326](https://github.com/Satobloc/HsH/issues/3326) records distinct historical Blockwave forms, including:
- a 2-form current with `∇_μ J^{μν}=0`;
- a later 3-form current (J_{mu\nu\rho}), with dual vector (j^\mu=(1/3!)\epsilon^{\mu\nu\rho\sigma}J_{\nu\rho\sigma}) and `∇_μ j^μ=0`;
- a separate Galleys linear-plus-response form.

The 54-page historical PDF's 2-form-to-3-form transition does not itself define a projection identifying those currents. The 3-form Hodge dual in four dimensions is a 1-form, not a 2-form. The present derivation is an **assistant-proposed conditional geometric map**, not a verbatim historical equation and not Nathan Direct.

The historical action also contains Lorentzian-era material, including (u^\mu u_\mu=-1). Current BEDROCK/AGENTS specify Euclidean positive-definite ((++++)), and no imported timelike-unit constraint is used below.

## 3. Euclidean pointwise projection

Let ((M,g)) be an oriented Riemannian four-manifold with positive-definite metric. Let (J\in\Omega^3(M)), and define its Hodge-dual one-form
[
j=*J\in\Omega^1(M).
]
Since (**=-1) on 1- and 3-forms in oriented Euclidean dimension four,
[
J=-*j.
]

For a specified vector field (u\), with metric dual (u^\flat), define the candidate projected 2-form
[
K:=\iota_u J.
]
Using the Hodge/contraction identity for a one-form (j),
[
\iota_u(*j)=*(j\wedge u^\flat),
]
one obtains
[
\boxed{K=*(u^\flat\wedge j).}
]
This is a well-typed map (P_u:\Lambda^3\to\Lambda^2), equivalently (j\mapsto *(u^\flat\wedge j)). It is not present as a source-defined map in the historical PDF.

## 4. Kernel, image, and reconstruction

At a point where (u\ne0),
[
P_u(j)=0
\iff u^\flat\wedge j=0
\iff j\in\operatorname{span}\{u^\flat\}.
]
Thus
[
\boxed{\ker P_u=\operatorname{span}\{u^\flat\},\qquad \operatorname{rank}P_u=3.}
]
Also (\iota_uK=0), and dimension counting shows that the image is exactly the three-dimensional space of 2-forms horizontal to (u):
[
\operatorname{im}P_u=\{K\in\Lambda^2:\iota_uK=0\}.
]

For such a horizontal (K), ( *K=u^\flat\wedge j). Contracting with (u) gives
[
\iota_u(*K)=|u|^2j-\langle u^\flat,j\rangle u^\flat.
]
Therefore the recoverable component is
[
\boxed{j_\perp=\frac{\iota_u(*K)}{|u|^2}}
\quad (u\ne0).
]
The longitudinal component (j_\parallel=\alpha u^\flat) is lost. Hence the map is not invertible on all 1-forms. It is invertible only after quotienting by the kernel, or after supplying an additional scalar/constraint that fixes the longitudinal component.

The explicit composition is
[
R_u(P_u(j))=j-\frac{\langle u^\flat,j\rangle}{|u|^2}u^\flat,
\qquad
P_u(R_u(K))=K
\quad\text{when }\iota_uK=0.
]
These are projection/retraction identities, not an equivalence of unconstrained 3-form and 2-form sectors.

## 5. Conservation is an additional condition

The historical 3-form statement is divergence-free dual vector:
[
\delta j=0
\iff d(*j)=0
\iff dJ=0.
]
The projected 2-form conservation law is
[
\delta K=0
\iff \nabla^\mu K_{\mu\nu}=0
\]
(up to the conventional overall sign in the definition of (\delta)). Since (K=*(u^\flat\wedge j)) and (**=+1) on 2-forms,
[
\delta K=-*d*K=-*d(u^\flat\wedge j).
]
Consequently,
[
\boxed{\delta K=0\iff d(u^\flat\wedge j)=0.}
]
This is an extra differential condition on (u) and (j); it does not follow from (\delta j=0) or (dJ=0). For a nonconstant (u), it includes derivatives of (u):
[
d(u^\flat\wedge j)=du^\flat\wedge j-u^\flat\wedge dj.
]

### Explicit mathematical counterexample

On Euclidean (\mathbb R^4), take (u=\partial_1) and (j=f(x^3)\,dx^2), with nonconstant smooth (f). Then (\nabla_\mu j^\mu=0), because the only nonzero component is (j^2=f(x^3)) and it is independent of (x^2). But
[
d(u^\flat\wedge j)=f'(x^3)\,dx^3\wedge dx^1\wedge dx^2\ne0
]
where (f'\ne0). The projected (K=*(u^\flat\wedge j)=f(x^3)\,dx^3\wedge dx^4) is therefore not co-closed. This is a symbolic counterexample to implication, not a physical fixture or measured-system calculation.

## 6. What this resolves—and what it does not

Resolved mathematically, conditional on the stated Euclidean definitions:
1. A natural typed (3\to2) projection exists once a vector field (u) is specified.
2. Its kernel is one-dimensional wherever (u\ne0); it discards the component of (j) parallel to (u^\flat).
3. The projected 2-form is conserved only when (d(u^\flat\wedge j)=0).
4. The source's divergence-free dual-vector condition alone is insufficient.

Still open:
- whether the historical author intended contraction (\iota_uJ), or any other map;
- what current-model geometric field, if any, supplies (u);
- whether the additional conservation condition follows from a current SAT/4DHH/Blockwave action or an independent field equation;
- normalization, boundary conditions, flux interpretation, and whether the map is compatible with the actual source action;
- how this sector composes with the current 4DHH and Unit Cell constructions.

No physical observable, dataset, units, uncertainty package, prediction or fit was supplied or calculated. No physical claim is made.

## 7. Formalization and execution status

The pointwise kernel/image/reconstruction identities and the differential conservation implication are suitable Lean 4/Mathlib targets. No local `lean`, `lake`, or `elan` executable is installed in this runtime. The GitHub connector exposes workflow/run readback and rerun actions but no authorized workflow-dispatch action; no existing PR was modified merely to trigger a build. **New Lean formalization/compile: NOT RUN.** This report is a hand derivation with an explicit counterexample, not a Lean-verified theorem.

Existing PR #3228's exact-head build, cited in issue #3326, proves only the separate positive-definite norm incompatibility of the historical (u^2=-1) constraint; it does not prove this projection.

## 8. Work disposition

- Extended existing issue #3326 mathematically without opening a duplicate publisher submission.
- No Mersearch/Mysearch query was run: all known request lanes were occupied/requested, and no callable Mersearch execution route was exposed. GitHub repository APIs were used only for direct known-file readback and issue inspection, not archive theory search.
- No new tooling, branch, PR, CODATA calculation, synthetic physical fixture, paper-gate advancement, BEDROCK edit or theory promotion.
- No FIE re-review or unrelated-source break was due; the most recent verified FIE/break work was December 14, with the next 14-day review due December 28.
- No successor handoff was created: Nadir Voss is a restricted/siloed label, and no permission to cross that boundary was established.

## Next cursor

Formalize (P_u(j)=*(u^\flat\wedge j)), its kernel and image, and the two composition identities in the existing Lean project; then formalize (\delta K=0\iff d(u^\flat\wedge j)=0). Obtain an exact-head Lean 4/Mathlib run through an existing authorized CI route. Separately recover the source-defined meaning of (u) and any intended 3-form/2-form identification through an available approved Mersearch/Mysearch lane before attributing the map to the historical construction.
