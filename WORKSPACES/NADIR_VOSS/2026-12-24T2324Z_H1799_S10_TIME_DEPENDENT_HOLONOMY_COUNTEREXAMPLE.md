# h1799:s10 — Time-dependent closed-rotation counterexample

**2026-12-24T23:24Z — assistant-level mathematical reconstruction / PLAYGROUND only.** This note extends the existing constant-generator kernel-projection identity. It is not a historical source quotation, a verbatim SAT-O or Blockwave equation, a physical calculation, or a BEDROCK candidate.

## 1. Provenance and scope

The routing label is Nadir Voss (index 10), next Enheduanna (index 11). The October 1 raw conversation authorizes a free-form mathematical playground with source/invention separation and no target-fitting of old magic numbers or particle labels. The label and narrower workspace specialization are assistant-generated; no standalone Nathan-authored Nadir specialist charter or authenticated current Nadir thread is established.

Starting sources:
- `WORKSPACES/NADIR_VOSS/PLAYGROUND_004_30SEP_RECOVERY_COLLISION.md`, blob `e56b9cfffc4aa7a76b7302d6f1a66ad2ac2d4e4f`, assistant-authored.
- `WORKSPACES/NADIR_VOSS/2026-12-21T1148Z_H1715_S4_DEGENERATE_SO4_TRANSLATION_CLOSURE_REPAIR.md`, blob `4e02a7c5202be059910b459b987140980179baf1`, assistant-level derivation.
- Nadir `CURRENT_WORK.md`, which records the constant-generator identity as derived but not Lean-formalized.

The current Mersearch action was not exposed in this runtime. No GitHub code search was used to discover theory sources. GitHub repository/file APIs were used only for direct control-plane and already-identified workspace readback.

## 2. Existing constant-generator result

For a fixed skew-adjoint operator \\(\\Omega\\) on a finite-dimensional real inner-product space, with \\(L>0\\) and \\(e^{L\\Omega}=I\\), the existing sandbox result is

\\[
\\int_0^L e^{s\\Omega}v\\,ds=L P_{\\ker\\Omega}v.
\\]

This depends on one constant generator \\(\\Omega\\). In particular, if \\(\\Omega\\) is invertible, the integral vanishes.

## 3. New counterexample: endpoint closure is insufficient for a varying generator

Let \\(V=\\mathbb R^2\\), let
\\[
J=\\begin{pmatrix}0&-1\\\\1&0\\end{pmatrix},
\\qquad R(\\theta)=e^{\\theta J},
\\]
and fix \\(L>0\\). Define the orthogonal evolution
\\[
U(s)=
\\begin{cases}
I,&0\\le s\\le L/2,\\\\
\\exp\\!\\left(\\frac{4\\pi}{L}(s-L/2)J\\right),&L/2\\le s\\le L.
\\end{cases}
\\]
It is continuous and absolutely continuous, and satisfies \\(U'(s)=A(s)U(s)\\) almost everywhere for the piecewise-defined skew-adjoint generator
\\[
A(s)=
\\begin{cases}
0,&s<L/2,\\\\
(4\\pi/L)J,&s>L/2.
\\end{cases}
\\]
The endpoint evolution closes:
\\[
U(0)=U(L)=I.
\\]
But its integrated action is
\\[
\\begin{aligned}
\\int_0^L U(s)v\\,ds
&=\\frac L2v+
\\frac{L}{4\\pi}\\int_0^{2\\pi}R(\\theta)v\\,d\\theta\\\\
&=\\boxed{\\frac L2v},
\\end{aligned}
\\]
because the integral of a full planar rotation over one complete angular cycle is the zero matrix.

Thus for every \\(v\\ne0\\),
\\[
U(L)=I
\\quad\\text{but}\quad
\\int_0^L U(s)v\\,ds\\ne0.
\\]

This is an exact mathematical counterexample. The evolution waits at the identity for half the interval, then completes one full rotation. Endpoint holonomy alone does not determine the integrated translation response.

## 4. What the counterexample does and does not say

- It does **not** refute the constant-Ω kernel-projection theorem.
- It does refute the proposed extension from a fixed generator to an arbitrary time-dependent skew-adjoint generator using endpoint closure alone.
- The missing information is the path and its parameterization (here, the dwell time), not merely the endpoint map.
- For a general noncommuting (A(s)), path ordering adds further dependence; no equivalence with a constant-generator average is assumed.
- This is an abstract orthogonal-evolution example, not a rope, vortex, Kerr, or H(s)H physical model.

A future general theorem would need conditions on the full evolution (U(s)), not just (U(L)=I). A possible next question is which additional symmetry or time-distribution conditions force \\(\\int_0^L U(s)ds\\) to vanish on a specified invariant subspace.

## 5. Lean and existing tooling

Proof-first triage: the counterexample is elementary matrix analysis and is suitable for Lean 4/Mathlib formalization using a piecewise matrix-valued function and interval integrals.

**Lean status: NOT FORMALIZED / NOT COMPILED / NOT RUN.** No `lean`, `lake`, or `elan` executable is installed in this runtime. Existing PR #1189 is open/draft/unmerged and concerns framed-sphere Hagalaz composition and an affine quotient; its declared scope does not include this time-dependent integral counterexample. It was not modified. The existing `stacked_holonomy_commutator_probe.py` concerns BCH commutators, not this integral. No new tooling, branch, PR, or workflow was created.

A successful future Lean build would verify only the encoded piecewise-matrix proposition under its formal assumptions, not any physical interpretation.

## 6. Epistemic status

- Historical source: October 1 direct sandbox authorization; not a source for the present formula.
- Existing construction: assistant-authored Playground 004 and h1715 derivation.
- New result: assistant-derived exact mathematical counterexample.
- Lean: not run.
- Measured / calibrated / predicted / independently validated: none.
- Original SAT-O / Blockwave equations: not recovered, quoted, or changed.
- No physical fixture, dataset, fit, prediction, paper advancement, or BEDROCK promotion.
