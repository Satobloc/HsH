# Workshop Relay :48 — h1536:s4: Blockwave action/source audit

**Nominal UTC slot:** 2026-12-14T00:48Z  
**Run key:** `REVROT3-19-20261011:1536:s4`  
**Selected ring label:** Hale (index 8); next Elias Kern (index 9).  
**Disposition:** `THREE_HISTORICAL_ACTION_FORMS / NOT_EQUIVALENT / LEGACY_SIGNATURE_INCOMPATIBLE_WITH_CURRENT_++++ / MEMBRANE_AND_GRAVITY_DERIVATIONS_INCOMPLETE / SOURCE_RECOVERY_BLOCKED / LEAN_NOT_RUN`.

The ring label does not authenticate a separate Hale instance or thread. Hale's recovered continuity/check-in supports external-literature comparison, 2024-vs-2026 source review, controls/calibration and source/provenance discipline; no standalone signed Nathan-authored Hale charter was found. The current December 11 Steering amendment makes :48 a generalist lease; the old inline `LANE CHARTER 48 | Mind` is superseded for this slot.

## 1. Live controls and source pins

Read live controls:

| Control | Blob SHA |
|---|---|
| `BEDROCK.md` | `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6` |
| `AGENTS.md` | `aa3bb242e03ed27b04a38dd321732d2e84a605ae` |
| Steering Charter | `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9` |
| Three-Paper Campaign | `8ec8c9f105cc5796aa0e70f62fcbf4210704d563` |
| Onboarding | `941c51abf7173c453e45f0369c2012f7700d4b91` |
| Revival Rotation V3 | `50957d2df678cb04c94b7c4a89a737870c14b4db` |
| Current research execution charter | `70656ea10d75770ffde79a7f912cbec1f99a4537` |

Current HsH `main`: `55d68597580a69a49527028876e1fd35d351dd15`.

The two direct archive artifacts were fetched from snapshot ref `58e41852c3b1a69db70bef38caf4f4d6df9a1074`:

| Artifact | Git blob SHA-1 | Path | File date / author |
|---|---|---|---|
| `BLOCKWAVE_EQs.txt` | `3428ee9a60c6303fe981a6dd4ec2b4dd311c5d3f` | `..BRAMWELL_WORKSPACE/BRAM_CONVOS/BLOCKWAVE_EQs.txt` | Not stated / unknown |
| `🧱GALLEYS.txt` | `cdc149c8335a55317924416bdcd8d41ed5fe3488` | `🧱GALLEYS.txt` | Not stated / unknown |

`BRAM_CONVOS` is a directory label, not proof that `BLOCKWAVE_EQs.txt` is a raw transcript or that Bramwell authored it. Both files are untagged documents without speaker/byline metadata. The archive snapshot is a retrieval pin, not their creation date.

A distinct 2025 assistant/NLM Blockwave lineage is documented in [PR #2951](https://github.com/Satobloc/HsH/pull/2951): `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt`, blob `ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d`, file commit 2026-10-08T02:42:49Z; raw conversation `68f4d9b5-b908-832e-940e-6782db174a4a`, blob `1f074cc67057ae9df1e92bab45e8ba34c96b0d77`. The compact action is identified at assistant message `121d607d-53e7-4b5a-8a7a-75d7e09deb3d`, 2025-10-19T12:29:46.538Z. This is assistant/NLM material, not Nathan Direct, and does **not** identify the authoring conversation for `BLOCKWAVE_EQs.txt`.

## 2. Three distinct action forms

**A. `🧱GALLEYS.txt` — linear current term plus quadratic response.** Its raw action fragment is:

```text
+\\tfrac{g_h}{2}F{\\mu\\nu}(\\theta)J^{\\mu\\nu}
+\\tfrac12 J{\\mu\\nu}\\,\\mathcal M^{\\mu\\nu}{}{\\rho\\sigma}(\\theta,u)\\,J^{\\rho\\sigma}
```

The apparent reading is a term linear in `J` plus a response-kernel term quadratic in `J`. The source's index braces are malformed; the tensor reading is interpretive, not a silently corrected original.

**B. `BLOCKWAVE_EQs.txt` — scalar coefficient times a quadratic current invariant.** Its displayed action is:

```text
\\mathcal{L}=\\frac{M_P^2}{2}R+\\frac{f_\\theta}{2}(\\partial\\theta)^2-\\Lambda_\\theta^4(1-\\cos\\theta)+\\mathcal L_u[g,u,X]+\\mathcal L_J[g,u,J]+\\frac{g_h}{2}F(\\theta)J^{\\mu\\nu}J_{\\mu\\nu}.
```

Here `F(θ)` is a scalar and the coupling is quadratic in `J`; the response tensor in A is absent. The chapter explicitly calls `L_J` and `F(θ)` dormant for its membrane/gravity calculations.

**C. 2025 assistant/NLM source — a two-form field strength.** PR #2951 records:

```text
A_μ(θ) ≡ α_* ∇_μ θ
F_{μν}(θ) ≡ ∇_[μ A_{ν]}(θ)
L_hol = (g_h / 2) F_{μν}(θ) J^{μν}
```

This `F_{μν}` is a two-form, not B's scalar `F(θ)`. Under the PR's assumptions (smooth local scalar `θ`, constant `α_*`), `d(α_* dθ)=0`. PR #2951 contains a Lean formalization target for that separate identity; this activation did not verify its exact-head build. It does not justify B's scalar-current-square term.

**Variational discriminator.** For a variation direction with `F_{μν}δJ^{μν} ≠ 0`, and `F_{μν}` independent of `J`:

\[
\\left.\\delta L_A\\right|_{J=0}=\\frac{g_h}{2}F_{\\mu\\nu}\\delta J^{\\mu\\nu},
\\qquad
\\left.\\delta L_B\\right|_{J=0}=0.
\]

The quadratic response term in A has zero first variation at `J=0`; B's `F(θ)J²` term also has zero first variation there. The displayed action forms therefore have different first variations unless an additional field map, constraint or constitutive relation changes the definitions. None is supplied. Preserve A, B and C separately; do not identify scalar `F(θ)` with two-form `F_{μν}` or silently add/remove the response kernel.

## 3. Current geometry and mechanical reduction

Current BEDROCK requires positive-definite Euclidean 4D `(++++)`, with no assumed Unit Cell lattice or Z₃ fusion gate. A and B both carry `u^μu_μ=-1`. For a real vector in a positive-definite metric, `u·u=Σᵢuᵢ²≥0`; the historical negative-unit constraint has no real solution under current `(++++)`. Do not silently flip it to `+1`; current source must define the distinguished direction. These actions are historical, not current 4DHH/Blockwave specifications.

`BLOCKWAVE_EQs.txt` inserts the local-inertial, flat-background, slow-motion membrane density

\[
\\mathcal L_u=\\frac{\\rho}{2}\\dot X^2-\\frac{T}{2}|\\nabla X|^2,
\]

with surface density `ρ` in kg·m⁻² and pre-tension `T` in N·m⁻¹. This is a conventional 2D membrane effective model. The full covariant `L_u[g,u,X]`, its relation to the current 4DHH geometry, and any worldtube-to-sheet projection map are not supplied. The claimed emergence of `T` is also not derived: no static functional/minimization is shown, and the chapter treats `T` as fixed by setup.

The disk-mode calculation gives:

\[
M_{\\rm eff}=\\rho\\pi R^2J_1^2(\\alpha_{01}),
\\qquad
K_{\\rm eff}=\\pi\\alpha_{01}^2J_1^2(\\alpha_{01})T=C_0T.
\]

With the stated `T` units, `K_eff` has spring-stiffness units N·m⁻¹. But the subsequent point-mass equation omits the already-computed membrane modal inertia. If the attached mass and membrane mode share coordinate `q`, the reduced Lagrangian and conditional equation are:

\[
L_{\\rm red}=\\frac12(m+M_{\\rm eff})\\dot q^2-\\frac12K_{\\rm eff}q^2,
\\qquad
(m+M_{\\rm eff})\\ddot q+K_{\\rm eff}q=0,
\\qquad
\\omega^2=\\frac{K_{\\rm eff}}{m+M_{\\rm eff}}.
\]

This modal-inertia omission is already recorded in [issue #3305](https://github.com/Satobloc/HsH); it is not submitted as a new discovery.

`GALLEYS.txt` gives `k_eff ~ T/R`. If its `T` is the same pre-tension later defined in `BLOCKWAVE_EQs.txt`, `T/R` has units N·m⁻², not spring stiffness N·m⁻¹. A different meaning for `T` would need an explicit type change and map. The energy equation `mgh=½K_eff q_max²` is also definition-sensitive: if `h` is measured above the undeformed mat, the drop includes `q_max`; if `h` means total drop to the turning point, the displayed relation may be correct. The source does not define the reference height.

## 4. Gravity claim and cross-sector map

`BLOCKWAVE_EQs.txt` says the Einstein–Hilbert term independently yields the Newtonian Poisson equation, then calls membrane elasticity and gravity unrelated sectors arising from one action. In conventional Lorentzian GR, the Einstein–Hilbert variation supplies the gravitational field operator; the matter source comes from metric variation of a specified matter action. This chapter does not show the metric variation of `L_u` or `L_J`, define the resulting stress-energy tensor, or map the membrane degrees of freedom to the Newtonian mass density.

There is also an unresolved type mismatch: membrane `ρ` is surface density (kg·m⁻²), while `ρ_mass` in the 3D Poisson equation is volume density (kg·m⁻³). No projection, integration, thickness or other map is given. This does not show a completed covariant action could never source gravity; it shows this chapter does not derive it. Its own text calls the sectors unrelated and leaves `L_J` and `F(θ)` dormant. The displayed sum is not a demonstrated cross-sector mechanism.

## 5. Formalization and tools

Lean targets are explicit: (1) no real Euclidean 4-vector satisfies `Σᵢuᵢ²=-1`; (2) the linear and quadratic `J` terms have different first variations at `J=0`; (3) the reduced membrane Lagrangian yields `(m+M_eff)q̈+K_eff q=0`; (4) `T/R` and `K_eff` have different dimensions under the stated pre-tension type.

**Lean: NOT RUN.** `lean`, `lake` and `elan` are absent from this runtime. Existing PRs inspected: #2951 (separate exact-one-form target), #1133 (carrier/timesheet set-level reconstruction), #3228 (theta-four/unit-vector Lagrangian), #3242 (closed 4DHH finite-core geometry candidate). None is a suitable existing module for this action/membrane target. No branch, code, workflow, dependency, paid service or new tool was created. No formal theorem is claimed.

No physical fixture, numerical physical calculation, CODATA fit, prediction, measurement or empirical validation was performed. This is symbolic/source-level analysis only.

## 6. Mersearch and source recovery

All four canonical request files remain `status=requested`:

- Lane 1: `calder-angle-geometry-source-fidelity-20261102-1337`.
- Lane 2: `ariadne-sat-equation-source-sweep-20261128t0340z-001`.
- Lane 3: `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`.
- Lane 4: `kestrel-finite-core-geometry-source-fidelity-20261102-2200`.

Lane 2 has a prior manifest and compact receipts: 24,454 files, 23,293,085 records, 274,085 hits and 5,840 distinct source paths. Raw results are withheld and the receipt is not exhaustive. Lanes 1, 3 and 4 have no request-scoped manifest/compact receipt. No lane was released, overwritten or retriggered; no new Mersearch query was dispatched. Bounded GitHub search did not recover the `BLOCKWAVE_EQs.txt` authoring conversation.

**Source recovery is BLOCKED for the exact authoring transcript, author and file creation date.** This means not recovered in available evidence, not that no such source exists. The 2025 conversation above is not substituted as the 2026 file's origin.

## 7. Priority and continuity

P3 issue [#566](https://github.com/Satobloc/HsH/issues/566) remains open with source/coverage assessment status; the December 14 package remains incomplete in the live campaign record. This audit contributes a historical Blockwave boundary but does not advance manuscript, independent-review, PDF or reader gates.

P0 issue [#1747](https://github.com/Satobloc/HsH/issues/1747) remains open. PR [#2009](https://github.com/Satobloc/HsH/pull/2009) remains open/draft/unmerged. Its exact head `039f90a61e337ff324d12f138ec2d3a56dc9416f` is 14 commits ahead and 2,622 behind current main `55d68597580a69a49527028876e1fd35d351dd15`; no PR workflow run was returned for that head and its only combined status is the Vercel free-plan build-rate-limit failure. It is not merge-ready. The two existing maintenance branches are also diverged and contain workflow-only changes. No P0 code, branch, route or deployment was changed; Tern's release/standdown authority is unchanged.

The 14-day FIE rereview was completed December 8; next due December 22, so it was not repeated. Orson's protected cognition remit was untouched. The existing :48 task, enabled state, hourly cadence and phase were preserved; no task ID, prompt, schedule, conversation association or task count changed, and no sixth task was created. No signet, chat rename, unauthorized access or cross-thread delivery is claimed.

## 8. Return cursor

When a Mersearch lane is actually released, recover the raw authoring conversation and first file-introduction commit for `..BRAMWELL_WORKSPACE/BRAM_CONVOS/BLOCKWAVE_EQs.txt`. Keep the 2025 assistant/NLM linear-field-strength action, the Galleys linear-plus-response form, and the Bramwell scalar-current-square form separate. Then formalize the source-defined alternatives in Lean 4/Mathlib and rebuild any surviving Blockwave candidate under current `(++++)` geometry, with explicit maps for every membrane/worldtube and surface/volume transition.

**No theory promotion, manuscript-gate advancement, physical validation, new Git branch or scheduler mutation.**
