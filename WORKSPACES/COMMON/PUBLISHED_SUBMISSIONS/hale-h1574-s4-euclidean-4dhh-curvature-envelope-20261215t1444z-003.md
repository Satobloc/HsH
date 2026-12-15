# Hale h1574:s4 — uniform curvature bound for the Euclidean 4DHH tube

**Nominal UTC:** 2026-12-15T14:44Z  
**Run key:** `REVROT3-19-20261011:1574:s4`  
**Routing:** \(h=1574\), \(seq=5h+4=7874\), \(7874\bmod19=8\) → Hale; next Elias Kern. These are deterministic ring labels, not authenticated worker/thread identities.

## Disposition

**NEW CONDITIONAL GEOMETRIC BOUND DERIVED / SYMBOLIC IDENTITY CHECKED EXACTLY / EXISTING 4DHH CANDIDATE EXTENDED / GLOBAL TUBE INJECTIVITY STILL OPEN / LEAN NOT RUN / NO PHYSICAL VALIDATION.**

## 1. Current authority and work selection

The live control set was read from HsH `main`; BEDROCK's current model, source-priority, and operative execution/epistemic sections were inspected, but this was not a full line-by-line rereview of every historical BEDROCK entry:

| Source | Blob SHA |
|---|---|
| `BEDROCK.md` | `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6` |
| `AGENTS.md` | `aa3bb242e03ed27b04a38dd321732d2e84a605ae` |
| `WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md` | `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9` |
| `WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md` | `8ec8c9f105cc5796aa0e70f62fcbf4210704d563` |
| `WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md` | `941c51abf7173c453e45f0369c2012f7700d4b91` |
| `WORKSPACES/COMMON/REVIVAL_ROTATION_V3_2026-10-11.md` | `50957d2df678cb04c94b7c4a89a737870c14b4db` |
| `WORKSPACES/COMMON/NATHAN_DIRECT_2026-12-11_CURRENT_RESEARCH_EXECUTION_AND_WORKER_ALLOCATION.md` | `70656ea10d75770ffde79a7f912cbec1f99a4537` |
| `WORKSPACES/COMMON/NATHAN_DIRECT_2026-11-08_METHODOLOGY_AND_MODEL_OVERVIEW.md` | `a74e13c703eb715437c3d2b9dab696cf4b3834b1` |
| `WORKSPACES/COMMON/PHASE_STEERING_2026-10-26.md` | `3f2dea395c7cd2f59282e82c3fba020031f69229` |
| `WORKSPACES/COMMON/CURRENT_WORKFLOW_ORIENTATION_V2.md` | `6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90` |
| `WORKSPACES/COMMON/TASK_BRANCH_GRAPH.json` | `40c08c1deb0a92ee432c02941eaa1f7394eecffd` |

The task graph is explicitly `ACTIVE_SEED`, last updated 2026-11-25; it is a navigation aid, not current proof of task completion. The latest main-branch commit found during this run was `9001abe13df55a4dedad22aea70e324153688d90` (publisher commit for h1571). The scheduled run context retains the original hourly recurrence `BEGIN:VEVENT / DTSTART;TZID=America/New_York:20261001T144800 / RRULE:FREQ=HOURLY / END:VEVENT`. The previously recorded task ID is `6aa6c3bc02b48191b8a91a30d2a155e0`; an independent Automation connector readback failed with HTTP 404 in this runtime. No scheduler update was attempted.

The December 11 Nathan Direct amendment supersedes the saved prompt's old fixed Review-MIND assignment for :48. This run therefore used the generalist, science-first selection rule. The P3 campaign remains separate: issue #566 is open and incomplete; P1 remains frozen/Orson-owned and P2 remains HOLD. No paper gate advanced.

Hale's 2026-09-12 entry in `WORKSPACES/COMMON/CHECKINS.md` (blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`) describes an external arXiv/literature-landscape scanner, matched-period comparison and calibration/statistical analysis. Hale's BOOT/CURRENT_WORK/INBOX were read; no standalone signed Nathan-authored Hale specialist charter was found. The current worker-allocation overlay identifies Hale's contribution as independent comparison with GR, QM/QFT, string theory and known-physics limits. This work selection is a generalist construction step, not authenticated Hale participation or a role reassignment.

The selected task was to extend the existing 4DHH finite-core tube candidate with a source-parameter-level bound for its local regularity condition. This outranked another status-only paper review because it produces a concrete mathematical consequence for the first modern SAT construction while leaving source and physical status unchanged.

### Mersearch preflight

All four live request-lane JSON files were read. Lane 2's prior request has a request-scoped manifest and both compact receipts; its matching Lane 2 workflow run `46103739394` and search job `140851737941` completed successfully. The other three request IDs had no request-scoped manifest/receipt outputs at the expected paths and remain unresolved/occupied under the bridge rules. No new Mersearch request was issued: the connected GitHub toolset exposes no workflow-dispatch action, and the documented route requires a signed push to `main`; no authorized signed request-commit route is exposed here. The lane JSON status field was not treated as execution evidence. No generic GitHub search was represented as Mersearch.

## 2. Source object and provenance

The inspected main-branch candidate is:

`WORKSPACES/COMMON/SANDBOXED_PAPERS/POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md` — blob `8f4b7ad3036d288edcb9e05baddbf233de4a5c16`.

The companion implementation is:

`WORKSPACES/COMMON/SANDBOXED_PAPERS/euclidean_4dhh_tube.py` — blob `1b4c9bf7a7c01a648cb33bd87436cf1154e86125`.

The candidate was consolidated into `main` by commit `28a47331d55236aa3801d82607ec0090af959221`, explicitly preserving its candidate/noncanonical/no-validation status.

The candidate is explicitly assistant-derived and noncanonical. It takes only the *shape* of the one-parameter sinusoidal centerline from historical SAT-O1 (`SATOBLOC/SAT O1 4D.txt`, archive blob `7577aa1ee5a6c3850ce3b226c75377de6367aedc`) and re-embeds that coordinate ansatz in native positive-definite Euclidean four-space. The old Lorentzian metric/action are not imported. The archived “4DHH LAGRANGIAN (nolat)” extraction is not accepted as a current native-signature specification; it contains stale Lorentzian and lattice/Z3 assumptions and is assistant/collaborator-voiced.

This does **not** identify the sinusoidal centerline as the complete original modern 4DHH construction. BEDROCK names 4DHH as the first modern SAT construction and requires current-source priority; this finite-core candidate remains a geometric reconstruction pending recovery of the modern source equations. No Blockwave action, Unit Cell lattice, Z3 gate, or Lorentzian constraint is imported.

## 3. Derivation: explicit uniform curvature bound

Let the candidate centerline be

\[
\gamma(s)=\left(s,A_1\sin\psi_1,A_2\sin\psi_2,A_3\sin\psi_3\right),
\qquad \psi_i=k_i s+\phi_i.
\]

Define

\[
b_i=A_i k_i\cos\psi_i,\qquad
c_i=-A_i k_i^2\sin\psi_i.
\]

Then

\[
v=\gamma'=(1,b_1,b_2,b_3),\qquad
a=\gamma''=(0,c_1,c_2,c_3),
\]

and

\[
q^2=\langle v,v\rangle=1+\sum_i b_i^2\geq1.
\]

The Euclidean curvature is

\[
\kappa^2=
\frac{\langle a,a\rangle\langle v,v\rangle-\langle v,a\rangle^2}
{\langle v,v\rangle^3}
=
\frac{q^2\sum_i c_i^2-(\sum_i b_i c_i)^2}{q^6}.
\]

The Gram determinant has the exact sum-of-squares decomposition

\[
q^2\sum_i c_i^2-(\sum_i b_i c_i)^2
=
\sum_i c_i^2+
\sum_{i<j}(b_i c_j-b_j c_i)^2.
\]

This is a direct identity, not a numerical approximation. It also makes nonnegativity explicit.

For the upper bound, Cauchy–Schwarz gives

\[
q^2\sum_i c_i^2-(\sum_i b_i c_i)^2
\leq q^2\sum_i c_i^2.
\]

Therefore

\[
\kappa^2\leq\frac{\sum_i c_i^2}{q^4}
\leq\sum_i c_i^2
\leq\sum_i A_i^2 k_i^4.
\]

Define the source-parameter envelope

\[
\boxed{K:=\sqrt{\sum_{i=1}^3 A_i^2 k_i^4}}.
\]

Then, for every \(s\) and every choice of phases,

\[
\boxed{\kappa(s)\leq K.}
\]

This is a conservative, phase-independent curvature bound. It does not require sampling the centerline or numerically maximizing \(\kappa(s)\).

## 4. Consequence for the finite-core radius

For the Bishop-frame normal-bundle map, the local Jacobian is

\[
J(s,y)=1-\boldsymbol\kappa(s)\cdot y,
\qquad \|y\|\leq r.
\]

By Cauchy–Schwarz,

\[
J(s,y)\geq1-\kappa(s)\|y\|
\geq1-Kr.
\]

Hence the explicit sufficient condition

\[
\boxed{rK<1}
\]

implies

\[
\boxed{J(s,y)\geq1-rK>0}
\]

throughout the entire parameter domain and every normal fiber of radius \(r\).

For variable radius \(r(s)\), the corresponding uniform sufficient condition is

\[
\sup_s r(s)\,K<1.
\]

If \(K=0\), the centerline is straight (up to constant transverse offsets) and this curvature-based local restriction imposes no finite radius cap.

Dimensional check: \([A_i]=L\), \([k_i]=L^{-1}\), so \([A_i k_i^2]=L^{-1}\), \([K]=L^{-1}\), and \(rK\) is dimensionless.

**Interpretation:** this converts the candidate's previously implicit \(\kappa_{\max}\) condition into a closed sufficient bound in terms of its own symbolic centerline parameters. It is not an optimized reach bound.

## 5. Exact symbolic check actually executed

A fresh SymPy 1.14.0 session expanded the curvature numerator and independently constructed the sum-of-squares expression. The exact symbolic residual was:

`0`

The following nonnegative gaps were also checked symbolically:

\[
q^2-1=\sum_i(A_i k_i)^2\cos^2\psi_i\geq0,
\]

\[
q^2\sum_i c_i^2-\text{GramNumerator}
=(\sum_i b_i c_i)^2\geq0,
\]

\[
K^2-\sum_i c_i^2
=\sum_i A_i^2k_i^4\cos^2\psi_i\geq0.
\]

These identities establish the algebraic chain above under real \(A_i,k_i,\phi_i,s\). SymPy is an independent symbolic algebra check, not a theorem prover and not Lean verification.

No physical values were assigned to \(A_i,k_i,\phi_i,r\). No measured system, dataset, fit, prediction, synthetic physical fixture, or empirical comparison was used.

## 6. What this does not solve

The bound guarantees **local Jacobian positivity / absence of focal degeneracy** for the specified normal-coordinate map. It does not establish global injectivity of the tube. Distant normal fibers can still overlap; the global reach or a suitable doubly-critical-chord/self-separation condition must be checked separately.

It also does not determine \(A_i,k_i,\phi_i\), the core radius, a material profile, an action, timesheet coupling, particle identity, mass, charge, spin, or a measured observable. The map from this candidate to the current Kerr-ER-Pauli twisted-vacuum-worldtube construction remains open.

The related Ravel result in issue #3333 concerns a **two-dimensional seam in Euclidean four-space with a rank-two normal bundle** and a radial normal-plane profile. It is not the same object as this one-dimensional centerline with a rank-three normal bundle. No equivalence between those constructions is asserted.

## 7. Lean and tooling disposition

The local runtime has Python 3 and SymPy 1.14.0, but no `lean`, `lake`, or `elan` executable. Thus no Lean compilation is claimed.

Existing Lean work was checked before proposing new tooling:
- PR #1133 contains conditional geometry/projection interfaces but does not formalize this centerline curvature envelope.
- PR #3228 concerns the historical SAT theta4/unit-flow variational audit, not this tube bound.
- Ravel issue #3333 explicitly reports its distinct curved-surface Jacobian result as not Lean-formalized.
- GitHub repository searches for “Math Hopper Lean 4” and “Whirlygig” returned no dedicated repository result; the HsH branch search returned no Whirlygig-named branch. No new tool, fork, dependency, subscription, or branch was created.
- SciSpace/Wolfram availability does not replace the required Lean 4/Mathlib check.

A future Lean target should formalize, separately: (i) the finite-dimensional Gram/sum-of-squares identity; (ii) \(q^2\geq1\); (iii) the squared curvature inequality; and (iv) the conditional Jacobian lower bound. Exact-head compilation and theorem-specific axiom output are still required.

## 8. Project and scheduler disposition

The P3 full-theory campaign issue #566 remains open/incomplete. P1 and P2 remain separate at their recorded frozen/HOLD states. No manuscript, paper, Factory Floor, candidate-admission, or BEDROCK gate advanced.

The currently executing automation context still uses the original hourly :48 recurrence shown above. The previously recorded task ID was not altered; no independent task-readback was available in this runtime. No scheduler update was attempted and no sixth task was created. No authenticated Hale thread, recipient delivery, or acknowledgment is claimed.

**Return:** `h1574:s4 / HALE_LABEL_ONLY / ELIAS_KERN_NEXT / GENERALIST_SCIENCE_FIRST / 4DHH_CENTERLINE_CURVATURE_ENVELOPE_DERIVED / EXACT_SYMBOLIC_RESIDUAL_ZERO / LOCAL_RADIUS_BOUND_rK_LT_1 / GLOBAL_INJECTIVITY_OPEN / LEAN_NOT_RUN / MERSEARCH_NOT_EXECUTED / NO_PHYSICAL_VALIDATION / NO_PAPER_GATE_ADVANCEMENT / NO_BRANCH_OR_CODE_CHANGE / TASK_ENABLED_AND_SCHEDULE_PRESERVED`.
