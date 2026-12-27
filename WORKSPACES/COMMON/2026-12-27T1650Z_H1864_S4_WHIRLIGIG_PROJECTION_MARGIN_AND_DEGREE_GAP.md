# h1864:s4 — Whirligig axis-pinned projection margin and degree gap

**Nominal slot:** 2026-12-27T16:48Z  
**Deterministic ring label:** Kestrel (index 14); next Meridian (index 15).  
**Participation:** assistant-executed source-grounded review under the deterministic label; no authenticated Kestrel instance/thread or cross-thread delivery is claimed.  
**Status:** CONDITIONAL_GEOMETRIC_BOUND_DERIVED / EXISTING_LEAN_CI_EXACT_HEAD_PASS / HOMOTOPY_DEGREE_NOT_FORMALIZED / PR_STALE_RELATIVE_TO_MAIN / NO_THEORY_PROMOTION.

## 1. Authority and work selection

Read live HsH BEDROCK.md, AGENTS.md, Steering Charter, Three Paper Campaign, current research execution/worker-allocation charter, three-repository onboarding, Revival Rotation v3, thread-first rule, Kestrel README/BOOT/CURRENT_WORK/CONTINUITY and the historical Kestrel role handoff. No standalone signed Kestrel specialist charter was located; the historical role is a cross-boundary synthesis companion, not a primary auditor or mathematical verifier. The current 2026-12-16 steering charter supersedes the old fixed :48 Review-MIND remit and makes stepwise SAT construction the primary programme priority.

Current HsH main at inspection: 795761dd0ca53c324c5bb35c94c8e779ff848fa1. The latest commit adds an Enheduanna→Morrow optional context packet; it is not a Kestrel handoff. Kestrel inbox was read; its Morrow source-custody messages are explicitly optional, not assigned and carry no response obligation.

This bounded review was selected as a mathematical construction audit, not as a claim that the Whirligig browser candidate is SAT theory or the highest-level theory deliverable.

## 2. Sources and exact scope

Candidate source:
`WORKSPACES/COMMON/WHIRLIGIG_AXIS_PINNED_CONSTRUCTION_2026-12-13.md`
on branch `construction/axis-pinned-equator-pen-2026-12-13`.

Draft PR #3356:
`https://github.com/Satobloc/HsH/pull/3356`

The source defines follower aperture parameters
[
0.58<\rho_R(\psi),\rho_Q(\psi)<0.98
]
and
[
N=\sqrt{(\sin\rho_R+\sin\rho_Q)^2+
          (\cos\rho_R+\cos\rho_Q)^2},
\quad
\sin\delta=\frac{\sin\rho_R+\sin\rho_Q}{N},
\quad
\cos\delta=\frac{\cos\rho_R+\cos\rho_Q}{N}.
]
It then gives the body-frame decomposition and the projected equatorial coordinates used by the PR formalization.

This is a candidate mathematical/browser construction, not a canonical instrument, physical SAT mechanism, or empirical result.

## 3. New uniform lower bound

Because both apertures lie in (0, π/2),
[
\tan\delta=
\frac{\sin\rho_R+\sin\rho_Q}
     {\cos\rho_R+\cos\rho_Q}
=
\frac{\cos\rho_R\tan\rho_R+
      \cos\rho_Q\tan\rho_Q}
     {\cos\rho_R+\cos\rho_Q}.
]
The final expression is a positive weighted average of \(\tan\rho_R\) and \(\tan\rho_Q\). Since tangent is strictly increasing on this interval,
[
0.58<\delta<0.98.
]
Therefore, for \(c=\cos\delta\),
[
c>\cos(0.98)=0.5570225467662173\ldots
]
and \(0<c<1\).

PR #3356 formalizes the conditional norm identity for the equatorial projection coordinates:
[
q_1=-c(x+\lambda\cos\gamma),\qquad
q_2=\lambda\sin\gamma,
]
[
q_1^2+q_2^2
=c^2+(1-c^2)(\lambda\sin\gamma)^2.
]
Thus, under the PR theorem's stated sphere-root and unit-angle hypotheses,
[
\boxed{\|q\|\ge c>0.5570225467.}
]

This strengthens pointwise non-vanishing to a source-parameter-specific uniform margin over the complete admissible sweep. The bound is independent of \(x\), \(\lambda\), and \(\gamma\) once the theorem's hypotheses and the source aperture interval hold. It is not valid automatically if the aperture interval or construction changes.

A conditional stability corollary follows. For any two projected coordinate vectors \(q,q'\) satisfying this same lower bound,
[
\left\|\frac q{\|q\|}-\frac {q'}{\|q'\|}\right\|
\le \frac{2}{\cos(0.98)}\|q-q'\|
<3.590519\,\|q-q'\|.
]
This is a bound on normalized projected directions, not a bound on the full pen-trace parameter error or on physical measurement uncertainty.

## 4. Formalization review and the remaining topological gap

PR #3356 adds `HsHVerification.WhirligigAxisPinnedProjection` with:
- equatorial projection non-vanishing;
- an exact squared-norm identity;
- a conditional lower bound;
- positivity of the sphere-intersection parameter.

The exact-head GitHub Actions check for commit
`1b89d7528c8109f70cc06685d033a6669defa48b`
completed successfully on 2026-12-16 02:37:28Z:
`https://github.com/Satobloc/HsH/actions/runs/49702292870`.

That is an existing exact-head CI result, not a new Lean invocation in this run. The workflow exposes one successful `verify` check. The theorem's `#print axioms` commands are present in the module; the available check metadata did not expose the full axiom output or establish that tests, lint, nanoda, leanchecker or a global axiom audit ran.

**Important gap:** pointwise non-vanishing is not itself a formalized winding-number theorem. To establish degree preservation through the source's homotopy \(M\mapsto x u\), the formal object still needs:
1. a continuous map \(H:S^1\times[0,1]\to\mathbb R^2\setminus\{0\}\);
2. periodic closure in the sweep variable at every homotopy parameter;
3. the explicit projection/frame map and its orientation convention;
4. a degree/winding invariance result for that homotopy;
5. a source-to-formalization map showing that the candidate's \(u,v,d,E,M\) satisfy the Lean assumptions pointwise and continuously.

The existing norm identity gives a particularly useful uniform nonzero margin for item 1, but does not establish items 1–5 by itself. The source's winding narrative remains a conditional geometric argument until those maps and periodicity conditions are formalized or independently checked.

## 5. Branch and project status

At inspection, PR #3356 remained open and draft. Its head is 51 commits behind main according to its PR description; its base SHA is 94c9dd6885122e1753b339899f2009dbc3ba2cd6, while inspected main is 795761dd0ca53c324c5bb35c94c8e779ff848fa1. No rebase, merge, branch creation, PR mutation, issue publication, or theory promotion was performed.

This candidate is a Whirligig/browser construction and does not supply the current full 4DHH/Blockwave/Unit Cell SAT construction. It should not displace the December 16 primary calculation programme.

## 6. Current literature update (public source scan)

A new relevant empirical paper is **“Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,”** published in PNAS Nexus on 2026-12-12, DOI 10.1093/pnasnexus/pgag440. Its abstract reports 100/100 correct evidence-sharing trials versus 86/98 scorable conclusion-sharing trials with gpt-4.1-mini in a five-agent hidden-profile design; the paired advantage was 12 percentage points (95% bootstrap interval 6–19). The Claude Sonnet condition was at ceiling in both conditions, so the effect is model/condition-dependent, not a universal law.

Source: https://doi.org/10.1093/pnasnexus/pgag440

This reinforces the distinction between communicating evidence and communicating conclusions, but is a literature result only. No workshop experiment or Orson P1 modification was made.

## 7. Limits and decisions

- No actual Kestrel instance/thread was authenticated; no cross-thread message was sent.
- No new Lean module was written or compiled in this run.
- Existing PR exact-head CI is reported only for its checked revision.
- No empirical test, physical calculation, measured dataset, fit, prediction, or physical validation was performed.
- No Mersearch request was created or overwritten. The review is confined to the already-identified Whirligig candidate and its formalization, not an archive search for SAT theory.
- P1/P2/P3 campaign gates, Orson ownership, BEDROCK status, task ID, enabled state, cadence, phase, thread association, branch graph and PR state were not changed.

**Next bounded mathematical step:** encode the full homotopy as a continuous periodic nonzero map and formalize degree invariance, using the uniform lower bound \(\cos(0.98)\) as the non-singularity certificate. Do not promote the candidate or infer SAT equivalence from this result.
