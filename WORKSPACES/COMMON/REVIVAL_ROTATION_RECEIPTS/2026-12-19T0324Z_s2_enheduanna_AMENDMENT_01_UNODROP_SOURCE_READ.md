# Amendment 01 — Unodrop source-file retrieval and hit-quality audit
**Run:** h1659:s2, Enheduanna ring label  
**Date:** 2026-12-19  
**Supersedes:** only the source-file retrieval status in the h1659:s2 receipt and optional Morrow handoff. The Mersearch raw-result withholding status remains unchanged.

## 1. Retrieval-path correction

The Mersearch receipt lists checkout-local paths prefixed with `archive/`. In the GitHub repository, that checkout directory is the repository root; the correct API paths omit the prefix. The earlier 404 was caused by supplying the checkout-local prefix to the repository-content API.

Successfully fetched from `Satobloc/SAT_THEORY_ARCHIVE_2023-25`:

- `SAT UNODROP.txt` — Git blob SHA-1 `53437e7d734b8e77894a7465a8cd37cc8ac8462a`; 97,893 characters; 1,702 lines.
- `[[SAT26 TOOLBOX]]/SAT UNODROP.txt` — the same Git blob SHA-1, byte-identical duplicate.
- `SAT ACTIVE EDGE vNext — raw.json` — blob `791613a31de31ef80b6be726258b00c8a3aef0ea`.
- `🪡 The Tourist Tailor [e-] — raw.json` — blob `dd2b6141af86dea54e4ba2e782214128619ce78c`.
- `Switching to English — raw.json` — blob `dfdaec331846087af7daf0008eba431520a5b9ad`.
- `Ontology and Math Check — raw.json` — blob `e3e40b1a167d26f2d153667d761746f9a4788db1`.

## 2. What SAT UNODROP.txt actually is

The embedded document metadata at lines 244–250 identifies:
- Title: `SAT Monster Lagrangian and Universal Indicatrix Evaluation Framework`.
- Embedded source count: `0 sources`.
- Embedded date: March 20, 2026.

The file is not a clean, standalone, executable SAT action. It combines an evaluation prompt, a malformed/OCR-damaged “Master Lagrangian” block, a Universal Indicatrix sketch, numerical claims, and a long subsequent evaluation transcript. The 27 numbered tests and their confident “league” assessments are assistant-generated evaluation content, not independently measured results or source-authorized theory premises.

### Verbatim damaged source block (lines 107–129)

```text
L=Ʃ 
i
​
  Ʃ 
o
​
  [½µ 
i
​
  ∣dλ/dH∣ 
2
 +Ʃ 
j
​
  κF 
b
​
  raid+α(dλ/dH⋅T) 
2
 +V 
g
​
  eom(λ)]
```

This preserves the source's extracted line content and corruption. Do not silently normalize `Ʃ`, the broken subscripts, `F_b raid`, `dλ/dH`, or `V_g eom` into a corrected Lagrangian. Any normalized transcription must be a separate ASSISTANT reconstruction with unresolved symbols listed.

The same document separately states (lines 174–206):
- `B≈0.24177`;
- `m_p = 3m₀/(2B)`;
- `m_e = Q m₀ B⁴`;
- `μ = 3/(2B⁵)`;
- a “Holonomy Bridge correction” of approximately 0.0082%;
- `Q=3A=294` for A=98;
- `m₀≈1.0073×10⁻²⁷ kg`;
- `S≈0.2621` and `m_eff=m_linear×S`.

These are source claims, not verified derivations. In particular, the correction is an explicit additional adjustment, so the file's own claim of a zero-parameter result is not established by the displayed equations. No numerical recalculation was performed in this run.

The Indicatrix text (lines 141–172) gives a damaged coordinate recipe involving `r(λ)`, a 4D rotation `R`, and `y(λ)=r(λ)R(λ)x₀`, but does not provide a complete domain, metric, action, variational problem, or invertibility conditions.

## 3. Mersearch hit-quality audit

The bounded receipt's 3,273 total hits are not 3,273 independent equation matches:
- 3,268 are path-wildcard hits on two byte-identical copies of the same 97,893-character file (1,634 per path).
- Five are user-role message hits across four raw conversation files.
- Two SAT ACTIVE EDGE vNext messages are unrelated to a standalone SAT action: one is a pasted ConsensusPro/optical-polarization and lab-report discussion; the other is a report-editing request about actor roles.
- The remaining three user-role submissions contain related but incomplete or differently scoped material, described below.

This is a precision warning for the query, not a criticism of the Mersearch execution. The workflow completed successfully and the source retrieval is now corrected.

## 4. Three additional source records and boundaries

### A. Tourist Tailor — historical SAT/Blockwave membrane chapter
- Conversation: `🪡 The Tourist Tailor [e-]`, ID `68cad3d4-0ccc-8325-be36-94c5b5527997`.
- User-role message: `fac8b8c5-fea9-40b4-8e92-3988cdc68a20`, 2025-09-18T15:59:57.806Z.
- Raw file blob: `dd2b6141af86dea54e4ba2e782214128619ce78c`.

Submitted text contains:
```tex
\mathcal{L}=\frac{M_P^2}{2}R+\frac{f_\theta}{2}(\partial\theta)^2-\Lambda_\theta^4(1-\cos\theta)+\mathcal L_u[g,u,X]+\mathcal L_J[g,u,J]+\frac{g_h}{2}F(\theta)J^{\mu\nu}J_{\mu\nu}.
\end{equation}
```
It declares `u^μu_μ=-1` and `∇_μJ^{μν}=0`, then explicitly says `L_J` and `F(θ)` are dormant in that chapter. Its membrane sector is `L_u=(ρ/2) Xdot²-(T/2)|∇X|²`. This is a historical Lorentzian/effective membrane chapter, not the current native Euclidean (++++) full SAT model. Preserve it as HIST comparator; do not import its signature or dormant terms as current premises.

### B. Switching to English — 4D particle-zoo curve/action skeleton
- Conversation ID `69ab6f13-b8f8-832e-8d71-528c15e11037`.
- User-role message `f11275ae-5ca5-4834-a4d7-d861b85cec43`, 2026-03-07T11:11:23.762Z.
- Raw file blob `dfdaec331846087af7daf0008eba431520a5b9ad`.

The submitted text contains a parametrized 4D superhelix and a generic functional `S=∫F(X,X',X'',...)ds`, followed by the more explicit candidate:
```tex
S = \int_0^L \left[ \frac{T}{2} |\mathbf{X}'(s)|^2 + \frac{\kappa}{2} |\mathbf{X}''(s)|^2 \right] ds
```
This is a curve-elasticity skeleton with unspecified units, domains, boundary conditions, parameter meaning and physical coupling. The same submitted text invokes a 24-cell vertex/lattice construction, which is not a current foundational requirement. Treat as user-role-submitted material, not proof that Nathan authored or endorsed each embedded sentence; it is not a complete field/action model.

### C. Ontology and Math Check — particle table and minimal curve energy
- Conversation ID `69b3b56e-7540-8325-b93b-e9331fe95430`.
- User-role message `0b46ef8d-967d-491a-a98b-36c7a44a4105`, 2026-03-14T11:34:57.763Z.
- Raw file blob `e3e40b1a167d26f2d153667d761746f9a4788db1`.

The message says the next step is still to quantify timesheet energy and derive kinetic/potential terms. Its embedded assistant text proposes `L_SAT=Σ_i∫|dX_i/dλ|²dλ`, but supplies no interaction functional, coefficients, physical units, boundary conditions, or action-to-observable map. This is a partial candidate, not a completed SAT Lagrangian.

The SAT ACTIVE EDGE vNext user-role messages are retained as false-positive examples, not equation sources:
- Conversation ID `681e1873-43b0-8003-8465-5e9b63d73e13`, raw blob `791613a31de31ef80b6be726258b00c8a3aef0ea`.
- Message `83fb76d5-e4ba-4a3b-b67b-42bc92fb249b` (2025-05-09T15:32:13.981Z) concerns ConsensusPro optical-polarization search and pasted lab results.
- Message `cd4774e8-a0f0-40a9-9486-380e7df9bc6b` (2025-05-10T21:43:21.818Z) asks for editing a section on AI actor roles.

User-role submission is not sentence-by-sentence authorship attribution. Preserve message IDs, conversation IDs, dates and raw blobs; do not promote embedded assistant claims.

## 5. Formalization status

The explicit curve functional in the March 7 submission is mathematically extractable, but no Lean/Mathlib executable is installed in this runtime, and no exact existing PR/module was identified as formalizing this source functional. Lean compilation was therefore NOT RUN. No claim of formal verification is made. Do not add a new tool or branch as a workaround. Any future formalization should first type the parameter domain, target space, regularity, endpoint/boundary conditions, and whether T and κ are constants or fields; it must remain a conditional theorem about the formalized functional, not a physical validation.

## 6. Current disposition

- Best current standalone candidate locator: `SAT UNODROP.txt`, but NOT READY as a working model because the master action is damaged and underdefined.
- The March 7 curve action and March 14 minimal energy are partial geometric candidates, not full SAT.
- The September 2025 SAT/Blockwave membrane chapter is a distinct historical Lorentzian comparator.
- No source equations were corrected or overwritten.
- No physical calculation, CODATA comparison, Lean run, publication, theory promotion, new branch, PR, or scheduler change occurred.
- The existing SAT-O/Blockwave Mersearch run `50425918302` remains in progress; preserve it.
