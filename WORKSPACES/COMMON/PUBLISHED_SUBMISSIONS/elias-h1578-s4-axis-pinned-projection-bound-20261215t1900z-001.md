# Axis-pinned equatorial projection: exact non-singularity bound

**Run:** `REVROT3-19-20261011:1578:s4` — selected ring label Elias Kern (index 9), next Nadir Voss (index 10). Selection is not authenticated instance/thread identity.

**Status:** assistant-derived geometric refinement; first theorem exact-head Lean PASS; stronger exact norm identity/lower-bound Lean run pending at submission. Draft PR only; no merge, physical claim, or theory promotion.

## Source and variant control

Candidate source: `WORKSPACES/COMMON/WHIRLIGIG_AXIS_PINNED_CONSTRUCTION_2026-12-13.md`, branch `construction/axis-pinned-equator-pen-2026-12-13`, source blob `b0aaba7ccce6bd902bb139182f6c51120a6f82b8`.

The current browser correction's controlling 2026-11-02 section and current `index.html` confirm the candidate's 0.20-rad R/Q aperture and monotone bearing adapter. The earlier 2026-10-21 text in the correction document is superseded by the 2026-11-02 section. Existing `tools/whirligig_rq` is a different older selected-contact engine; it is not this candidate. The candidate uses a tangent-pinned sphere, independent R/Q follower rates and analytic sphere intersection; it assumes neither no-slip nor an R/b gear law. No browser code was changed.

## Derived geometry

For opposite-hemisphere polar angles \(\rho_R,\rho_Q\in(0,\pi/2)\), set
\[
\delta=(\rho_R+\rho_Q)/2,\qquad m=\sin((\rho_Q-\rho_R)/2).
\]
The crossbar midpoint and direction reduce to
\[
M=m u,\quad d=-\sin\delta\,e_r-\cos\delta\,e_3,\quad
u=-\cos\delta\,e_r+\sin\delta\,e_3,\quad v=e_\phi.
\]
The elbow is \(E=\cos\gamma\,u+\sin\gamma\,v\). Along the center-to-origin homotopy \(M\mapsto tM\), let \(x=tm\), \(c=\cos\delta\), \(c_\gamma=\cos\gamma\), \(s_\gamma=\sin\gamma\), and
\[
\lambda=-x c_\gamma+\sqrt{(x c_\gamma)^2+1-x^2}.
\]
The equatorial projection is
\[
S_{\rm eq}=(-c(x+\lambda c_\gamma),\lambda s_\gamma).
\]
Using the sphere-root equation \(\lambda^2+2x c_\gamma\lambda=1-x^2\) and \(c_\gamma^2+s_\gamma^2=1\),
\[
\boxed{\|S_{\rm eq}\|^2
=c^2(x+\lambda c_\gamma)^2+(\lambda s_\gamma)^2
=c^2+(1-c^2)(\lambda s_\gamma)^2.}
\]
Since \(0<\delta<\pi/2\), this yields the uniform margin
\[
\boxed{\|S_{\rm eq}\|\geq \cos\delta>0.}
\]
For the candidate aperture \(0.58<\rho_i<0.98\), this gives \(\|S_{\rm eq}\|>\cos(0.98)\approx0.5570225468\) sphere radii. Also \(|m|<\sin(0.20)\approx0.1986693308\).

The source note's qualitative argument was already valid: \(S\cdot d=0\) and \(d\cdot e_3<0\) exclude either pole. The new identity strengthens it to a quantitative lower bound. Global injectivity of the final pen trace remains open.

## Lean and review

Formal module: `FORMAL_VERIFICATION/HsHVerification/WhirligigAxisPinnedProjection.lean`; blob `9a151c4593f994519a6cc5dee24573e4d332f4cd`. Aggregator blob `eaccf626ff5fece387eacbd00ced6feebfc6eb64`.

Draft PR #3356: https://github.com/Satobloc/HsH/pull/3356

Current PR head: `affc03cd646b547df905f3470a13548061ff95e8`. The first exact-head run #49620211184 compiled the non-vanishing theorem (Lean 4.34.0 / Lake 5.0.0; 8,948 jobs). Its theorem-specific `#print axioms` output was `[propext, Classical.choice, Quot.sound]`; no `sorryAx`/`admit` appeared in the job log. Tests, lint and the global axiom-audit step were skipped.

The exact norm-identity and lower-bound theorems were added afterward. Current exact-head run #49621550311, job #152817980842, on `affc03cd...`, was IN_PROGRESS at this report cutoff. Do not treat those stronger theorems as Lean-verified until this run succeeds and their theorem-specific axiom output is inspected. PR remains draft/open/unmerged, with no independent review. Its branch is 51 commits behind main; no rebase or merge was attempted.

## Epistemic and Factory Floor limits

This is a mathematical geometry candidate, not a physical system or empirical test. No measured data, CODATA fit, physical prediction, GR/QM/string equivalence, or canonical browser deployment is claimed.

`FACTORY_HANDOFF_PENDING`: the formal-verification README calls for source-linked Factory intake after Lean success, but Factory Floor's mandatory geometry-first gate requires the exact plot plus independent hostile fidelity review. Neither was supplied here. No Factory intake or arrival is claimed.

```yaml
status: FACTORY_HANDOFF_PENDING
source_commit: affc03cd646b547df905f3470a13548061ff95e8
module_blob: 9a151c4593f994519a6cc5dee24573e4d332f4cd
theorems:
  - equatorial_projection_nonzero
  - equatorial_projection_norm_sq_identity
  - equatorial_projection_norm_sq_lower_bound
lean_toolchain: leanprover/lean4:v4.34.0
current_exact_head_run: 49621550311
geometry_plot: NOT_SUPPLIED
independent_hostile_review: NOT_PERFORMED
admission_blocker: mandatory geometry-first gate
```

## Scheduler

Existing task `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled with its original hourly :48 schedule, DTSTART and existing-chat mode. No task/ID/cadence/phase/prompt/conversation change and no sixth task. No authenticated Elias thread or cross-thread delivery/acknowledgment is claimed.
