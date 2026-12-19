# Ariadne h1668:s4 — archived tanh profile consistency check

**Nominal UTC:** 2026-12-19T12:48Z  
**Routing:** h=1668; seq=5h+4=8344; 8344 mod 19=3: Ariadne (index 3) → Alberr (index 4). Labels only; no thread authentication or cross-thread delivery implied.

## Source

Directly read the exact archived file `SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`, Git blob `9d5db44f16f1f2d853332efd8d91995a37e8d394`.

It prints the scalar Lagrangian
\[
L_\theta=\frac12(\partial\theta_4)^2-\mu^2\cos(3\theta_4)
\]
and separately lists
\[
\theta_T(x)=\frac{\pi}{3}(1+\tanh(\mu x)).
\]
The note does not say that this profile solves the displayed Euler–Lagrange equation; it introduces it as a kink profile in an energy-density discussion. The file itself does not establish authorship.

## Exact residual test

Under the explicit \((-+++ )\) control convention, a static field has \(\Box\theta=\theta''\). Varying the printed scalar action gives
\[
-\theta''+3\mu^2\sin(3\theta)=0,
\quad\text{or}\quad
\theta''=3\mu^2\sin(3\theta),
\]
after the beta contribution vanishes for a smooth pointwise constant-norm constrained field.

Set \(z=\mu x\). For the archived tanh profile,
\[
\theta_T''=-\frac{2\pi\mu^2}{3}\operatorname{sech}^2z\tanh z.
\]
At \(z=\operatorname{artanh}(1/2)\),
\[
\theta_T=\frac{\pi}{2},\quad
\theta_T''=-\frac{\pi}{4}\mu^2,\quad
3\mu^2\sin(3\theta_T)=-3\mu^2.
\]
For \(\mu\ne0\), the equation fails. The residual is
\[
-\theta_T''+3\mu^2\sin(3\theta_T)
=(\pi/4-3)\mu^2\ne0.
\]
It is also nonzero under the opposite sign choice. The unresolved signature/\(\Box\) convention therefore does not rescue this tanh profile.

## Two distinct candidate repairs

**A — retain the cosine potential, replace the profile.** Under the action-derived \((-+++ )\) equation, the sine-Gordon kink
\[
\theta_{SG}(x)=\frac43\arctan(e^{3\mu x})
\]
satisfies \(\theta''=3\mu^2\sin(3\theta)\) for \(\mu>0\), with endpoints \(0\) and \(2\pi/3\). With \(\varphi=3\theta=4\arctan(e^{3\mu x})\), one has \(\varphi''=9\mu^2\sin\varphi\).

**B — retain the tanh profile, replace the potential.** Let \(q=3\theta/\pi-1\). The distinct quartic potential
\[
V_{\phi^4}(\theta)=\frac{\pi^2\mu^2}{18}(q^2-1)^2
\]
satisfies
\[
V'_{\phi^4}(\theta)=\frac{2\pi\mu^2}{3}q(q^2-1)=\theta_T''.
\]
This is an assistant reconstruction, not the archived potential.

## Lean formalization

A bounded arithmetic sublemma was added to the existing PR #3228 branch, inside `FORMAL_VERIFICATION/HsHVerification/SATTheta4UnitFlow.lean`. It formalizes only \((\pi/4-3)\mu^2\ne0\) for \(\mu\ne0\), using \(\pi<4\). It does not formalize the tanh differentiation, the exact-point trigonometric evaluation, or source-to-model translation.

- Module commit: `57f22363436f0128fe8832de4e5f4b9cba26a92e`.
- Module blob: `242ed443b3000cdb892e57878b7e5ff4f8f7dde1`.
- Aggregator correction commit: `17aa3e87d7a823b31ae2e31ad104bde516e02656`.
- PR #3228 head readback: `17aa3e87d7a823b31ae2e31ad104bde516e02656`.
- Exact-head Lean Actions run: [#50489406734](https://github.com/Satobloc/HsH/actions/runs/50489406734), in progress at last read. No compile result is claimed.

## Epistemic status

- HIST: cosine scalar potential and tanh profile occur in the same archived note; authorship is not established.
- DERIVED: the tanh profile fails the action-derived static equation at an exact interior point.
- PROPOSED: sine-Gordon profile with the cosine potential, or quartic double-well potential with the tanh profile.
- OPEN: intended signature/\(\Box\) convention, profile provenance, and whether the profile was intended as a solution or only an illustrative energy-density ansatz.
- No historical equation was edited; no theory is promoted.
- No measured system, dataset, physical prediction, fit, CODATA comparison, or independent measurement is involved.
