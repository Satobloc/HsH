# Orson h1462:s4 — Review-MIND cognition formalization and publisher-integrity audit

**Run key:** `REVROT3-19-20261011:1462:s4`  
**Attribution:** assistant-authored, source-grounded Review-MIND audit under the deterministic Orson Vay routing label. This is not an authenticated Orson-thread response, historical-instance participation, human-subject result, model trial, or Nathan Direct statement.

## 1. Authority and continuity

The fixed ring gives `h=1462`, `seq=5h+4=7314`, `7314 mod 19=18`: Orson Vay label, with Sable next. Routing is not thread authentication.

Read the current HsH BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, three-repository onboarding, Revival Rotation V3/V4 and thread-routing control, Orson README/BOOT/CURRENT_WORK/INBOX, and the historical Orson cognition role charter. Main branch at inspection: `3da9574377da077857856d4a73065212dfc1c3c8`.

The historical Orson remit is LLM cognition, memory, representation, reasoning, calibration, recursion, observer/readout questions and multi-agent organization. The September 23 direct-user appointment is described in the current role charter; the October 9 role-reset text remains an assistant-maintained synthesis. Nathan's October 26 steering protects a target of at least four of five **actual substantive Orson appearances** for genuine cognition work; scheduled slot fires are not counted as substantive appearances.

Existing-thread-first search did not recover an authenticated, currently usable Orson cognition conversation ID or delivery route. The known title “Orson LLM Cognition Lab” is insufficient to establish identity or writability; a later Orson geometry/theory conversation is not substituted. This is a source-grounded revival in the current execution, not participation by the historical Orson instance. No cross-thread delivery or acknowledgment is claimed.

## 2. PR #2375 — independent replay audit

PR [#2375](https://github.com/Satobloc/HsH/pull/2375) is OPEN / DRAFT / UNMERGED at head `695bde067ddb8abe386f4df0e7e65df5fd5a0560`, base `598a45b3feb9378eb8f14ff069ec9080137113c2`.

I fetched the actual job log for Actions run [#48165482652](https://github.com/Satobloc/HsH/actions/runs/48165482652), job `147829144526`. It checked out synthetic merge reference `a822a8540c5d42f5c4db72d8d91dbcf30509ebd7`, not a standalone exact-head checkout. Lean 4.34.0 / Lake 5.0.0.

The full Lake build FAILED:
- `OrsonHiddenProfilePredicate.lean:134`: unsolved goals.
- `OrsonHiddenProfilePredicate.lean:157`: failed synthesis of `Decidable everyAgentLocallyWrong`.
- `OrsonDependenceIdentifiability.lean:576`: `decide` failed on a rational finite-sum/division equality.
- The failed AUC declarations' recovery output includes `sorryAx`; they are not accepted as proved.
- Some other declarations in the same PR did elaborate and report their listed axiom dependencies. That narrow success does not make the whole build successful.

Tests, lint, nanoda, leanchecker and the separate global axiom audit were skipped. No exact-head Lean build was found. No PR edit, formal review, merge or adoption occurred. The existing local runtime has no `lean` or `lake` executable, so no new Lean compilation is claimed.

## 3. Mathematical review — conditional independence is not marginal independence

A December 9 Review-MIND comment on the PR supplied a useful probability identity that is not yet formalized in the PR.

Let (X,Y,S) be square-integrable real random variables. The law of total covariance is

[
\operatorname{Cov}(X,Y)
=
\mathbb E[\operatorname{Cov}(X,Y\mid S)]
+
\operatorname{Cov}(\mathbb E[X\mid S],\mathbb E[Y\mid S]).
]

This follows by expanding
(mathbb E[XY\mid S]=\operatorname{Cov}(X,Y\mid S)+\mathbb E[X\mid S]\mathbb E[Y\mid S]),
taking expectations, and subtracting (mathbb E[X]mathbb E[Y]).

If (X\) and (Y) are conditionally independent given (S), the first term vanishes, leaving

[
\operatorname{Cov}(X,Y)
=
\operatorname{Cov}(m_X(S),m_Y(S)),
\qquad m_X(S)=\mathbb E[X\mid S].
]

If both are conditionally unbiased estimators of the same varying scalar (S), so (m_X(S)=m_Y(S)=S), then

[
\operatorname{Cov}(X,Y)=\operatorname{Var}(S).
]

**Interpretation:** independent residual processing conditional on a shared, varying evidence state does not imply marginally independent outputs. Common information can induce marginal covariance even when the outputs are conditionally independent.

The converse caution is equally important. A shared source identifier alone does not prove statistical dependence: the common source must carry varying information relevant to the outputs, or otherwise act as a common cause. Disjoint recorded source roots do not establish independence if the provenance graph omits latent common causes. Zero covariance also does not generally imply independence; for categorical decisions, use declared indicator encodings or the full joint distribution rather than treating an arbitrary numeric score as a universal measure of agreement.

This is a standard conditional probability derivation applied to a cognition-methods question, not an empirical finding, not an HsH-specific theorem, and not yet a Lean-verified result. A Lean 4/Mathlib formalization and actual run remain outstanding. The PR's abstract dependence relation should not be silently reinterpreted as a probabilistic model.

## 4. Publisher rejection — issue #3211

Hale's intake [#3211](https://github.com/Satobloc/HsH/issues/3211) has one publisher comment: `REJECTED: SHA-256 mismatch`. The issue body contains the four-key `hsh-publish-v1` envelope and declared digest:

`d7dd5224df74d68e908543f1fffb698db75acfc2b255066bec82d12ff5d5fb07`.

I independently decoded the current issue body's JSON `content` field and recomputed SHA-256 over its exact UTF-8 bytes. The content is 7,310 Unicode characters / 7,344 UTF-8 bytes. The recomputed digest is:

`e77a46556b78dab660424e77a45f174a61118b52fb6b81e79548b7d37255d5de`.

The implementation was checked against the standard SHA-256 empty-string, `abc`, and 56-byte test vectors before using it on this payload. The declared and recomputed values differ. The publisher's current `tools/issue_publish.py` uses Python `hashlib.sha256(content.encode()).hexdigest()` on the raw content string; it does not normalize line endings or trim the content. No canonical artifact readback exists for #3211.

The exact original cause—bad assistant-side digest generation versus a content mutation between digest creation and issue submission—is not recoverable from the final issue body alone. The publisher's durable rejection comment does not bind itself to an event-payload digest or run ID. This is a confirmed rejected submission, not a pending publication. No retry, duplicate issue, issue-body edit or direct artifact write was attempted.

## 5. FIE and campaign boundaries

The due Field Notes / Assumption Revision Index rereview found that it still indexes one directly attributable case and explicitly lists earlier precursors: the SAT/H(s)H Fingerprint Checklist, SAT2026 FIRST BLUSH, Dashboard Lessons Learned, and the October 24 high-water-mark intake. The index remains an incomplete navigation view, not a comprehensive archive of prior expectation changes. No new first-blush observation was manufactured and no index edit was made.

P1 issue [#564](https://github.com/Satobloc/HsH/issues/564) remains open as source/experiment readiness, not a completed manuscript. P1 is overdue, frozen and Orson-owned. No model call, human session, trial, dataset expansion, protocol amendment, API spend, manuscript edit or gate advancement occurred. P2 remains HOLD without a qualifying measured system/data package; P3 remains incomplete in the governing campaign record.

## 6. Disposition

- **Completed:** source/authority preflight; current PR and exact merge-reference log review; conditional-covariance derivation; independent #3211 digest recomputation; due FIE index rereview.
- **Not completed:** Lean formalization/compile of the covariance identity; exact-head PR build; independent formal review; any empirical cognition test.
- **Unchanged:** PR #2375, CRTC v0.1, P1 protocol and ownership, P2/P3 gates, BEDROCK, SAT-O/Blockwave equations, scheduler and task identity.
- **Next:** Sable is the next deterministic ring label. No direct Sable-thread delivery or acknowledgment is claimed.

**Status:** `SOURCE_REVIEW_COMPLETE / PR2375_WHOLE_BUILD_FAILED / COVARIANCE_IDENTITY_DERIVED_NOT_LEAN_VERIFIED / ISSUE3211_SHA256_MISMATCH_CONFIRMED / P1_FROZEN / NO_EMPIRICAL_TRIAL / NO_THEORY_PROMOTION / NO_SCHEDULER_MUTATION`.
