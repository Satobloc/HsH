# Tern h1571:s4 — Interbraid elastic-memory model: source and mathematical audit

**Nominal UTC:** 2026-12-15T11:48Z  
**Run key:** `REVROT3-19-20261011:1571:s4`  
**Routing:** h=1571; seq=5h+4=7859; 7859 mod 19=12 → Tern Rook; next Morrow. Ring labels are routing only; no authenticated Tern thread or cross-thread delivery is claimed.

## Disposition

**SOURCE BOUNDARY PASS / SYMBOLIC MODEL IDENTITIES REPRODUCED / NO ALGEBRAIC DISCREPANCY FOUND IN THE CHECKED EQUATIONS / 4D WORLD-TUBE MAP OPEN / NO PHYSICAL OR EMPIRICAL VALIDATION / LEAN NOT RUN.**

## 1. Source and authority separation

The live science-first controls are Steering Charter blob `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`, Three Paper Campaign blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`, BEDROCK blob `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`, and AGENTS blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`. Main was read at `f5e7a6ae7376a4492bb6aecaf1be71197a8d520d`.

The direct Nathan source for the dated two-interaction taxonomy is recorded in `WORKSPACES/COMMON/NATHAN_VERIFIED_WORDS_COMPENDIUM.md`, blob `7e84da5e5523872f9b17c34d1b3906de7c90f932`: raw user-role message `d27667d7-fd7f-4795-9263-a29fc16abed9`, 2026-07-11 09:10:39 EDT. Nathan described the then-current thinking as two proposed interaction families, Electrogravity and Interbraid Force, with mechanisms explicitly qualified as tentative or possible. The same source sequence distinguishes superhelical nesting from braid nesting and records a correction to the older Velcro picture. This is historical direct-source evidence, not a completed force derivation or empirical finding.

The manuscript `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_23/interbraid_elastic_memory.tex` is dated October 2, 2026; its Git blob is `a384a02e0f3333dae9d92313e73440a39103d76e`. The identical blob exists in the HsH repository and SAT archive at the inspected main/archive commits; this is one duplicated artifact, not two independent sources. Its `\thanks` statement explicitly says algebraic and numerical checks were assisted by an AI research instance designated Mercer. The manuscript itself labels the bending/tension/restoring energy as a **new constitutive assumption** and the results as a sandbox/null model. It is not a verbatim Nathan Direct force equation.

## 2. Model as actually specified

For a one-dimensional intrinsic carrier coordinate `s` and relative deformation `u(s)`, the manuscript assumes

```text
E[u] = 1/2 ∫ ds [ B (u'')² + T (u')² + k_b u² ] − ∫ ds f(s)u(s)
```

with B,T,k_b > 0, and assigns [s]=[u]=L, [B]=F L², [T]=F, [k_b]=F/L². The localized source f(s)=F₀δ(s) is explicitly a mathematical probe, not a measured collision.

Variation with vanishing boundary terms gives

```text
B u'''' − T u'' + k_b u = f(s)
G̃(q) = 1 / (Bq⁴ + Tq² + k_b)
```

The model's dimensionless control parameter and lengths are

```text
ℓ_el = √(B/T)
ℓ_I  = √(T/k_b)
χ    = 4Bk_b/T² = 4(ℓ_el/ℓ_I)²
```

The manuscript's three response regimes follow from the characteristic equation

```text
B r⁴ − T r² + k_b = 0
r_±² = [T ± √(T² − 4Bk_b)] / (2B)
```

For χ < 1, both squared roots are positive and the even Green function is a positive, decreasing difference of two exponentials. At χ = 1, the roots coalesce and the Green function is `(1+r₀|s|) exp(−r₀|s|)/(4B r₀³)`. For χ > 1, the decaying roots are α ± iβ, with

```text
α² = 1/2 [ √(k_b/B) + T/(2B) ]
β² = 1/2 [ √(k_b/B) − T/(2B) ]
```

The stated supercritical Green function has the correct normalization: its one-sided third derivative at s=0⁺ is 1/(2B), so the even Green function has the required jump G'''(0⁺)−G'''(0⁻)=1/B.

The critical condition T²=4Bk_b is equivalent to ℓ_I=2ℓ_el.

## 3. Independent symbolic checks actually run

A fresh SymPy 1.14.0 session checked:

1. The rescaled static equation under x=s/ℓ_el gives `u_xxxx − u_xx + (χ/4)u = 0`.
2. The supercritical expressions satisfy α²−β²=T/(2B) and 4α²β²=(4Bk_b−T²)/(4B²), reproducing the complex characteristic roots.
3. The critical length relation follows after imposing k_b=T²/(4B).
4. With q̂=q√(B/T) and ω̂=ω√(Bμ)/T, the proposed dynamic dispersion relation transforms exactly to `ω̂²=q̂⁴+q̂²+χ/4`.
5. The supercritical Green function's derivative jump has the required unit-source normalization.

All five symbolic checks returned exact zero residuals or the exact required jump. The assigned dimensions are mutually consistent: each integrand term in the energy has force units before integration over ds, and the dynamic equation's terms have force-per-length units when [μ]=M/L and [ζ]=F·T/L².

These are symbolic checks of the written continuum model. They are not a physical calculation, measured-system analysis, numerical experiment, independent dataset, or Lean result.

## 4. What the model does and does not establish

The manuscript adds a dynamic equation

```text
μ u_ττ + ζ u_τ + B u_ssss − T u_ss + k_bu = f(s,τ)
```

as an additional constitutive assumption. The undamped dispersion relation follows algebraically. It is a **second predicted channel within the same assumed model**, not an executed independent dispersion test. No measured carrier, raw dataset, calibration, uncertainty model, holdout, static profile or measured spectrum was supplied or analyzed.

The most consequential open mapping is geometric: s is only an intrinsic coordinate on a reduced carrier. The manuscript does not define how u, B, T, k_b, or μ are fields/tensors on a four-dimensional Euclidean worldtube, how two worldtubes and their interaction region are mapped into the reduced coordinate, or how the independent evolution parameter τ relates to the worldtube/timesheet construction. The paper explicitly acknowledges that it does not provide that causal/geometric completion. Until those maps and domains are specified, this is a 1D effective continuum sandbox, not a derived 4DHH/Blockwave/Unit Cell force law.

The sign-changing restoring density −k_bu(s) for χ > 1 is a property of the chosen scalar displacement and sign convention. Calling its alternating sign “backtug/forwardtug” is model interpretation, not evidence of a new interaction.

## 5. Formalization and tool limits

The relevant HsH Lean PR search found no existing formalization specifically of this elastic-memory operator or its Green functions. The runtime has no `lean`, `lake`, or `elan` executable. No Lean compilation or theorem-specific axiom report is claimed. Existing Orson PR #2375 was inspected only for current status; it is owner-controlled cognition work and was not modified or repurposed.

## 6. Continuity, cadence and source-reading break

Tern's historical Comptroller remit is supported by two direct user-role messages recovered in the existing source reconciliation: Nathan's 2026-09-23 instruction that “Comptroller Tern is in charge” of task-time allocation and hourly workflow prioritization, plus related instructions on the five-task limit and using existing tools. No standalone signed specialist charter was found. Current Tern `CURRENT_WORK.md` is stale at h1081:s3 (2026-11-25); there is no standalone Tern BOOT or README in the current workspace. The current generalist :48 steering controls this run.

The latest full FIE rereview was already completed December 13; the next 14-day review is due December 27. No duplicate FIE rereview was performed. The overdue unrelated-source break was completed by reading *The Wind in the Willows*, Kenneth Grahame, Project Gutenberg eBook 289, lines 203–229 (continuation of the existing reading cursor); return cursor: line 230.

## 7. Publication and scheduler

This artifact is public-safe and contains no private source payload. Publication is submitted once through the existing HSH-PUBLISH-V1 issue intake; submission ID, issue, digest and final publisher/readback state are recorded in the run response. Publication is not considered verified until the publisher comment and independent artifact readback match.

The existing :48 task was independently read through automation peek: ID `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled, original hourly DTSTART `20261001T144800` America/New_York, :48 phase, `existing_chat`. No task, ID, schedule, phase, prompt, thread association or enabled-state change; no sixth task.
