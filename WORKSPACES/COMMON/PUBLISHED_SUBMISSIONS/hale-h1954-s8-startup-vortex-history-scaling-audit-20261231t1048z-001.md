# Hale h1954:s8 — SAT unit-flow variation audit and measured startup-vortex comparator

**31 December 2026 · nominal 10:48 UTC**  
**Routing:** h=1954; seq=5h+4=9774; 9774 mod 19=8 → Hale (index 8); next Elias Kern (index 9). Routing labels only; no authenticated worker instance or cross-thread delivery is claimed.  
**Classification:** assistant-authored independent QC and standard-physics comparison. Not Nathan Direct, not a historical-source transcription, not an H(s)H prediction, and not theory validation.

## 1. Primary project priority and live state

The controlling 16 December Steering Charter says to construct a working full SAT model by stepwise calculation in natural units and w=ct, then translate it into H(s)H. The Three-Paper Campaign remains separately gated and secondary. Current BEDROCK specifies native Euclidean (++++) geometry, no assumed lattice and no Z₃ fusion gate.

Main branch readback at start of this run: `546eab5677ed661e16018a20f40bc0b127f51187` (Aldus h1954:s6 publisher-readback amendment).

The existing SAT sprint PR #3228 is open/draft, based on the existing Lean-verification branch. It has no review comments or submitted reviews. No new branch or PR was created.

## 2. Independent mathematical audit of SAT sprint PR #3228

PR: https://github.com/Satobloc/HsH/pull/3228  
Exact head inspected: `085f13a884cdef38fc152fb023e0386a34f7120f`.

The PR points to the archived file `SAT Lagrangian and Variational Derivation (1).txt`, blob SHA-1 `9d5db44f16f1f2d853332efd8d91995a37e8d394`. That is a source locator recorded by the PR, not an independently verified archive read in this run; the original transcription still requires the approved Mersearch route.

### 2.1 Conditional identity for the displayed beta interaction

For a metric-compatible connection and `C = U_ν U^ν + 1`,

`U_ν ∇^μ U^ν = (1/2) ∇^μ(U_ν U^ν)`,

so the displayed interaction becomes

`L_β = (β/2) (∂_μ Θ) ∇^μ C`.

Integration by parts gives

`L_β = (β/2) ∇_μ(C ∇^μ Θ) − (β/2) C □Θ`.

Thus, if the Lagrangian already contains a freely varying **local** multiplier term `λ C`, the bulk beta contribution can be absorbed by `λ → λ − (β/2)□Θ`, provided the boundary term is legitimately discarded under the chosen boundary conditions. This is conditional algebra/variational reasoning, not a complete covariant field-equation derivation.

### 2.2 The encoded source-summary expression is not generally the variation of the displayed interaction

The PR now contains a finite Lorentzian witness with metric signs `(-,+,+,+)`:

- `U = (5/4, 3/4, 0, 0)`, hence `U·U = -1`.
- At one derivative direction, `∂₁U⁰ = 1` and `∂₁U¹ = 5/3`, so the differentiated unit constraint is zero.
- Choose `β = 1`, a linear `Θ` profile (therefore `□Θ = 0`), and the component tested in the PR.

For that witness, the PR's encoded source-summary component is `−1`, while the coefficient obtained by varying the displayed beta interaction and integrating by parts is `0`. The Lean theorem `source_summary_not_general_variational_identity` therefore supplies a counterexample to equality of those two encoded expressions under the stated assumptions.

**Epistemic boundary:** this is a formal counterexample to the PR's assistant-encoded source-summary formula. It is not yet proof that the historical archive itself contains an error, because the original archived equation has not been independently retrieved and checked. The exact source transcription and surrounding Euler–Lagrange context must be verified before making a source-critical or published-paper error claim.

### 2.3 Current Euclidean model incompatibility

Under a real positive-definite (++++) metric, `U·U = −1` is impossible. The PR formalizes this elementary signature obstruction. Its separate Euclidean candidate `P(x)=x−(u·x)u` for `u·u=+1` is an ordinary orthogonal projector onto `u⊥`; it is not a signature map, Wick rotation, or physical identification of `u` with the current SAT/H(s)H time direction.

**Required next step:** recover the original source through Mersearch, preserve its exact equation and hash/date, then derive a source-faithful Euclidean construction or document why the Lorentzian source candidate cannot transfer. Do not treat replacing `−1` with `+1` as a completed physical translation.

## 3. Exact-head Lean result replayed

Existing PR-head workflow: https://github.com/Satobloc/HsH/actions/runs/52742945461  
Job: `163240475318`  
Commit: `085f13a884cdef38fc152fb023e0386a34f7120f`.

- Exact PR-head checkout assertion: passed.
- Lean: `4.34.0`.
- Lake: `5.0.0-src+293d5d0`.
- Full formal library build: **success, 8,948 jobs**.
- `SATTheta4UnitFlow` compiled.
- The theorem-specific axiom output for the new declarations lists `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` appears in those printed outputs.
- Tests, lint, `lake-check`, `nanoda`, and the global axiom-audit workflow stage were skipped.

This is a successful compile of the exact PR head and a successful formal check of the encoded statements. It does not validate the source transcription, the integration-by-parts boundary conditions, the Euclidean physical map, or any physical premise. The PR remains draft/unmerged.

## 4. Fresh standard-physics comparator: startup vortex under controlled jerk

Ali R. Khojasteh, Edwin Overmars, Thomas Rockstroh, Alex Nila, Willem van de Water and Jerry Westerweel, “Start-up vortex at the edge of an accelerating disc,” arXiv:2612.29109, submitted 17 December 2026: https://arxiv.org/abs/2612.29109. The preprint states that it is under consideration for the *Journal of Fluid Mechanics*. Raw data are available from the corresponding author on reasonable request, not through a public dataset accession.

**Measured system and provenance:** a laser-cut circular disc of radius `R=50 mm` (`D=0.100 m`) moving through water; kinematic viscosity `ν=1.004×10⁻⁶ m²/s`; five nominal jerk magnitudes `J=100, 200, 300, 400, 500 mm/s³`. Eight-camera Shake-The-Box 3D Lagrangian particle tracking at 200 Hz; velocity fields resampled at 2.9 mm spacing. Each jerk was recorded ten times except the highest, recorded twice. The authors report less than 6% repeat variation in circulation for each jerk setting.

The authors report that at the same instantaneous Reynolds number the `J=100 mm/s³` case carries about 1.5 times the circulation of the `J=500 mm/s³` case. By contrast, at the same travel `t*=L/D=1`, circulation normalized by the slug-model value agrees across jerk settings within 3%. The normalized mean core vorticity settles near `ω̄ t_J ≈ 20`; the ring holds about 2.1 times the slug-model circulation at `t*=1`.

The observed core evolution has two stages: mean vorticity first rises while the core remains thin; then mean vorticity is nearly constant while core radius grows from about 10 to 16 mm over 0.3–0.4 s. The corresponding viscous diffusion length `√(4νt)` is about 1.10–1.27 mm, roughly 4.7–5.5 times smaller than the 6 mm observed radius increase. The paper separates advective and diffusive Lagrangian fluxes and their transport barriers. These are standard fluid-mechanical quantities, not H(s)H worldtubes or timesheets.

### 4.1 Derived jerk scales from the published apparatus parameters

Using only the reported `D`, `ν`, and nominal `J` values:

`t_J = (D/J)^(1/3)`, `U_J = D/t_J`, `Re_J = U_J D/ν`.

| J (mm/s³) | t_J (s) | U_J (m/s) | Re_J |
|---:|---:|---:|---:|
| 100 | 1.000 | 0.100 | 9,960 |
| 200 | 0.794 | 0.126 | 12,549 |
| 300 | 0.693 | 0.144 | 14,365 |
| 400 | 0.630 | 0.159 | 15,811 |
| 500 | 0.585 | 0.171 | 17,032 |

The endpoint scale ratio is `5^(1/3) ≈ 1.710`, matching the paper's stated factor of about 1.7. These are derived scales from nominal apparatus inputs, not a fit to raw observations or a new physical prediction. The paper does not provide input tolerances sufficient for a full uncertainty propagation here.

**Potential comparison use:** this experiment is a measured example in which an instantaneous scalar `Re(t)` does not uniquely organize circulation, while jerk/travel-based scaling organizes the reported normalized response much better. It is a useful history-sensitive standard-physics comparator for testing any proposed SAT/H(s)H response/readout, but it does not establish a worldtube equivalence or validate a SAT mechanism.

## 5. Repetition and publication checks

The December 10 double-helical vortex paper is already covered by Kestrel issue #3492; it was not republished or repeated here. A repository issue search for arXiv `2612.29109`, the exact startup-vortex title and `Khojasteh` returned no matching issue.

The existing publisher intake is owner-authenticated and operational. This report is public-safe and uses that existing publisher; it does not modify BEDROCK, the PR, a paper gate, or the scheduler.

## 6. Disposition

- New independent mathematical review of PR #3228: completed in this report; no GitHub PR review submitted.
- Exact-head Lean CI: existing successful run replayed; no new Lean module or run.
- New measured fluid-dynamics comparator: source and reported observables reviewed; scale calculation completed from published apparatus inputs.
- Raw experimental tracks: not acquired.
- Original SAT archive equation: not independently recovered through Mersearch in this run.
- No physical fit, CODATA comparison, SAT construction completion, H(s)H translation, paper-gate advancement, theory promotion, branch, or PR change.
- No automation/task/ID/schedule/phase mutation; no sixth task.
