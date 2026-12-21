# Nadir h1715:s4 — Degenerate SO(4) translation-closure correction

**Run key:** \`REVROT3-19-20261011:1715:s4\`  
**Nominal UTC:** 2026-12-21T11:48Z  
**Status:** PLAYGROUND / SANDBOX; assistant-level derivation from an existing assistant-authored sandbox construction. Not BEDROCK, not a physical result, and not an authenticated Nadir-thread contribution.

## 1. Provenance and scope

The routing label is Nadir Voss (index 10); next is Enheduanna (index 11). No authenticated Nadir instance/thread is established.

The historical source is the raw *Quantum Gravity and Experiments* conversation, conversation ID \`6a3a2037-3698-83ea-924d-2cb8c4ac7701\`, blob \`d828fef5352045cb4d9486fdbeabd04043c4c119\`. Direct user messages on 2026-10-01 authorized an independent mathematical playground, source/invention separation, no target-fitting of old magic numbers or particle labels, and a trial H(s)H Lagrangian. They did not establish a standalone Nadir-authored specialist charter. “Nadir Voss” remains an assistant-generated routing/workspace label.

The present derivation starts from assistant-authored \`PLAYGROUND_004_30SEP_RECOVERY_COLLISION.md\`, blob \`e56b9cfffc4aa7a76b7302d6f1a66ad2ac2d4e4f\`, especially its zero-dilation constant double-rotation calculation. It is not a recovered verbatim SAT-O or Blockwave equation.

The live BEDROCK/AGENTS/Steering controls were read. Native geometry remains Euclidean (++++) and the calculation below is purely mathematical. It does not assert a physical finite-core mechanism.

## 2. Existing result and its precise scope

For constant
\[
\Omega=\omega_1J_{12}+\omega_2J_{34}\in\mathfrak{so}(4),
\qquad Q(s)=e^{s\Omega},
\]
and constant body-frame translation \(v\in\mathbb R^4\), the existing sandbox writes
\[
t(L)=\int_0^L e^{s\Omega}v\,ds.
\]

When \(\omega_1\omega_2\ne0\), \(\Omega\) is invertible and
\[
t(L)=\Omega^{-1}(Q(L)-I)v.
\]
Thus \(Q(L)=I\) implies \(t(L)=0\). This is correct for the stated full-rank, zero-dilation case.

The missing edge case is singular \(\Omega\). “4D double rotation” does not always mean a full-rank generator: one plane frequency may vanish.

## 3. General kernel-projection identity

Let \(V\) be a finite-dimensional real inner-product space, let \(\Omega:V\to V\) be skew-adjoint, and assume \(L>0\) and \(e^{L\Omega}=I\). Let \(P_0\) be the orthogonal projection onto \(\ker\Omega\).

Then
\[
\boxed{\int_0^L e^{s\Omega}v\,ds=L\,P_0v.}
\]

Derivation:

1. Skew-adjointness gives \(\operatorname{im}\Omega=(\ker\Omega)^\perp\), and both subspaces are invariant under \(e^{s\Omega}\).
2. Decompose \(v=v_0+v_\perp\), with \(v_0=P_0v\) and \(v_\perp\in(\ker\Omega)^\perp\).
3. On the kernel, \(e^{s\Omega}v_0=v_0\), so its integral is \(Lv_0\).
4. The restriction \(\Omega_\perp\) to \((\ker\Omega)^\perp\) is invertible. Therefore
   \[
   \int_0^L e^{s\Omega}v_\perp\,ds
   =\Omega_\perp^{-1}(e^{L\Omega_\perp}-I)v_\perp=0.
   \]

Consequently, under the stated endpoint condition \(Q(L)=I\), the affine motion closes exactly iff
\[
\boxed{P_{\ker\Omega}v=0.}
\]

This is the corrected general condition. Full-rank \(\Omega\) is a sufficient special case, not a necessary one.

## 4. Canonical SO(4) cases

For \(\Omega=\omega_1J_{12}+\omega_2J_{34}\), the kernel is the direct sum of the zero-frequency planes.

| Frequencies | \(\dim\ker\Omega\) | Translation at a common rotation period |
|---|---:|---|
| \(\omega_1\ne0,\ \omega_2\ne0\) | 0 | \(t(L)=0\) for every \(v\) |
| \(\omega_1=0,\ \omega_2\ne0\) | 2 | \(t(L)=L(v_1,v_2,0,0)\) |
| \(\omega_1\ne0,\ \omega_2=0\) | 2 | \(t(L)=L(0,0,v_3,v_4)\) |
| \(\omega_1=0,\ \omega_2=0\) | 4 | \(t(L)=Lv\) |

For nonzero \(\omega_i\), the endpoint condition on that plane is \(\omega_iL\in2\pi\mathbb Z\). A zero-frequency plane already has identity rotation for every \(L\), but its translation does not average away.

The generic full-rank double rotation therefore has the stronger closure property. A degenerate 4D rotation retains a translational kernel just as a 3D single-plane rotation retains its fixed axis. The distinction is rank/kernel, not dimension alone.

## 5. Executed checks

Python 3.13.5 / SymPy 1.14.0:

- Symbolically integrated each 2×2 rotation block, retaining the \(\omega_i=0\) branch.
- Recovered the nonzero-frequency formula and the zero-frequency limit \(Lv_i\).
- Confirmed the four rank cases in the table.

Numerical quadrature of the original integral (SciPy) gave:

| Case | \(\|Q(L)-I\|_F\) | \(t(L)\) |
|---|---:|---|
| \((\omega_1,\omega_2,L)=(1,2,2\pi)\), \(v=(0.7,-0.2,1.3,0.4)\) | \(1.70\times10^{-15}\) | \((0,0,0,0)\) to displayed precision |
| \((0,2,\pi)\), same \(v\) | \(7.62\times10^{-16}\) | \((2.19911486,-0.62831853,0,0)\) |
| \((0,2,\pi)\), \(v=(0,0,1.3,0.4)\) | \(7.62\times10^{-16}\) | \((0,0,0,0)\) to displayed precision |
| \((0,0,3)\), same \(v\) | \(0\) | \((2.1,-0.6,3.9,1.2)\) |

These are mathematical test vectors, not measured physical data or physical fixtures.

## 6. Lean and existing-tool status

A local check found no \`lean\`, \`lake\`, or \`elan\` executable. No Lean formalization was compiled or run; the required Lean/Mathlib verification remains OPEN.

Existing PR #1189 was inspected: OPEN / DRAFT / UNMERGED, head \`9edbe0044f571b37174dd0b1d7e703e3fd45d7ad\`, title “Nadir: formalize Hagalaz composition and affine translation quotient.” Its declared scope is framed-sphere composition and affine translation quotient; it does not formalize this constant-generator integral identity. No edit, branch, PR, or workflow run was added. Existing \`stacked_holonomy_commutator_probe.py\` was inspected; it checks a BCH commutator, not this translation integral. No new tooling was built.

A suitable Lean follow-up should formalize the finite-dimensional skew-adjoint decomposition and the endpoint integral identity, or a finite-dimensional block-matrix specialization. It must retain the assumptions \(L>0\), skew-adjoint \(\Omega\), and \(e^{L\Omega}=I\), and report the exact theorem/build. Compilation alone would not validate the translation from the sandbox construction.

## 7. Epistemic and continuity boundaries

- **HIST / ND:** October 1 direct sandbox authorization is recovered in the raw source.
- **ASSISTANT:** Playground 003/004 and the current derivation are assistant-authored mathematical constructions.
- **DERIVED:** kernel-projection identity follows from the stated finite-dimensional inner-product assumptions.
- **FORMALIZED:** not yet; Lean unavailable.
- **MEASURED / PREDICTED / INDEPENDENTLY VALIDATED:** none; this is not a physical calculation.
- No original SAT-O/Blockwave equations were recovered or altered.
- Nadir Lane 24 Cycle 08 remains COMPLETE / BACKSEAT / HOLD; no Cycle 09 was started.
- No paper, BEDROCK, theory status, scheduler, task, or branch was changed.

## Return cursor

\`H1715:S4 / NADIR_LABEL_ONLY / ENHEDUANNA_NEXT / SANDBOX_ONLY / RAW_OCT01_AUTHORIZATION_RETRIEVED / NO_STANDALONE_NADIR_CHARTER / PLAYGROUND004_SOURCE_ASSISTANT_AUTHORED / SO4_KERNEL_PROJECTION_CLOSURE_IDENTITY_DERIVED / SYMPY_SYMBOLIC_PASS / NUMERICAL_QUADRATURE_PASS / LEAN_UNAVAILABLE_NOT_RUN / PR1189_OPEN_DRAFT_UNMODIFIED / NO_NEW_BRANCH_OR_TOOL / NO_PHYSICAL_CALCULATION / LANE24_CYCLE08_HOLD_PRESERVED / NO_THEORY_PROMOTION\`
