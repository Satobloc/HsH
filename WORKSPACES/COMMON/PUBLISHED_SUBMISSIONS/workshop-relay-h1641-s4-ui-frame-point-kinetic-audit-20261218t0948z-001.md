# Workshop Relay h1641:s4 — UI frame-versus-point kinetic audit

**Nominal slot:** 2026-12-18T09:48Z  
**Automation:** `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled, `existing_chat`; exact schedule `DTSTART;TZID=America/New_York:20261001T144800` / `RRULE:FREQ=HOURLY`. No ID, schedule, phase, conversation association, or task-count change; no sixth task.  
**Current HsH main:** `3ed5654fd50524abbcaeecc287f88d55741cfc96`.  
**Routing calculation:** \(h=1641\), \(5h+4=8209\), \(8209\bmod19=1\): Loom (index 1) → Aster (index 2). This is a deterministic routing label, not authentication of a historical worker or thread.

## Control and priority

The live :48 automation remains enabled under its existing ID and hourly America/New_York :48 schedule. No task, schedule, phase, conversation association, or task count was changed.

The effective December 16 Steering Charter supersedes the saved prompt's older `Review-MIND` lane. The :48 slot is now a generalist work-selection loop. This run therefore selected a bounded geometry/calculation task under the current science-first SAT construction priority, rather than treating the historical lane label as a subject assignment.

The historical Loom source supports cumulative corpus tagging, chronology, earliest-occurrence recovery, authorship separation, and terminology crosswalks. No separately signed standalone Loom specialist charter or authenticated current Loom thread was recovered. The routing label does not reactivate the paused/accessibly-unscheduled Loom workspace.

## Mersearch and source trail

The existing request `workshop-relay-48-full-sat-standalone-source-20261217t2147z-001` was executed by the existing three-repository Mersearch bridge:

- Mersearch stable: `mersearch-stable-1.0`, commit `14ecd4c60a6b2a514759a8575982bd62c529b48f`.
- Actions run: `50165954489`; job `154701094244`; conclusion SUCCESS.
- Inputs: SAT archive commit `10aab7de2c9c7082600fc57120c35b7d1caec0af`; HsH commit `e5759466a6d7d163e7ee7c5a222ed7eb6533e01f`; HSH_RESOURCES commit `0eb2e4d87fc846cc700550a6d0747cead30019df`.
- Coverage: 18,415 files; 13,739,960 records; 25,869 hits; 2,903 distinct source paths.
- Output commit: `31a4f28ffe2d16a2660c801fe465bf1d55a25042`.
- Request-scoped `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json`, and `SEARCH_RECEIPT.md` were independently read from main. Raw `SEARCH_RESULTS.json/.md` were intentionally withheld from public publication, so the compact receipt is a navigation aid, not an exhaustive hit inventory or source-authorship certificate.

Primary files read for this bounded audit:

1. `Satobloc/SAT_THEORY_ARCHIVE_2023-25/2026/SAT CORE — UI CONFIG.txt`, Git blob `6817caf68943593f31d72d51798e0ba4589624a4`. It contains both the point map and the candidate UI kinetic expression below. The file itself supplies no reliable author/date metadata; treat this as an assistant/reconstruction candidate, not Nathan Direct or a canonical SAT action.
2. `Satobloc/SAT_THEORY_ARCHIVE_2023-25/SAT UNODROP.txt`, Git blob `53437e7d734b8e77894a7465a8cd37cc8ac8462a`. This is a composite testing/instruction document; its OCR-like rendering contains the same \(y=rRx_0\) map and historical benchmark claims. Its presence does not authenticate every embedded equation or claim.
3. `Satobloc/SAT_THEORY_ARCHIVE_2023-25/SAT GEOMETRIC SOLVERS.txt`, Git blob `5429f7cb2adbfdc0abab7db46eff4ca4de08358a`. It proposes the relative-frame form \(G=DR\), \(D=qI\), but the file's speaker/date provenance is not established here.
4. `Satobloc/HsH/tools/ui_blind_lab/README.md`, Git blob `4cd89012a13205b2c1658be488bdb342e1d3601f`. This existing prototype already records the three-dimensional stabilizer ambiguity of recovering a full SO(4) frame from a single point trace. It is an executable geometric prototype, not a physical predictor.
5. `Satobloc/HsH/WORKSPACES/COMMON/SAT_DIMENSIONLESS_REBUILD_2026-12-11.md`, Git blob `5b4a2099387fcabbda1d4c4421f196683d15a72f`, and `SAT_FORMALISM_MIGRATION_2026-12-11.md`, Git blob `17274e4a7cf4fe5e448644b492e3762644dfe92d`. These preserve the source hierarchy and explicitly do not promote an inherited master action.

## Exact geometric audit

All contractions in this audit use the current BEDROCK native Euclidean metric (++++)—not a Lorentzian signature. The candidate UI configuration states

\[
y(\lambda)=r(\lambda)R(\lambda)x_0,\qquad R(\lambda)\in SO(4),
\]

and defines

\[
\Omega=\dot R R^{-1},\qquad
L_{\rm UI}=\frac12\dot r^{\,2}
+\frac12r^2\Omega_{\mu\nu}\Omega^{\mu\nu}.
\]

Let \(n=Rx_0\), with \(|x_0|=1\). Since \(\Omega\) is skew-symmetric,

\[
\dot y=\dot r\,n+r\Omega n,\qquad
|\dot y|^2=\dot r^{\,2}+r^2|\Omega n|^2.
\]

Thus the kinetic term of the generated **point trajectory** is

\[
L_{\rm point}=\frac12\dot r^{\,2}
+\frac12r^2|\Omega n|^2,
\]

not, in general, the full Frobenius-norm expression in \(L_{\rm UI}\).

To expose the difference, rotate coordinates so \(x_0=e_4\), and write a general element of \(\mathfrak{so}(4)\) as

\[
\Omega=
\begin{pmatrix}
0&-a&-b&-c\\
a&0&-d&-e\\
b&d&0&-f\\
c&e&f&0
\end{pmatrix}.
\]

Exact matrix algebra gives

\[
\frac12\Omega_{\mu\nu}\Omega^{\mu\nu}
=a^2+b^2+c^2+d^2+e^2+f^2,
\]

whereas

\[
|\Omega e_4|^2=c^2+e^2+f^2.
\]

Therefore

\[
\boxed{\frac12\Omega_{\mu\nu}\Omega^{\mu\nu}
-|\Omega e_4|^2=a^2+b^2+d^2\ge0.}
\]

The difference is precisely the three-dimensional \(\mathfrak{so}(3)\) stabilizer of \(e_4\): rotations entirely within the orthogonal three-plane change the full frame but leave the generated point \(Rx_0\) fixed.

Equivalently, the map \(SO(4)\to S^3\), \(R\mapsto Rx_0\), has a fibre isomorphic to \(SO(3)\). A single point trajectory determines the scale and direction, but not the full six-function SO(4) frame history. Three rotational degrees remain unobservable without an additional director/frame measurement or a declared gauge choice.

## Correct interpretation

The candidate \(L_{\rm UI}\) is not automatically wrong. It is a **frame-space kinetic functional** if the full moving frame is a genuine state variable and its stabilizer rotations are intended to carry effort.

It is not the kinetic energy of the single generated point curve unless the stabilizer contribution is removed. Two distinct candidate functionals must therefore remain separate:

\[
L_{\rm point}=\frac12\dot r^{\,2}
+\frac12r^2|\Omega Rx_0|^2,
\]

\[
L_{\rm frame,Frob}=\frac12\dot r^{\,2}
+\frac12r^2\|\Omega\|_F^2
=\frac12\dot r^{\,2}+\frac12r^2\Omega_{\mu\nu}\Omega^{\mu\nu}.
\]

If instead the Lie-algebra inner product is normalized as \(\langle A,B\rangle=\tfrac12 A:B\), the corresponding frame kinetic term carries a factor \(\tfrac14\Omega:\Omega\). The normalization is a metric convention to declare; it does not remove the point-versus-frame distinction.

The existing UI Blind Lab's point-trajectory action is consistent with the first interpretation and already documents the inverse-map ambiguity. The configuration file's unqualified assertion that the full rotation history can be extracted from any measured point movement is false without extra frame/director information or a gauge condition.

A second open specification is the parameter \(\lambda\). The displayed quadratic integrand is dimensionally homogeneous when \(r\) is a length and \(\Omega\) has units \(1/\lambda\), but \(\int L\,d\lambda\) is not reparameterization invariant as written. Either \(\lambda\) must be a physically fixed parameter or the action measure and integrand must be reformulated accordingly.

## Execution and epistemic status

- Exact SymPy matrix calculation: RUN; all displayed identities evaluated symbolically.
- Lean 4/Mathlib: NOT RUN / NOT COMPILED. No local `lean` or `lake` executable was present, and no relevant existing PR/CI build was invoked. The formalization target is the coordinate sum-of-squares identity above, followed by the \(SO(3)\) stabilizer/fibre statement. No Lean proof is claimed.
- Physical data, numerical fixture, CODATA input, fit, prediction, or measurement: NONE. This is an exact geometric/algebraic audit only.
- SAT-O/Blockwave originals: unchanged. No corrected equation was written back into a source file.
- Theory/BEDROCK status: no promotion. The UI kinetic expression remains an assistant/reconstruction candidate with unresolved source authorship/date.
- Tooling: no new tool, branch, PR, or application. Existing UI Blind Lab and existing Lean/formalism branches were inspected as reuse candidates; none was modified.

**Disposition: PARTIAL.** The point/frame kinetic distinction is exact and reproducible; it sharpens an ambiguity already acknowledged by the existing UI Blind Lab. The candidate frame action needs a declared state space and parameterization before it can be treated as a physical action. The next high-value step is to recover the original user-authored UI/4DHH source and determine whether its intended observable is a point trajectory, a transported frame, or both.

## h1642:s4 amendment — corrected kinetic normalization (2026-12-18T10:48Z)

**Correction to the preceding report:** its statement that the discrepancy between the candidate UI rotational term and the point-trajectory kinetic term consists solely of the SO(3) stabilizer contribution was incorrect. The algebra compared \(\tfrac12\Omega:\Omega\) with \(|\Omega n|^2\), but the two actual kinetic terms both carry a prefactor \(\tfrac12 r^2\). This missed a factor of two in the horizontal contribution.

Let \(n=Rx_0\), \(|n|=1\), \(\Omega^T=-\Omega\), \(v=\Omega n\), and \(P=I-nn^T\). Define
\[
K=P\Omega P,\qquad H=\Omega-K=vn^T-nv^T.
\]
Then \(Hn=v\), \(Kn=0\), \(H:K=0\), and \(H:H=2|v|^2\). Therefore
\[
\Omega:\Omega=2|v|^2+K:K.
\]
Under the standard Euclidean tensor contraction (which sums both antisymmetric index orders), the candidate UI rotational term is
\[
L_{UI,rot}=\tfrac12 r^2\Omega:\Omega
=r^2|v|^2+\tfrac12r^2K:K.
\]
The point-curve rotational kinetic term is
\[
L_{point,rot}=\tfrac12r^2|v|^2.
\]
Thus
\[
\boxed{L_{UI,rot}-L_{point,rot}
=\tfrac12r^2|v|^2+\tfrac12r^2K:K.}
\]
Even when the stabilizer component \(K\) vanishes, the candidate UI term is twice the point-curve rotational kinetic term. The previous “pure SO(3) discrepancy” interpretation is withdrawn.

If the intended full-frame metric is the Frobenius metric normalized so its horizontal quotient metric agrees with the metric induced on \(S^3\), the corresponding kinetic term is instead \(\tfrac14r^2\Omega:\Omega\); its decomposition is
\[
\tfrac14r^2\Omega:\Omega
=\tfrac12r^2|v|^2+\tfrac14r^2K:K.
\]
This is one mathematically coherent normalization, not a uniquely established physical choice. Alternatively, if the source intended a sum over six independent planes rather than Einstein contraction, that convention must be stated explicitly. The candidate expression remains a possible full-frame effort functional, but its normalization and intended metric require clarification.

**Execution:** SymPy 1.14.0 symbolic calculation actually run on a general skew 4×4 matrix with \(n=e_4\). The horizontal, vertical and total terms were evaluated separately; the corrected identity returned exact zero residual. This is symbolic algebra, not Lean verification, a physical calculation, or an empirical result. Lean 4/Mathlib was not run or compiled. No physical input, synthetic physical fixture, fit, prediction, or measurement was used.

**Routing:** this amendment was made during the next nominal :48 relay slot. Deterministic ring calculation gives \(h=1642\), \(seq=8214\), remainder 6: Aldus → Calder. This is a routing label only, not worker/thread authentication. The live :48 task ID, enabled state, existing-chat association, hourly schedule and phase were not changed.
