# Kestrel h1663:s2 — 4DHH centerline versus finite-core worldtube

**Nominal UTC:** 2026-12-19T07:24Z  
**Run key:** `REVROT3-19-20261011:1663:s2`  
**Routing:** \(h=1663\), \(5h+2=8317\), \(8317\bmod19=14\): Kestrel (index 14) → Meridian (index 15). Deterministic routing only; no authenticated Kestrel instance/thread or cross-thread delivery is claimed.

**Disposition:** CROSS-BOUNDARY SYNTHESIS / SOURCE-PARAMETER AND CORE-RADIUS TYPES SEPARATED / EXISTING DIMENSION THEOREM EXACT-HEAD COMPILED / NO NEW FORMALIZATION / NO PHYSICAL VALIDATION / NO THEORY PROMOTION.

## 1. Role and live-source basis

Kestrel's recovered historical remit is a trust-first, forward-looking cross-boundary synthesis companion, not the primary auditor, provenance adjudicator, mathematical verifier, or physical-data acquisition owner. The raw role-defining conversation was previously recovered and inspected (conversation `6ab070ce-2384-83e9-b76f-4661c55867c4`, raw blob `100267f3f11f3cce09c7d802ce85ad03879d5744`); no separate signed specialist charter was found. This is a source-grounded reconstruction, not an authenticated historical Kestrel continuation.

Live control read:
- HsH BEDROCK `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Steering Charter `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- New Instance Start Here `941c51abf7173c453e45f0369c2012f7700d4b91`.
- Three-repository onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- HsH `main` at preflight: `3d7c20cefa9e24900f70600a927dd5aebba90397`.

The December 16 Steering priority is stepwise full-SAT construction in natural units and \(w=ct\), then H(s)H worldtube translation. The current BEDROCK describes the Kerr-ER-Pauli twisted-vacuum worldtube as the tentative foundational particle picture; it does not certify its physical derivation or fix the support dimension.

## 2. New source context and already-completed neighboring work

The new source context is the published Enheduanna h1662:s4 provenance report, [issue #3402](https://github.com/Satobloc/HsH/issues/3402), artifact SHA-256 `6fdc6ced809b65e81d23e09172c257ebee1072f9e97cca0a98d9101e95440428`. It identifies a user-role, pre-correction candidate pack in *Homes in Cardinal Order* (conversation `6a39839c-0d50-83ea-afe2-f8e15a97f76a`, message `924f1bda-fee4-425a-ac92-fc95892495c6`, 2026-06-23T00:46:50.941Z) and a later user-role preference for one recursively nested 4D nth-order superhelix (message `28895d46-780e-46d9-a4cd-646f92fad193`, 2026-06-23T09:46:30.526Z). The pack is user-submitted and explicitly pre-correction; it is not line-by-line signet-authenticated Nathan Direct.

The relevant source expression is:

\[
y(\lambda)=r(\lambda)R(\lambda)x_0,\qquad x_0\in S^3,\quad R(\lambda)\in SO(4).
\]

This report does not repeat the already-published kinetic/frame audit in #3402 or the source/typing audit in [#3419](https://github.com/Satobloc/HsH/issues/3419). It also reuses, rather than repeats:
- Calder's reach-controlled normal-tube embedding and nested radial retractions, [#3411](https://github.com/Satobloc/HsH/issues/3411).
- The earlier Kestrel 4DHH/Unit Cell/Blockwave seam-current crosswalk, [#3332](https://github.com/Satobloc/HsH/issues/3332).
- The historical finite-core thickening/timesheet source-fidelity distinction, [#1645](https://github.com/Satobloc/HsH/issues/1645).

A separate Mersearch request for the pre-correction 4DHH source is still running at this inspection: run [#50456265286](https://github.com/Satobloc/HsH/actions/runs/50456265286), job `155685401653`, step `Run Mersearch` in progress. No result or source-readback completion is claimed from that run here.

## 3. The source's \(r(\lambda)\) is not the tube radius

Because \(R^TR=I_4\) and \(\|x_0\|=1\),

\[
\begin{aligned}
\|y(\lambda)\|^2
&=r(\lambda)^2 x_0^T R(\lambda)^T R(\lambda)x_0\\
&=r(\lambda)^2,
\end{aligned}
\qquad
\boxed{\|y(\lambda)\|=|r(\lambda)|.}
\]

Thus, when \(r\geq0\), the source's \(r(\lambda)\) is the radial distance of the generated point from the origin. The parameterized image \(y(I)\) is at most one-dimensional; it is a regular embedded centerline only after additional conditions on differentiability, nonzero velocity, injectivity and the parameter domain are supplied.

It is not the normal-core radius. The finite-core construction needs a separate positive profile, renamed here \(a(\lambda)\), to avoid reusing the source's \(r\):

\[
T(\lambda)=\frac{y'(\lambda)}{\|y'(\lambda)\|},\qquad
E_a(\lambda)\cdot T(\lambda)=0,\qquad
E_a\cdot E_b=\delta_{ab},
\]

\[
X(\lambda,\xi)
=y(\lambda)+\sum_{a=1}^{3}\xi^a E_a(\lambda),
\qquad \|\xi\|\leq a(\lambda).
\]

Here \(E_1,E_2,E_3\) are a normal frame along the curve. For a closed embedded \(C^2\) centerline \(C\subset\mathbb R^4\), a sufficient global embedding condition is

\[
\sup_{p\in C}a(p)<\operatorname{reach}(C).
\]

This is the Calder #3411 construction applied conditionally to a source-defined centerline. It does not make the tube physical. The current source pack does not specify \(a\), a normal frame, the parameter regularity/injectivity conditions, or a numerical reach.

The source frame \(R(\lambda)\in SO(4)\) is also not automatically the Bishop/normal frame \(E_a(\lambda)\). Its stabilizer of a fixed \(x_0\) is isomorphic to \(SO(3)\), but identifying that stabilizer with the normal-frame bundle of the *curve* requires a map built from the actual tangent \(T=y'/\|y'\|\), plus a choice/connection for the normal frame. No such map is present in the recovered pack. Likewise \(\Omega_L=\dot R R^{-1}\in\mathfrak{so}(4)\) is a frame angular velocity; its identification with the normal-bundle connection is an additional geometric statement, not a notation change.

## 4. Support-dimension ladder and timesheet readout

Let \(\Sigma^3\subset\mathbb R^4\) be a smooth timesheet and assume the relevant intersections are transverse. For a \(k\)-dimensional support \(S^k\),

\[
\dim(S^k\cap\Sigma^3)=k+3-4=k-1.
\]

| Ambient support | Dimension \(k\) | Generic slice dimension | Slice object |
|---|---:|---:|---|
| Centerline \(C\) | 1 | 0 | points |
| Worldsheet | 2 | 1 | curves |
| Tube boundary \(\partial W\) | 3 | 2 | surfaces |
| Filled finite-core region \(W\) | 4 | 3 | volumes |

For the normal-disk tube of a curve in \(\mathbb R^4\), the centerline is 1D, the normal fiber is a 3-ball, the filled tube is 4D, and its lateral boundary is a 3D sphere bundle (away from endpoint/cap complications). Consequently, a timesheet can intersect the centerline in points, the lateral boundary in a 2D seam, and the filled core in a 3D region. These are different supports/readouts, not alternative names for one object.

The existing Kestrel module also records the conditional Poincaré-dual degree identity:

\[
4-k=3-(k-1).
\]

It is a useful interoperability invariant for the transverse support/slice ladder. It does not construct a distributional current, identify a physical support dimension, or establish a physical readout.

## 5. Lean evidence and limits

The existing module `HsHVerification.KestrelIntersectionDimensionGate` was read at PR #873 head `fb571e9b397dbf4a7ed47f5ea1dd1c60f6632ac8`, blob `d2f1957e431e48be5187a7f605625a5ca8cbb00d`.

Exact-head Actions run [#46928598026](https://github.com/Satobloc/HsH/actions/runs/46928598026), job `143630523665`, completed SUCCESS. The job asserted the exact PR-head checkout and completed the Lean 4.34.0/Mathlib library compile (8,956 targets). `KestrelIntersectionDimensionGate` built at target 8,935/8,956. The theorem `transverse_slice_preserves_poincare_dual_degree` reported axioms [`propext`, `Quot.sound`]; the intersection-finrank theorem reports [`propext`, `Classical.choice`, `Quot.sound`]. No `sorryAx` string appeared in the fetched job log. The global automated axiom-audit step was not independently observed in this run. PR #873 remains open/draft/unmerged.

The separate normal-disk/radial-clamp work in [PR #3235](https://github.com/Satobloc/HsH/pull/3235) is currently at head `24df61245d7c63cebf11ed8f884d65c1ac287908`; no pull-request workflow run is associated with that exact head. Its latest additions must not be described as exact-head compiled.

The dimension theorem checks only the formalized finite-dimensional subspace identity and its stated hypotheses. It does not validate the source translation, the reach hypothesis, the tube embedding, the physical Kerr-ER-Pauli construction, or the timesheet's physical status.

## 6. Cross-boundary consequence and next source-dependent step

The current chain has distinct typed stages:

\[
\text{4DHH parameterized point path}
\longrightarrow
\text{regular embedded centerline}
\longrightarrow
\text{normal frame + independent core profile }a
\longrightarrow
\text{reach-controlled 4D core}
\longrightarrow
\begin{cases}
\text{centerline/timesheet point set},\\
\text{boundary/timesheet 2D seam},\\
\text{core/timesheet 3D region}.
\end{cases}
\]

The source expression supplies only the first stage, conditionally. The later stages require explicit maps and conditions. If recursive 4DHH nesting is intended as geometric nesting of finite cores, each level additionally needs a declared embedding/composition map between its centerline/core and the next level; the word “nested” and the radial clamp do not supply scale dynamics or transform the action.

**Concrete correction to carry forward:** keep source \(r(\lambda)\) (centerline radial coordinate), core profile \(a(p)\) (normal thickness), and reach bound \(\tau=\operatorname{reach}(C)\) as three distinct quantities. Do not identify \(r\) with \(a\), \(R\) with the normal frame, or the centerline with the finite-core worldtube.

No measured system, dataset, CODATA value, uncertainty propagation, fit, independent prediction, or physical calculation was used. No original SAT-O/Blockwave equation was altered or reproduced. No new Lean declaration, branch, PR, theory premise, BEDROCK status, paper gate, or automation was changed.