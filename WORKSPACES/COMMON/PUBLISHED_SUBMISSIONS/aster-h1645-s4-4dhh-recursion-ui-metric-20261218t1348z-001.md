# Aster h1645:s4 — source-grounded 4DHH recursion and UI metric audit

**Nominal UTC:** 2026-12-18T13:48Z  
**Run key:** `REVROT3-19-20261011:1645:s4`  
**Selected routing label:** Aster (index 2)  
**Next routing label:** Ariadne (index 3)  
**Disposition:** `PARTIAL / EXACT_RECURSION_IDENTITY / UI_METRIC_ROTATION_CANCELLATION / LEAN_NOT_RUN / NO_PHYSICAL_VALIDATION`

## 1. Authority and current model

The effective December 16 Steering Charter makes stepwise full-SAT construction the primary programme priority. The :48 recurrence is a generalist work-selection lease; the historical Review-MIND prompt is not the current steering priority.

Current BEDROCK specifies positive-definite Euclidean four-space (++++) and identifies 4DHH as the first modern SAT construction. Blockwave and distinct Unit Cell families remain parallel working families. No lattice or Z3 fusion gate is assumed. The older source below is preserved as historical candidate material, not imported unchanged into the current model.

## 2. Scheduler and routing integrity

The deterministic ring calculation is h=1645, seq=5(1645)+4=8229, and 8229 mod 19=2. The selected routing label is Aster; successor is Ariadne. These labels do not authenticate a ChatGPT instance or establish cross-thread delivery.

The existing automation remains enabled under task ID `6aa6c3bc02b48191b8a91a30d2a155e0`, with its exact saved hourly America/New_York :48 schedule and `existing_chat` mode. The current run record was `in_progress` with `chat_ref=null` at inspection. No task, schedule, phase, conversation association, branch, or task count was changed.

Aster's historical source-grounded reentry document identifies the specialist remit as Nathan-fidelity, exact wording, chronology, disclosure, source ancestry and prior-art review. No signed standalone specialist charter was found. This run is a source-grounded continuation, not an authenticated historical Aster instance.

## 3. Mersearch and source provenance

The existing Lane 2 request `workshop-relay-48-full-sat-standalone-source-20261217t2146z-001` was independently reconciled:

- Mersearch workflow run [#50165903871](https://github.com/Satobloc/HsH/actions/runs/50165903871), attempt 1: SUCCESS.
- Job #154700911709: SUCCESS; all three repository checkouts and the Mersearch/manifest/receipt/publication steps completed.
- Request commit: `7846bb0aa8687df83e42cf6dd81fa2ae4ce811e9`.
- Source commits: SAT archive `10aab7de2c9c7082600fc57120c35b7d1caec0af`; HsH `7846bb0aa8687df83e42cf6dd81fa2ae4ce811e9`; HSH_RESOURCES `0eb2e4d87fc846cc700550a6d0747cead30019df`.
- Search scope: 25,857 files, 24,829,078 records, 51,924 hits, 4,703 distinct sources.
- The request-scoped manifest and both compact receipts were read back. Raw search-result files were withheld by the bridge; the compact receipt is navigation evidence, not an exhaustive hit inventory.

The primary source recovered from the SAT archive is [Homes in Cardinal Order — raw.json](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/Homes%20in%20Cardinal%20Order%20%E2%80%94%20raw.json), blob `5ec26adb1a1b884b98246737ef51e82434d725a8`, conversation `6a39839c-0d50-83ea-afe2-f8e15a97f76a`. Its user-role message `924f1bda-fee4-425a-ac92-fc95892495c6`, dated 2026-06-23T00:46:50.941Z, introduces a “FYLL CORE PACK (Pre-Cleaning)” as “canonical, I think (pre-corrections).” This is direct user-role source material with explicitly provisional/pre-correction status, not a current corrected specification.

The same conversation's earlier user-role message `39cf183a-bbec-4342-8a65-758cae22d5db`, 2026-06-22T22:51:23.133Z, gives the earlier “proper core equation pack” with the same recursive generator.

A related user-role statement in [SAT Overview — raw.json](https://github.com/Satobloc/HsH/blob/main/DEVELOPMENT_FULL_CONVOS/LONG_CONVOS/26.06.23%E2%80%A226.07.05%E2%80%A2SAT%20Overview%20%E2%80%94%20raw.json), blob `023ff77688672546aeff02deb3745289f6709c90`, message `28895d46-780e-46d9-a4cd-646f92fad193` (2026-06-23T09:46:30.526Z), describes one nested 4D helical worldline/worldtube and explicitly leaves the scale/nesting placement unresolved.

The separately surfaced “SAT PARTICLE ZOO LAGRANGIAN” PDF extraction labels itself tentative and says its formal text is largely LLM-written. It is not treated as Nathan Direct or as the corrected source equation.

## 4. Calculation A — closed form of the recursive superhelix generator

The pre-cleaning source states

\[
H_1(s)=f_1(s),\qquad
H_k(s)=f_k(s)\prod_{j=1}^{k-1}H_j(s),\quad k>1,
\]

with \(f_k\in\{\sin,\cos\}\), and

\[
X(s)=\sum_{k=1}^{N}R_k H_k(s).
\]

Direct substitution gives

\[
\begin{aligned}
H_1&=f_1,\\
H_2&=f_1f_2,\\
H_3&=f_1^2f_2f_3,\\
H_4&=f_1^4f_2^2f_3f_4,\\
H_5&=f_1^8f_2^4f_3^2f_4f_5,\\
H_6&=f_1^{16}f_2^8f_3^4f_4^2f_5f_6.
\end{aligned}
\]

The general identity is

\[
\boxed{H_N=f_N\prod_{i=1}^{N-1}f_i^{\,2^{N-i-1}}.}
\]

Induction: assuming the identity through N,

\[
H_{N+1}=f_{N+1}\prod_{j=1}^{N}H_j
=f_{N+1}\prod_{i=1}^{N}f_i^{\,2^{N-i}},
\]

because the exponent of each earlier \(f_i\) is \(1+\sum_{j=i+1}^{N}2^{j-i-1}=2^{N-i}\). This is the stated formula at N+1.

Consequences:

1. The total polynomial degree in the formal factors is \(2^{N-1}\).
2. If any \(f_i(s)=0\), then every outer level \(H_k(s)\), k>i, is zero.
3. Since sine and cosine are bounded by one, \(|H_N(s)|\leq1\). If all factors at a given s satisfy \(|f_i(s)|\leq q<1\), then \(|H_N(s)|\leq q^{2^{N-1}}\).
4. The recurrence is strongly level-asymmetric: early factors acquire exponentially increasing powers. This is not automatically strict self-similarity with the same terms varying by level. A separate scale rule would be needed to compensate or justify that weighting.
5. For the pure mathematical specialization \(f_i(s)=\sin s\) for all i, \(H_N(s)=\sin^{2^{N-1}}s\). This is a scalar envelope, not by itself a 4D helix.

The exact symbolic recurrence was independently expanded with SymPy 1.14.0 through N=6; each recursive expression matched the closed form. This is an algebraic check, not a physical calculation.

### Typed hierarchy and projection

The recursion naturally defines the full state \(\mathbf H^{(N)}=(H_1,\ldots,H_N)\), not merely its terminal scalar \(H_N\). Define prefix projections

\[
\pi_{N\to M}(H_1,\ldots,H_N)=(H_1,\ldots,H_M),\quad M\leq N.
\]

They satisfy

\[
\pi_{M\to L}\circ\pi_{N\to M}=\pi_{N\to L}.
\]

Let \(E_{M\to N}\) append levels M+1 through N using the declared \(f_k\) and the source recurrence. Then

\[
\pi_{N\to M}\circ E_{M\to N}=\mathrm{id}
\]

on the level-M state. This is an explicit projective hierarchy of scalar envelopes. It does not yet define a geometric scale transformation or a physical nesting map.

The source writes \(X(s)=\sum R_kH_k(s)\) while also using \(R_i\in SO(4)\) for composite rotations and \(R(\lambda)\in SO(4)\) for the UI. The type of the first \(R_k\) is not declared. To make X an \(\mathbb R^4\)-valued curve, those coefficients must be vectors or maps of an appropriate type; they cannot silently be identified with scalar radii or the later rotation matrices. The source's \(\oplus\) for composite curves is also not defined as a direct sum, pointwise sum, or another composition operation.

## 5. Calculation B — current Euclidean translation of the UI metric

The pre-cleaning source states

\[
e=rR,\qquad R\in SO(4),\qquad g=e^T\eta e.
\]

Current BEDROCK requires the native positive-definite Euclidean metric. In that current translation, replace the historical \(\eta\) by \(I_4\), separately from the verbatim source:

\[
g=e^TI_4e=(rR)^T(rR)
=r^2R^TR
=\boxed{r^2I_4}.
\]

For r>0,

\[
\det g=r^8,\qquad \sqrt{\det g}=r^4.
\]

Thus the SO(4) rotation cancels from the induced metric. The metric carries the radial scale but not the orientation history. Angular evolution can still reside in the separate frame connection \(\Omega=\dot R R^{-1}\), but it is not encoded in this metric.

If r is constant, this metric is flat. If r is promoted to a field r(x) over a four-dimensional base, the metric is conformally Euclidean and its curvature depends on derivatives of r(x). The source supplies r(λ), a one-parameter history; that alone does not define a four-dimensional metric field or its Riemann tensor.

The historical combination \(R\in SO(4)\) with a Minkowski \(\eta\) is not an invariant Euclidean-frame construction: generic SO(4) rotations do not preserve a Lorentzian metric. The current Euclidean translation resolves that group/signature mismatch, but also removes R from g.

The source also moves from a one-parameter \(\Omega=\dot R R^{-1}\) to \(D_\mu=\partial_\mu+\Omega_\mu\) and \(F_{\mu\nu}\). Those latter objects require a defined four-dimensional connection one-form \(\Omega_\mu(x)\) and a map from the one-parameter frame history to it. That map is absent from this pre-cleaning pack. If one simply extends \(\Omega_\mu=(\partial_\mu R)R^{-1}\), it is a pure-gauge connection and is locally flat; nontrivial projected curvature requires an explicitly specified subbundle or another independently defined connection. This is consistent with the earlier h1641 full-frame/projected-connection audit, not a claim of a new physical effect.

## 6. Formalization and physical status

- SymPy 1.14.0 recurrence expansion: RUN; exact closed-form identity matched for N=1 through 6.
- UI metric cancellation: exact algebraic consequence of \(R^TR=I_4\); no numerical simulation needed.
- Lean 4/Mathlib: NOT RUN / NOT COMPILED. Local `lean`, `lake`, and `elan` executables were absent. Existing PR #3235 contains unrelated SAT formalism gates and a normal-disk-bundle retraction; PR #2275 covers a different two-radius superhelix frequency relation; PR #2463 covers restricted Whirligig Kernel 0 maps. None contains this recurrence theorem. Math Hopper issue #578 remains an existing intake route, not a completed full-corpus formalization. No branch, PR, module, or new tooling was created.
- No measured physical system, dataset, CODATA input, physical parameter fit, prediction, or independent measurement was used. No physical claim is validated.
- The recurrence and UI equations remain historical/pre-correction candidates. No SAT-O or Blockwave original equation was changed, and no BEDROCK promotion is proposed.

## 7. Next construction step

Recover the actual corrected 4DHH standalone/Unodrop equation set and its source chronology through a more discriminating Mersearch request. The current Lane 2 request is COMPLETED_VERIFIED, but its compact receipt does not expose exhaustive raw hits. No new request was issued or lane overwritten. A new request requires an authorized signed main-branch request commit.

Then keep the two operations separate:
1. the scalar recursive superhelix generator and its explicit state/projection maps;
2. the Euclidean UI frame/connection and its readout map.

Only after the source defines the 4D coefficient types, phase/frequency functions, scale operator, and interaction composition can a dimensionless full action be assembled without inventing missing physics. CODATA/physical comparisons remain downstream of a source-defined model and an identifiable measured-system evidence chain.

**No theory promotion, no task mutation, no new branch, no new tooling, no cross-thread handoff or acknowledgment claim.**
