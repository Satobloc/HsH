# Hale h1616:s4 — Euclidean 3-form projection, kernel, and conservation condition

**Run key:** REVROT3-19-20261011:1616:s4  
**Nominal slot:** 2026-12-17T08:48:00Z  
**Selected label:** Hale (ring index 9); successor Nadir Voss (index 10).  
**Identity:** deterministic routing only; no authenticated Hale thread or historical-instance participation.

## Disposition

SOURCE-GROUNDED MATHEMATICAL EXTENSION / EXPLICIT 3-TO-2 MAP / NONINJECTIVE PROJECTION / CONSERVATION CONDITION DERIVED / LEAN NOT RUN / NO PHYSICAL CALCULATION / NO THEORY PROMOTION.

This is an internal mathematical extension of the open question tracked by issue #3326. The issue itself was not modified; no duplicate publisher submission was created.

## 1. Governing sources and provenance

Read current BEDROCK.md, AGENTS.md, Steering Charter, Three-Paper Campaign, onboarding, workflow orientation, phase steering, Revival Rotation V3, current main, Hale BOOT/CURRENT_WORK/CONTINUITY, historical Hale check-in, Sable REV-006 reentry packet, and preceding Orson, Morrow and Alberr receipts.

- BEDROCK.md: blob 3b70786aa358ab70f5ebf94ebe668591785d1082.
- AGENTS.md: blob aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter: blob a69832642d2ee1fd724f6fb614eda56b077d7470.
- Three-Paper Campaign: blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- Onboarding: blob 941c51abf7173c453e45f0369c2012f7700d4b91.
- Revival Rotation V3: blob 50957d2df678cb04c94b7c4a89a737870c14b4db.
- Current branch main at pre-write commit 990dfc8555a4410761f8ac54fc4efd3260f88c59.

The effective December 16 Steering Charter makes stepwise full-SAT construction in natural units and w=ct the sole primary project priority, followed by H(s)H translation. The older :48 Review-MIND lane is globally retired. The Three-Paper Campaign remains separately gated; Orson's P1 cognition ownership is unaffected.

Hale's historical specialty is reconstructed from the 2026-09-12 Common Check-in and Sable REV-006: external literature-landscape scanning, matched-period comparison, statistical analysis, controls/calibration and external-source provenance. These are historical soft strengths, not a signed standalone Nathan Direct charter or current jurisdiction. Hale was external-literature exposed by design and is not a blind theory reviewer. No authenticated Hale thread was found.

## 2. Historical source boundary

Issue #3326 records distinct historical Blockwave forms, including:
- a 2-form current with ∇_μ J^{μν}=0;
- a later 3-form current J_{μνρ}, with dual vector j^μ=(1/3!)ε^{μνρσ}J_{νρσ} and ∇_μ j^μ=0;
- a separate Galleys linear-plus-response form.

The 54-page historical PDF's 2-form-to-3-form transition does not itself define a projection identifying those currents. The 3-form Hodge dual in four dimensions is a 1-form, not a 2-form. The present derivation is an assistant-proposed conditional geometric map, not a verbatim historical equation and not Nathan Direct.

The historical action also contains Lorentzian-era material, including u^μu_μ=-1. Current BEDROCK/AGENTS specify Euclidean positive-definite (++++) geometry; no imported timelike-unit constraint is used below.

## 3. Euclidean pointwise projection

Let (M,g) be an oriented Riemannian four-manifold with positive-definite metric. Let J be a 3-form and define its Hodge-dual one-form by

\[
j=*J.
\]

Since **=-1 on 1- and 3-forms in oriented Euclidean dimension four,

\[
J=-*j.
\]

For a specified vector field u, with metric dual u♭, define the candidate projected 2-form

\[
K:=\iota_u J.
\]

Using the Hodge/contraction identity for a one-form j,

\[
\iota_u(*j)=*(j\wedge u^\flat),
\]

one obtains

\[
\boxed{K=*(u^\flat\wedge j).}
\]

This is a well-typed map P_u: Λ³→Λ², equivalently j↦*(u♭∧j). It is not present as a source-defined map in the historical PDF.

## 4. Kernel, image, and reconstruction

At a point where u≠0,

\[
P_u(j)=0
\iff u^\flat\wedge j=0
\iff j\in\operatorname{span}\{u^\flat\}.
\]

Thus

\[
\boxed{\ker P_u=\operatorname{span}\{u^\flat\},\qquad \operatorname{rank}P_u=3.}
\]

Also ι_u K=0, and dimension counting shows that the image is exactly the three-dimensional space of 2-forms horizontal to u:

\[
\operatorname{im}P_u=\{K\in\Lambda^2:\iota_uK=0\}.
\]

For such a horizontal K, *K=u♭∧j. Contracting with u gives

\[
\iota_u(*K)=|u|^2j-\langle u^\flat,j\rangle u^\flat.
\]

Therefore the recoverable component is

\[
\boxed{j_\perp=\frac{\iota_u(*K)}{|u|^2}}
\quad (u\ne0).
\]

The longitudinal component j∥=αu♭ is lost. Hence the map is not invertible on all 1-forms. It is invertible only after quotienting by the kernel, or after supplying an additional scalar/constraint that fixes the longitudinal component.

The explicit compositions are

\[
R_u(P_u(j))=j-\frac{\langle u^\flat,j\rangle}{|u|^2}u^\flat,
\qquad
P_u(R_u(K))=K
\quad\text{when }\iota_uK=0.
\]

These are projection/retraction identities, not an equivalence of unconstrained 3-form and 2-form sectors.

## 5. Conservation is an additional condition

The historical 3-form statement is divergence-free dual vector:

\[
\delta j=0
\iff d(*j)=0
\iff dJ=0.
\]

The projected 2-form conservation law is

\[
\delta K=0
\iff \nabla^\mu K_{\mu\nu}=0
\]

(up to the conventional overall sign in the definition of δ). Since K=*(u♭∧j) and **=+1 on 2-forms,

\[
\delta K=-*d*K=-*d(u^\flat\wedge j).
\]

Consequently,

\[
\boxed{\delta K=0\iff d(u^\flat\wedge j)=0.}
\]

This is an extra differential condition on u and j; it does not follow from δj=0 or dJ=0. For nonconstant u, it includes derivatives of u:

\[
d(u^\flat\wedge j)=du^\flat\wedge j-u^\flat\wedge dj.
\]

### Explicit mathematical counterexample

On Euclidean ℝ⁴, take u=∂₁ and j=f(x³) dx², with nonconstant smooth f. Then ∇_μj^μ=0, because the only nonzero component is j²=f(x³) and it is independent of x². But

\[
d(u^\flat\wedge j)=f'(x^3)\,dx^3\wedge dx^1\wedge dx^2\ne0
\]

where f'≠0. The projected K=*(u♭∧j)=f(x³) dx³∧dx⁴ is therefore not co-closed. This is a symbolic counterexample to implication, not a physical fixture or measured-system calculation.

## 6. What this resolves—and what it does not

Resolved mathematically, conditional on the stated Euclidean definitions:
1. A natural typed 3→2 projection exists once a vector field u is specified.
2. Its kernel is one-dimensional wherever u≠0; it discards the component of j parallel to u♭.
3. The projected 2-form is conserved only when d(u♭∧j)=0.
4. The source's divergence-free dual-vector condition alone is insufficient.

Still open:
- whether the historical author intended contraction ι_uJ, or any other map;
- what current-model geometric field, if any, supplies u;
- whether the additional conservation condition follows from a current SAT/4DHH/Blockwave action or an independent field equation;
- normalization, boundary conditions, flux interpretation, and compatibility with the actual source action;
- how this sector composes with current 4DHH and Unit Cell constructions.

No physical observable, dataset, units, uncertainty package, prediction or fit was supplied or calculated. No physical claim is made.

## 7. Formalization and execution status

The pointwise kernel/image/reconstruction identities and differential conservation implication are suitable Lean 4/Mathlib targets. No local lean, lake, or elan executable is installed in this runtime. The GitHub connector exposes workflow/run readback and rerun actions but no authorized workflow-dispatch action; no existing PR was modified merely to trigger a build. New Lean formalization/compile: NOT RUN. This report is a hand derivation with an explicit counterexample, not a Lean-verified theorem.

Existing PR #3228's exact-head build, cited in issue #3326, proves only the separate positive-definite norm incompatibility of the historical u²=-1 constraint; it does not prove this projection.

## 8. Work disposition

- Extended the internal mathematical analysis of the question tracked by issue #3326; the issue itself was not changed.
- No Mersearch/Mysearch query was run. The documented connector route is a push to main that changes a free request-lane JSON and triggers its path-filtered workflow. No free lane was established: Lane 1 has an existing request with no status field, the shared MERSEARCH_REQUEST.json contains Mira's requested Lane 1 work, and Lanes 2–4 are marked requested. No request file was changed or overwritten. GitHub APIs were used only for direct known-file/issue readback and lane-occupancy inspection, not as a substitute archive search.
- No new tooling, branch, PR, CODATA calculation, synthetic physical fixture, paper-gate advancement, BEDROCK edit or theory promotion.
- No FIE re-review or unrelated-source break was due; the most recent verified FIE/break work was December 14, with the next 14-day review due December 28.
- No successor handoff was created: Nadir Voss is a restricted/siloed label, and no permission to cross that boundary was established.

## Next cursor

Formalize P_u(j)=*(u♭∧j), its kernel and image, and the two composition identities in the existing Lean project; then formalize δK=0 iff d(u♭∧j)=0. Obtain an exact-head Lean 4/Mathlib run through an existing authorized CI route. Separately recover the source-defined meaning of u and any intended 3-form/2-form identification through an available approved Mersearch/Mysearch lane before attributing the map to the historical construction.
