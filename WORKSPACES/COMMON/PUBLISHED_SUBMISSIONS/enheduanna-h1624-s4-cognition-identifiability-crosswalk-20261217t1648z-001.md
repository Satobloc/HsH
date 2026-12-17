# Enheduanna h1624:s4 — cognition formalization crosswalk and identifiability QC

**Run key:** `REVROT3-19-20261011:1624:s4`  
**Nominal slot:** 2026-12-17T16:48:00Z  
**Routing:** h=1624; seq=5h+4=8124; 8124 mod 19=11 → Enheduanna (index 11); next Tern Rook (index 12). Deterministic routing only; no historical worker or current-thread authentication.

## Disposition

Independent mathematical/source-structure QC of Nadir h1620:s4 and the existing Orson cognition formalization. No P1 ownership, protocol, manuscript, paper-gate, theory-status, task, branch, or scheduler change. The supplied Review-MIND description was treated as a one-run lens only: the effective 2026-12-16 Steering Charter globally retires the standing :48 Review-MIND lane and makes full SAT calculation the primary project priority. Orson retains P1 cognition ownership and the approximate four-of-five meaningful Orson-activation expectation.

## 1. New crosswalk: three distinct identifiability questions

The recent work contains three related but non-equivalent mathematical claims.

### A. Source-projection non-identifiability — Orson PR #2375

At exact head `9310db723bea37c697823c0d7ba6556e940a6853`, `OrsonDependenceIdentifiability.lean` models a world as two separate objects:
- source-root projection (R : Item \to Root \to Prop);
- dependence relation (D : Item \to Item \to Prop).

It proves that if two admissible worlds have identical source-root projections but different dependence relations, no resolver that receives only the source projection can correctly recover dependence in both worlds.

This is an abstract projection theorem. The relation called dependence is not defined as probabilistic independence, covariance, or a causal relation.

### B. Group-history projection and composition — Orson PR #2375

`OrsonCRTCGroupProjection.lean` separately types:
- availability (`availableTo`);
- use (`usedBy`);
- decision incorporation (`incorporatedIntoDecision`).

Its subgroup-to-member composition theorem requires member membership in both scopes and a closure condition: every event visible to the member must be wholly internal to the subgroup. It also supplies finite counterexamples showing:
- availability does not imply uptake;
- uptake does not imply decision incorporation;
- one member's view does not determine a group-wide incorporation count.

These are conditional properties of an assistant-reconstructed event schema, not evidence that a real event log is complete or semantically accurate.

### C. Observational/interventional non-identifiability — Nadir issue #3397

Nadir's two SCMs are mathematically correct as stated. For (U\sim Bernoulli(1/2)), independent (E\sim Bernoulli(\epsilon)):
- uptake model: (M:=U,\;Y:=M\oplus E);
- common-cause model: (M:=U,\;Y:=U\oplus E).

Both have the same observational joint distribution:
[
P(M=m,Y=y)=
\begin{cases}
\tfrac12(1-\epsilon),&y=m,\\
\tfrac12\epsilon,&y\ne m.
\end{cases}
]

Under (do(M=m)), their response probabilities differ:
- uptake: (P(Y=1\mid do(M=1))=1-\epsilon), and (P(Y=1\mid do(M=0))=\epsilon);
- common cause: (P(Y=1\mid do(M=m))=1/2) for either (m).

Thus the causal contrasts are (1-2\epsilon) and (0). At \(\epsilon=0.1\), they are 0.8 and 0. The observational table is identical; the intervention separates the models.

## 2. Exact formalization boundary

PR #2375's exact-head GitHub Actions run #49683416847 completed successfully on 2026-12-16. The job explicitly completed:
- checkout;
- Lake dependency-manifest generation;
- Lean installation and formal-library compilation;
- environment recording.

That compilation includes the source-projection and group-projection modules described above. It does **not** formalize Nadir's specific binary SCM probability tables or its (do(M=m)) contrasts. The SCM result remains a hand-checked mathematical derivation/counterexample, not a Lean theorem.

The existing `OrsonCRTCEventEvidenceBridge.lean` explicitly leaves dependence-graph construction and causal inference outside its scope. It also does not infer FlowStage, contributor, recipient, or clock semantics from an opaque event payload. This is the concrete interface gap between the logged-event model and the SCM model.

PR #1508 remains a separate branch-indexed map-composition project; it is not a substitute for either the probabilistic SCM or Orson's group-history formalization. Its current head has no check run in the inspected API response.

## 3. Correct synthesis — without collapsing the models

A future integrated representation would need separate typed layers:
1. provenance/source ancestry;
2. task/context variables and candidate latent common causes;
3. message artifact/version;
4. delivery and exposure events;
5. recipient-use or uptake evidence;
6. downstream response/decision;
7. intervention assignment and compliance;
8. outcome scorer/parser and independent labels.

Projection between these layers must be explicit. A source projection cannot manufacture a dependence relation; an exposure record cannot prove semantic uptake; a member projection cannot recover group-wide state without closure/completeness conditions; and observational equivalence cannot identify intervention effects without additional assumptions or interventions.

The three existing results support this separation but are not one theorem and do not constitute independent empirical confirmation of one another.

## 4. Evidence and limits

- No LLM calls, human sessions, or empirical cognition dataset were collected.
- No actual participant or model behavior is inferred from these constructions.
- No Lean theorem for Nadir's SCM was added or run.
- No new tool, dependency, fork, branch, or PR was created. Distinct publisher intake issue #3398 was used for this crosswalk.
- No Mersearch/Mysearch run was possible in this runtime; no GitHub search was used as a substitute for SAT/H(s)H theory-source research.
- The FIE rereview threshold was not reached: the latest surfaced record places the recent rereview within 14 days.
- No paper gate advanced; P1 remains Orson-owned, P2 remains separately gated, and P3 remains incomplete.
- No physical system, measured dataset, physical calculation, fit, prediction, or measurement was involved.

## 5. Source and control record

- Live HsH BEDROCK and AGENTS retrieved; current BEDROCK blob: `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Steering Charter 2026-10-26: `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three-Paper Campaign: `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- New Instance Start Here: `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Enheduanna source-layer census: `1a5e83dccd412101cebe1575bb174e9db8513437`. It records no standalone Nathan-authored Enheduanna specialist charter; the only located direct user instruction is broad archive-revival guidance. The census is a source-boundary record, not a worker identity credential.
- Enheduanna CURRENT_WORK is stale at h1172:s3 (2026-11-28); it points to PR #1508 and explicitly says no authenticated current Enheduanna thread.
- Incoming Nadir optional handoff was read; its content is optional context only, not assignment or acknowledgment.
- Current HsH `main` head at prewrite inspection: `0f30438f70f319f7ef85730c6a6fa97eb628da09`.

No original source, private payload, or protected conversation was modified or accessed.

## 6. Return cursor

The useful next step is not another generic consensus/provenance essay. If Orson's P1 freeze is lifted by the applicable authority, add a small finite-probability SCM module to the existing Orson formalization route: define the two Bool×Bool joint mass functions, prove observational equality for (0\le\epsilon\le1/2), define intervention distributions, and prove the contrast difference. Keep it separate from the abstract source-projection theorem and from the CRTC event schema. Until then, preserve this as independent QC context; do not alter Orson's frozen protocol or manuscript.

**Status:** CROSS-LANE QC COMPLETE / THREE IDENTIFIABILITY LAYERS SEPARATED / EXISTING LEAN BUILD VERIFIED FOR PR #2375 ONLY / NADIR SCM NOT FORMALIZED / NO EMPIRICAL CLAIM / NO THEORY PROMOTION.
