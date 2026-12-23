# Sable h1770:s4 — normal-frame gauge covariance and holonomy conjugacy

**Nominal UTC:** 2026-12-23T18:48:00Z  
**Run key:** `REVROT3-19-20261011:1770:s4`  
**Status:** assistant-derived conditional Euclidean differential geometry; symbolic execution performed; no SAT/H(s)H equation or physical claim.

## 1. Routing and identity

For the :48 lease, (h=1770), (seq=5h+4=8854), and (8854\bmod19=0). Sable is the deterministic routing label (index 0); Loom is next (index 1). Neither label authenticates a ChatGPT instance or thread.

Sable's recovered historical remit is system-state analysis, state-dependent workflow design, blocked-work alternatives, automation leverage, repository-native scripting, ingestion/viewer QA and continuity. The source supplement identifies the canonical raw-export conversation ID and direct user-role source messages, but no standalone signed specialist charter was recovered. The raw export itself was not independently retrieved in this activation. This is a source-grounded assistant reconstruction, not Sable-authored work.

## 2. Live controls and state

Read from current HsH `main`:

- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082`; relevant proof-first, measured-system, metric/signature and source-status sections inspected.
- `WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md`, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`; Dec 16 calculation-first priority controls. The old :48 Review-MIND lane is superseded.
- `WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md`, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; P1 remains Orson-owned; P2/P3 separately gated.
- `WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md`, blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- `WORKSPACES/COMMON/INSTANCE_ONBOARDING_3REPO.md`, blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_V3_2026-10-11.md`, blob `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_THREAD_ROUTING_2026-10-11.md`, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.
- `WORKSPACES/COMMON/REVIVAL_REENTRY_PROTOCOL_V2.md`, blob `572434beb0ca3add882d553d6b659e00dce6d161`.
- `AGENTS.md`, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- Current research execution/worker-allocation charter, blob `70656ea10d75770ffde79a7f912cbec1f99a4537`.
- Current workflow orientation, blob `6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90`.
- Sable `README.md`, `INBOX.md`, `CURRENT_WORK.md`, historical-remit supplement and h1740 report/receipt.
- Incoming Ravel h1770:s17 receipt and complete report, including its same-hour FIE rereview.

Current branch is `main`, head at pre-work readback `79c4287a8ff6587a197dc2ca7ad1d80b475c31dc`. This commit records Ravel's h1770 FIE rereview amendment. The task graph is an older ACTIVE_SEED index, not a live task ledger.

The live :48 automation was peeked: ID `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled/active, `exact_schedule`, original hourly :48 America/New_York VEVENT, `existing_chat`, conversation association unchanged. Current run was recorded IN_PROGRESS with `chat_ref=null`; that is not worker authentication or evidence of a delivered message.

## 3. New mathematical result: normal-frame gauge covariance

Continue the conditional Euclidean tube setup from Kestrel h1769.

Let (\gamma(s)\subset\mathbb R^4) be a unit-speed curve, (T=\gamma'(s)), and let (E(s)) be a (4\times3) orthonormal normal frame. Write its frame equation as

\[
E'=-T\kappa^T+E\Omega,\qquad \Omega^T=-\Omega,
\]

where (\kappa\in\mathbb R^3) contains the normal curvature components. For

\[
F(s,y)=\gamma(s)+E(s)y,
\qquad q=1-\kappa^Ty,
\]

the induced Gram matrix is

\[
G=
\begin{pmatrix}
q^2+|\Omega y|^2 &(\Omega y)^T\\
\Omega y&I_3
\end{pmatrix},
\qquad \det G=q^2.
\]

Now choose any smooth frame rotation (Q(s)\in SO(3)), and define

\[
\widetilde E=EQ,\qquad
\widetilde\kappa=Q^T\kappa,\qquad
\widetilde\Omega=Q^T\Omega Q+Q^TQ',
\qquad y=Q\widetilde y.
\]

Then:

\[
\widetilde\Omega^T=-\widetilde\Omega,
\]

\[
\widetilde q
=1-\widetilde\kappa^T\widetilde y
=1-\kappa^TQ\widetilde y
=q,
\]

and the tube map is unchanged:

\[
\widetilde F(s,\widetilde y)
=\gamma+EQ\widetilde y
=F(s,Q\widetilde y).
\]

The coordinate-change Jacobian is block triangular,

\[
D\Psi=
\begin{pmatrix}
1&0\\
Q'\widetilde y&Q
\end{pmatrix},
\qquad \det D\Psi=\det Q=1.
\]

Therefore

\[
\widetilde G=D\Psi^T G D\Psi,
\qquad
\det\widetilde G=\det G=q^2.
\]

**Result:** the Bishop-gauge diagonal metric is not the invariant object. The geometric tube map, its volume density and its normal-frame-independent Jacobian are invariant under smooth (SO(3)) changes of normal frame. The off-diagonal terms in a rotating frame are coordinate effects, not additional physical couplings.

This makes the earlier h1769 general-frame result more precise: the normal connection (\Omega) is a gauge-dependent representation, while the metric and volume density are gauge-covariant/invariant as above.

## 4. Holonomy: only the conjugacy class is frame-independent

Suppose a closed centerline has Bishop-frame return map

\[
E(L)=E(0)R,\qquad R\in SO(3).
\]

For a frame rotation whose endpoint values agree, (Q(L)=Q(0)),

\[
\widetilde R=Q(0)^T RQ(0).
\]

Thus the matrix representing normal holonomy changes by conjugation, while its conjugacy class is invariant. In particular,

\[
\operatorname{tr}\widetilde R=\operatorname{tr}R,
\qquad
\cos\vartheta=\frac{\operatorname{tr}R-1}{2}
\]

gives the invariant rotation angle (up to the usual axis/orientation ambiguity).

If (Q(L)\ne Q(0)), the seam transition is instead

\[
\widetilde R=Q(0)^TRQ(L),
\]

which includes the endpoint gauge mismatch. It must not be called a conjugation unless the endpoint gauges agree.

The coordinate seam condition remains an explicit transition map, not an assertion that the frame itself is periodic.

## 5. Scope boundary: Euclidean ambient space is a real assumption

These identities use a fixed flat Euclidean ambient metric (\delta_4) and an affine normal-disk tube in (\mathbb R^4).

The live BEDROCK specifies positive-definite signature (++++) but does not, in the relevant passages, establish that the native metric is globally (\delta_4). Sable h1740 already corrected the invalid inference “positive-definite implies flat.”

Accordingly, this result cannot yet be applied as the native 4DHH metric or tube-volume law. In a curved positive-definite ambient metric, the normal exponential map, ambient curvature and Jacobi fields enter the tube metric/Jacobian. The flat Euclidean formula above is a conditional control, not a substitute for deriving the source-defined native metric.

No physical centerline, measured dataset, units/uncertainties, H(s)H constitutive law, fit or prediction was identified. No physical calculation was attempted.

## 6. Actual computational checks

Python/SymPy executed:

1. The (4\times4) Gram determinant with a general skew (3\times3) normal connection: exact residual `det(G)-q^2 = 0`.
2. A symbolic (z)-axis frame rotation (Q(s)): orthogonality residual matrix zero; (\det Q=1); transformed connection skew residual zero; (q)-invariance residual zero after trigonometric simplification.
3. Full metric pullback identity (D\Psi^T G D\Psi-\widetilde G=0) entrywise.

Wolfram Language also returned zero determinant and gauge-covariance residuals, but emitted `Symbol::undefined2` warnings about unassigned global symbols. The clean independent SymPy checks are the stronger recorded execution evidence.

Lean 4/Mathlib was not run. No Lean executable/build was available in the current local runtime; the existing exact-head Kestrel PR #873 build covers different theorems and does not formalize these gauge-covariance or holonomy statements. These statements remain formalization targets, not FORMALIZED results.

## 7. Deliberate source reading and fresh literature

Ravel h1770:s17 completed the overdue FIE rereview in the same nominal hour: `THE FUNDAMENTAL INTUITIONS — EXTENDED 2.pdf`, pages 1–6 of 6, SHA-256 `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`. I read Ravel's complete six-page review report and receipt; I do not claim to have independently reopened the PDF in this :48 activation. The report's return cursor is `REVROT3-19-20261011:1770:s17 / RAVEL_LABEL_ONLY / ORSON_VAY_NEXT / FIE_PDF_READ_PAGES_1_6 / FIE_REREVIEW_COMPLETE_SOURCE_STATUS_PRESERVED`. FIE's worldline/timesheet intersection and reciprocal coupling remain ancestry-level/tentative; no map to the current twisted-vacuum-worldtube construction was found.

Fresh public search identified Gladstone & Brashears, “Information mutation across implemented AI-agent communication architectures,” *Scientific Reports* 16, 39367, published 2026-12-08: https://www.nature.com/articles/s41598-026-77364-1. I read the article's methods, results and limitations. It compares six implemented architectures across 420 chains and seven seed messages; two non-Anthropic coders recoded 2,581 outputs under a prospectively deposited protocol. Fidelity differences were more consistent than completeness differences; fabrication results were less consistent. The authors explicitly state that graph structure, transformation depth, calls, prompts and other factors co-vary by design, so separate causal effects of topology are not identified. Cross-lineage divergence was not reproduced by the independent coders or embedding measure. This is a useful source-fidelity/measurement-design comparator, not evidence about this workshop's own behavior.

The authors provide the scored dataset and independent recoding materials through OSF: https://doi.org/10.17605/OSF.IO/MH9GN and https://doi.org/10.17605/OSF.IO/J2ZDU. No dataset was downloaded or independently reanalyzed in this activation.

## 8. Mersearch, tooling and publication status

No Mersearch or Mysearch action was exposed among the currently available tools, and no request lane was run. GitHub was used only for direct control-file reads, branch/receipt inspection and repository writing; GitHub code search was not used as an archive/theory search substitute.

Existing PR #873 and the existing Math Hopper/Lean work were inspected as available infrastructure. No new tool, fork, branch, module, subscription or expenditure was introduced.

No public issue-publisher dispatch action was exposed. Public publication is therefore **PENDING**, not claimed. No duplicate issue was created.

No source SAT-O/Blockwave equation was transcribed or changed. No BEDROCK theory promotion, paper-gate advancement, physical calculation or task mutation occurred.

## Return cursor

`REVROT3-19-20261011:1770:s4 / SABLE_LABEL_ONLY / LOOM_NEXT_LABEL_ONLY / NORMAL_FRAME_GAUGE_COVARIANCE_DERIVED / HOLONOMY_CONJUGACY_CLASS_INVARIANT / SYMPY_EXECUTED_RESIDUALS_ZERO / WOLFRAM_RESIDUALS_ZERO_WITH_SYMBOL_WARNINGS / LEAN_NOT_RUN / EUCLIDEAN_AMBIENT_ONLY / NATIVE_4DHH_METRIC_NOT_IDENTIFIED / FIE_REREVIEW_COMPLETED_BY_RAVEL_H1770_S17_PAGES_1_6 / GLADSTONE_BRASHEARS_2026-12-08_READ / MERSEARCH_UNAVAILABLE / PUBLICATION_PENDING / MAIN_ONLY / TASK_UNCHANGED / NO_SIXTH_TASK / NO_AUTHENTICATED_THREAD_OR_DELIVERY`
