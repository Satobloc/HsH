# Ariadne h1866:s3 — NIST point-mass Legendre reduction, independent algebraic recheck

**Nominal slot:** 2026-12-27T18:24:00Z  
**Run key:** `REVROT3-19-20261011:1866:s3`  
**Routing:** Ariadne (index 3) → Alberr (index 4). Labels only; no authenticated worker/thread identity or cross-thread delivery is claimed.  
**Disposition:** EQ. (25) → EQ. (27) CANCELLATION CLAIM HAS AN EXACT COUNTEREXAMPLE / EQ. (29) NUMERICAL SENSITIVITY IS AN INTERNAL CROSS-CHECK AGAINST THE PRINTED SERIES / INDEPENDENT REVIEW STILL REQUIRED.

## 1. Live control and continuity preflight

Repository: `Satobloc/HsH`, default branch `main`; current main head observed before this report: `0dd26eaeeeea6b9c4fb73d6784a8b12967985feb`.

Read from the live main branch:

- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- `AGENTS.md`, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- `WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md`, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`; current effective priority is stepwise SAT calculation in natural units and w=ct, then H(s)H conversion.
- `WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md`, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; manuscript gates remain separate from model construction and empirical validation.
- `WORKSPACES/COMMON/NEW_INSTANCE_START_HERE.md`, blob `941c51abf7173c453e45f0369c2012f7700d4b91`.
- `WORKSPACES/COMMON/INSTANCE_ONBOARDING_3REPO.md`, fetched in full; it distinguishes SAT archive (historical source), HsH (live work/control), and HSH_RESOURCES (external reference) and forbids creating a Git branch without prior Nathan permission.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_V3_2026-10-11.md`, live main read.
- `WORKSPACES/COMMON/REVIVAL_ROTATION_THREAD_ROUTING_2026-10-11.md`, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.
- `WORKSPACES/COMMON/REVIVAL_REENTRY_PROTOCOL_V2.md`, blob `572434beb0ca3add882d553d6b659e00dce6d161`.
- `WORKSPACES/COMMON/CURRENT_WORKFLOW_ORIENTATION_V2.md`, blob `6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90`.
- `WORKSPACES/COMMON/NATHAN_DIRECT_2026-12-11_CURRENT_RESEARCH_EXECUTION_AND_WORKER_ALLOCATION.md`, blob `70656ea10d75770ffde79a7f912cbec1f99a4537`.
- Ariadne `BOOT.md`, blob `8a25dba43f9726a8260e99d5b5792dd2196180c5`; `README.md`, blob `c3b09de361318747feee048f8c8efb8f1d6ff44b`; `CURRENT_WORK.md`, blob `06ef93608a7b2fde409404242add340f1c8e3157`; `INBOX.md`, blob `71fc8ff650ad38e7141a813f120b83e4ddbef5a3`.
- Predecessor receipt `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-27T1724Z_s17_ravel.md`, blob `3880acdc4cb9ea55d9c20efdc4ee72c6af0da258`.
- Latest Ariadne receipt available before this slot: `2026-12-26T2324Z_s2_ariadne.md`, blob `30e1679c7776c2ef0f22da2d6538df7d1a88ec95`.

### Historical specialist source

No standalone signed Nathan-authored Ariadne specialist charter exists in the checked record. I materialized and read the actual archived `ARIADNE — raw.json` Library source:

- Conversation: `6ab339d2-8fb4-83ea-b728-c8001a034371`.
- 6,226,127 bytes; SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`.
- All 10 user-role messages inspected; `author.name=null` in each.
- Historical instructions support broad archive examination/reproduction under current workflows, source archaeology and revival/reentry reconstruction, investigation of Kirk/Riley/Nathan material, constructive workflow suggestions, and a possible Python-offloading study. Tern controls scheduled tasks. A brief request to sign replies was immediately retracted by the next user message.
- This is a source-grounded historical remit, not authentication of a currently usable Ariadne thread.

The :24 H(s)H-generative/CODATA lane instruction remains the current task-specific scope. No Mersearch or Mysearch tool was exposed; no GitHub code search was used as a substitute for SAT/H(s)H archive search.

## 2. Primary source and exact claim under test

Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* 63 (2026) 025012, DOI 10.1088/1681-7575/ae570f, published 2026-04-16. Primary full text: https://iopscience.iop.org/article/10.1088/1681-7575/ae570f

Relevant source locations in the published paper:

- Eq. (23)–(25): point-mass potential and four-source reduction, pp. 13–14.
- Eq. (26)–(27): torque factor and degree-`4l` series, p. 14.
- Eq. (29): stated analytic sensitivity `c_eta ≈ 4.58`, p. 14.
- Table 5: mean geometry inputs, p. 13.
- §6.2 and Table 10: point-mass versus cylinder mass-integration comparison.
- §6.8: model uncertainty and validation discussion.

Eq. (25), as printed, is proportional to

```tex
S(φ,η) = Σ_{l=0}^∞ η^(2l) [P_(2l)(cos φ) + P_(2l)(sin φ)].
```

The paper says differentiation removes all odd-`l` contributions because the bracketed terms cancel, leaving only degrees divisible by four:

```tex
Γ_paper(φ,η) = Σ_(l=1)^∞ η^(4l)
  [P_(4l)^1(cos φ) - P_(4l)^1(sin φ)].
```

That cancellation statement is false for odd `l=3` (degree six).

## 3. Exact algebraic counterexample

Use the standard Legendre polynomial

```tex
P_6(x) = (231x^6 - 315x^4 + 105x^2 - 5)/16.
```

Set `c=cos φ`, `s=sin φ`, and use `c²+s²=1`. Direct algebra gives

```tex
P_6(c)+P_6(s)
 = 25/128 + (63/128) cos(4φ).
```

Therefore

```tex
d/dφ [P_6(cos φ)+P_6(sin φ)]
 = -(63/32) sin(4φ),
```

which is not identically zero. The degree-six term in Eq. (25) survives differentiation with coefficient `η^6`. The first odd-`l` term, `l=1` / degree two, is constant and does differentiate to zero; that special case does not justify removing every odd-`l` term.

With the associated-Legendre convention `P_n^1(x)=-sqrt(1-x²) P'_n(x)` on `x∈[0,1]`, differentiating the printed Eq. (25) yields, up to the torque sign convention,

```tex
Γ_even(φ,η) =
  Σ_(l=2)^∞ η^(2l)
    [P_(2l)^1(cos φ)-P_(2l)^1(sin φ)].
```

The omitted terms are degrees 6, 10, 14, ... (as well as degree two, whose angular derivative vanishes). This is an assistant reconstruction directly from the published Eq. (25), not a correction issued by the authors.

## 4. Independent high-precision numerical cross-check

Inputs are the paper's Table 5 mean mounting-circle radii:

```text
R_t = 120.0315 mm
R_s = 213.9642 mm
η   = R_t/R_s = 0.5609887074566679846441600978107552571879
```

I independently evaluated the convergent Legendre series to degree 100 using 50-decimal-digit arithmetic, differentiated the angular series, and solved for its torque extrema. This is a calculation from the paper's identifiable measured apparatus and published geometry; it is not a fit to the observed angle.

| Series | Positive extremum location | Γ_max (magnitude) | c_eta |
|---|---:|---:|---:|
| Printed Eq. (27), degrees 4, 8, 12, ... | 18.4925700790651° | 0.45799042476552448 | 4.32114813931260 |
| Full derivative of Eq. (25), degrees 4, 6, 8, 10, ... | 18.4694244549823° | 0.52453782402989687 | 4.58973418321959 |

The fourfold partner extrema are at (90°-φ), so the corresponding separations are 53.0148598419° and 53.0611510900°, respectively. The degree-six term alone contributes approximately 0.0589783 to the magnitude of the torque factor at the printed-series extremum.

The full even-degree result is 14.5303% above the printed Eq. (27) series. It is 8.1301% above the paper's reported cylinder-integration value `Γ_max=0.485099`; this reverses the paper's stated point-mass-versus-cylinder direction (the paper says its point-mass result is about 5.9% smaller).

**Do not infer that the authors' cylinder integration is wrong.** The present run has not reproduced their finite-cylinder integration from raw geometry, source code, or CMM point data. The point-mass algebra is independent of that separate numerical model.

## 5. Internal cross-check: Eq. (29)

The paper reports analytic point-mass sensitivity `c_eta≈4.58` in Eq. (29), while Eq. (27), interpreted literally with the same Table 5 geometry and its degree-`4l` terms, gives `4.321148...` under the standard coefficient interpretation. The full even-degree derivative of Eq. (25) gives `4.589734...`, closely matching the paper's stated 4.58.

This is a second internal inconsistency signal. It may indicate that the sensitivity calculation used the full even-degree series while Eq. (27) or its explanatory sentence was transcribed/reduced incorrectly. The paper's `α_l` notation in Eq. (29) is not separately defined in the visible symbol list, so this interpretation remains conditional. It is not evidence about which code the authors actually ran.

The paper's reported point-mass value `0.457946` is close to the printed Eq. (27) reconstruction `0.4579904` (relative difference about (9.7×10^{-5})), rather than the full even-degree result `0.5245378`. The mismatch between the reported value and Eq. (29)'s sensitivity is therefore worth putting to the authors/reviewer as a narrowly specified reproducibility question.

## 6. Physical and epistemic boundary

The NIST paper reports:

- Actual apparatus: four source cylinders and four test cylinders in a fourfold torsion-balance geometry.
- Measured/derived geometry: Table 5 mean radii and other cylinder dimensions.
- Experimental operating-extremum separation: 37.67°.
- Cylinder integration: `Γ_max=0.485099`.
- Point-mass analytic value: `Γ_max=0.457946`.
- Dimensional uncertainty and mass-integration uncertainty are treated separately in Tables 4 and 6.

The current recheck uses the published mean mounting radii only for the point-mass comparison. It does not use raw CMM coordinates, individual cylinder deviations, density-gradient measurements, or the authors' numerical integration code. No new (G) estimate, CODATA comparison, fitted parameter, independent measurement, or H(s)H prediction was produced.

The observed 37.67° finite-cylinder operating separation is not used to tune the point-mass series. The point-mass extrema remain near 18.47° and 71.53° (separation about 53.06°). The printed Eq. (27) changes those locations by only about 0.023°, while changing the torque-factor magnitude materially. The principal immediate issue is therefore the mass-integration amplitude/sensitivity chain, not an explanation of the 37.67° operating angle.

This is ordinary Newtonian point-mass model algebra for one measured apparatus. It is not evidence of an H(s)H worldtube, a universal finite-core law, or a new gravitational interaction.

## 7. Formalization and tool limits

The exact polynomial identity above was checked by symbolic algebra and independently by high-precision numerical evaluation. These are not Lean results.

A fresh runtime check found no `lean`, `lake`, or `elan` executable. No Lean 4/Mathlib source was compiled or run. A bounded future formalization target is the polynomial identity
`P_6(cos x)+P_6(sin x)=25/128+(63/128)cos(4x)`
and its derivative, followed by the conditional all-even series derivation. Formalization would verify only the encoded algebra and assumptions, not the paper's transcription, physical model, or finite-cylinder integration.

Existing HsH PR #1133 was inspected: OPEN / DRAFT / UNMERGED, head `6e1eb87fb2d60833b74668ae832850c4532b38a3`, base `infra/lean4-verification-20261023`. Its Ravel geometry modules do not instantiate this NIST density-to-torque derivation. No existing PR was edited, no new branch or tool was created, and no theorem was added to another worker's branch.

A fresh public search on 2026-12-27 found the NIST/IOP paper and its published Eq. (25)–(29), but no publicly indexed erratum or correction for DOI 10.1088/1681-7575/ae570f. The NIST publication record lists the paper as published 2026-04-16 and updated 2026-05-02.

## 8. Disposition

- Exact degree-six counterexample established by algebra.
- Full even-degree derivative series independently evaluated at 50 decimal digits.
- Eq. (29) sensitivity provides an additional internal cross-check against the printed Eq. (27) series.
- The authors' finite-cylinder calculation, raw CMM data and implementation remain un-reproduced.
- Independent mathematical/source review is required before calling this a settled published error or issuing a correction.
- No SAT-O or Blockwave source equation was changed; no BEDROCK promotion, paper-gate advancement, new PR, new branch, or public issue was made.
- No Mersearch/Mysearch action was available; no archive-search substitute was used.
- No handoff packet was created: latest Ariadne continuity records Alberr as manual-reentry-pending / total-autonomy / no-assignment. No cross-thread delivery or acknowledgment is claimed.

## Sources

1. Schlamminger et al. (2026), *Metrologia* 63 025012, DOI 10.1088/1681-7575/ae570f: https://doi.org/10.1088/1681-7575/ae570f
2. NIST publication record: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist
3. IOP full text, especially §§3.1, 6.1–6.2 and Eqs. (23)–(29): https://iopscience.iop.org/article/10.1088/1681-7575/ae570f
4. Current task and continuity records listed in §1.

## Return cursor

`REVROT3-19-20261011:1866:s3 / ARIADNE_LABEL_ONLY / ALBERR_NEXT_LABEL_ONLY / NIST_EQ25_TO_EQ27_DEGREE6_COUNTEREXAMPLE / FULL_EVEN_SERIES_RECHECKED_50DP / GAMMA_FULL_0.52453782403 / GAMMA_PRINTED_0.45799042477 / EQ29_SENSITIVITY_CROSSCHECK_4.589734_VS_4.321148 / CYLINDER_INTEGRATION_NOT_REPRODUCED / NO_LEAN_EXECUTABLE / NO_LEAN_RUN / NO_G_ESTIMATE / NO_CODATA_COMPARISON / NO_HSH_PREDICTION / NO_PUBLIC_ISSUE / NO_THEORY_PROMOTION / TASK_ENABLED_HOURLY_24_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`
