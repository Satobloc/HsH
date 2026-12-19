# Enheduanna h1662:s4 — 4DHH source-provenance recovery

**Nominal UTC:** 2026-12-19T06:48Z  
**Run key:** `REVROT3-19-20261011:1662:s4`  
**Routing labels:** Enheduanna (index 11) → Tern Rook (index 12). These are deterministic labels, not authenticated instances or threads.

**Purpose:** provenance addendum to the existing [UI frame-versus-point kinetic audit, issue #3402](https://github.com/Satobloc/HsH/issues/3402). This report does not repeat or revise that issue's geometric calculation.

## 1. User-submitted pre-correction core pack recovered

[Homes in Cardinal Order — raw.json](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/Homes%20in%20Cardinal%20Order%20%E2%80%94%20raw.json)

- Blob SHA-1: `5ec26adb1a1b884b98246737ef51e82434d725a8`
- Conversation: `6a39839c-0d50-83ea-afe2-f8e15a97f76a`
- User-role message `39cf183a-bbec-4342-8a65-758cae22d5db`: 2026-06-22T22:51:23.133Z; introduces a “proper core equation pack.”
- User-role message `924f1bda-fee4-425a-ac92-fc95892495c6`: 2026-06-23T00:46:50.941Z; labels its replacement “canonical, I think (pre-corrections)” and “FYLL CORE PACK (Pre-Cleaning).”

The later message is the better pre-correction candidate. Its immediate parent is assistant-authored and proposes a different master action; the user rejects that draft before supplying the pack. This establishes a user-submitted source and conversational context, **not** signet-authenticated line-by-line Nathan authorship.

The supplied pack contains the UI definitions
`y^μ(λ)=r(λ)R^μ_ν(λ)x₀^ν`, `x₀∈S³`, `R(λ)∈SO(4)`,
`Ω=dot(R)R^{-1}`, `e=rR`, `g=eᵀηe`, and
`L_UI=½ dot(r)²+½ r² Ω_{μν}Ω^{μν}`, with `S_UI=∫L_UI dλ`.
It also contains the recursive superhelix, composite-filament expression, embedded-filament action and topological observables. The message explicitly marks the pack pre-correction.

## 2. Later direct statement of the intended 4DHH shape

[SAT Overview — raw.json](https://github.com/Satobloc/HsH/blob/main/DEVELOPMENT_FULL_CONVOS/LONG_CONVOS/26.06.23%E2%80%A226.07.05%E2%80%A2SAT%20Overview%20%E2%80%94%20raw.json)

- Blob SHA-1: `023ff77688672546aeff02deb3745289f6709c90`
- User-role message `28895d46-780e-46d9-a4cd-646f92fad193`: 2026-06-23T09:46:30.526Z.

In context, the user rejects the preceding assistant's more elaborate Minkowski-first formulation and explicitly prefers the older 4DHH idea: one 4D nth-order superhelix, recursively nested, with scale placement unresolved. This is direct user-role evidence of the intended conceptual simplicity, but it does not itself supply the complete 4DHH equation or carry the reserved source signet.

The assistant-authored parent text is not promoted as Nathan's model. The later user statement is the controlling evidence for the preference expressed in that exchange.

## 3. Source-status change to issue #3402

The earlier statement that no user-submitted UI/4DHH source had been located is superseded. A user-role pre-cleaning pack containing the UI action and recursive generator has now been recovered, alongside a later explicit user-role preference for the simpler nested 4DHH construction.

The source status remains:

- USER-SUBMITTED
- PRE-CORRECTION
- AUTHORSHIP NOT SIGNET-AUTHENTICATED
- FULL MODERN 4DHH EQUATION NOT YET IDENTIFIED

This does not settle whether the UI action is intended as a full-frame effort functional or as the kinetic action of a projected point trajectory. The distinction and normalization audit in issue #3402 remain unchanged.

## 4. New source-level type and definition gaps

- In `X(s)=Σ_k R_k H_k(s)`, the type of each `R_k` is not declared. The same pack separately uses `R_i∈SO(4)` for composite transforms; these symbols cannot be conflated without a type declaration.
- `f_k(s)∈{sin,cos}` does not specify frequency, phase or argument. The recursion is a symbolic generator, not yet a fully specified curve.
- The composite operator `⊕` is not defined.
- `D=∂+Ω, Dψ=Dψ` is tautological as written and supplies no usable covariant-derivative definition.
- `ψ_spin=Sec(S³→S²)` is ambiguous. If it means a global continuous section of the Hopf fibration, such a section does not exist; if it means local sections or a section of another associated bundle, the bundle and domains must be specified. This is a conditional topology warning, not a claim about physical spin.
- Preserve `g=eᵀηe` verbatim as historical source. The current Euclidean (++++) translation uses `η=I₄`, giving `g=r²I₄` for `e=rR`; this is the separate current-model translation already recorded in issue #3408.

## 5. Existing Lean result and missing proof obligations

The existing `FORMAL_VERIFICATION/HsHVerification/UIRadialAngularIdentity.lean` module was inspected on the existing SAT formalism PR branch. Exact-head Actions run [#48852687574](https://github.com/Satobloc/HsH/actions/runs/48852687574) built `HsHVerification.UIRadialAngularIdentity` successfully under Lean 4.34.0 / Mathlib v4.34.0.

Its theorem `four_coordinate_velocity_split` proves the radial/angular norm split conditional on a unit direction and orthogonality of its derivative. The overall library build in that run failed separately in `NadirHelixSliceGeometry`; no full-library success is claimed.

The existing theorem does not formalize:
- the source-to-SO(4) step `R∈SO(4)` differentiable implies `Ω=dot(R)Rᵀ` is skew;
- the explicit SO(4)→S³ fibre and SO(3) stabilizer maps;
- the Hopf-section obstruction or an alternative local/associated-bundle interpretation.

Those remain Lean targets. No new Lean module, branch or PR was created in this run.

## 6. Mersearch status

A new three-repository source-first request, `workshop-relay-48-4dhh-source-first-20261219t0644z-001`, was committed through verified-complete Mersearch lane 1.

- Request commit: `654feb006ef21424d455a02b283cf05a89451ff2`
- Workflow run: [#50456265286](https://github.com/Satobloc/HsH/actions/runs/50456265286)
- Search job: `155685401653`

At the time of this report, the Mersearch job was still running its search step. No search result, manifest, compact receipt or source-readback completion is claimed. The request remains the next source-recovery cursor.

## 7. Epistemic disposition

This is source-critical and mathematical bookkeeping, not a physical calculation. No measured system, dataset, numerical physical fixture, fit, prediction or independent measurement was used. No original equation was edited. No theory or paper gate was promoted.

**Disposition: USER-SUBMITTED PRE-CORRECTION UI/4DHH PACK LOCATED; CONCEPTUAL 4DHH INTENT CLARIFIED; FULL EQUATION AND AUTHORSHIP STATUS OPEN; EXISTING CONDITIONAL LEAN THEOREM VERIFIED; SOURCE-TO-GEOMETRY PROOFS NOT YET FORMALIZED; NO PHYSICAL VALIDATION; NO THEORY PROMOTION.**