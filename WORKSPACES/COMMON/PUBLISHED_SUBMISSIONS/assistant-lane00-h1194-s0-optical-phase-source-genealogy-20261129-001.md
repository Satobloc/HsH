# Optical-kink source-role genealogy — source-fidelity addendum

**Run key:** `REVROT3-19-20261011:1194:s0`  
**Selected ring label:** Alberr (routing label only; no authenticated Alberr thread or authorship claim)  
**Next ring label:** Mira  
**Status:** source-fidelity addendum; no physical prediction, theory promotion, or paper-gate advancement.

## Executive finding

The archived optical-kink record contains several different, assistant-generated quantities that were later placed close together in prose:

- a finite-path calculation reported as approximately `1.48 rad`;
- the same result described as approximately `0.24 λ` (a fraction of a wavelength, not `0.24 rad`);
- a separate arctan-profile calculation whose prose says `0.239 rad` although its displayed code returns about `9.513`;
- a later `0.246 rad` “phase snap” associated with `B = 3/(4π)`;
- a worksheet that restates `0.24 ± 0.02 rad` as a sight-unseen value.

These are not interchangeable quantities and do not share a demonstrated derivation. The `0.246 rad` claim is not a Nathan Direct equation: in the April 2026 raw conversation it appears inside a user-role message that transcludes earlier assistant material. The outer message role is therefore not sufficient for inner authorship attribution.

This addendum extends, rather than repeats, the existing Tern Rook optical-kink audit and BP-SRC-002 phase-shift audit.

## Source genealogy and custody

| Source | Date / identity | What it establishes |
|---|---|---|
| `SAT_CONVOS_16/...LAB 1_ Validation Lead — raw.json` | Embedded messages 2025-06-22/23; HsH mirror commit `a3684ba3f39b71622f31fa59ac2d85daa63f6287`; blob `f163d2c2ba19ca0ed1dce34b60051bd8d43b4a35` | Assistant-generated tanh-kink optics draft and later user formatting/publication requests |
| `SAT QR/SATPatch.txt` | SAT archive commit `982911a1cdc34d56091fec52ad80e81ef0b86012` (2025-10-27); blob `540a5936f384371df8a550b1e4f526daee07e836` | Separate arctan-profile formula/code/prose conflict; already audited in prior reports |
| `SAT_CONVOS_4/...Theory of Everything Review — raw.json` | Outer user message `8612648e-e3bd-4404-a3cf-43efdf2a48df`; HsH mirror commit `9f59266de8e09c31f32e3cc0ee348c5de1379c9e`; blob `1cdfa7564599f2f1b80a6f123f111eb02918c87c` | User transclusion containing earlier assistant claims about `B` and `0.246 rad`; not endorsement |
| `30SEP26_DUMP/SAT_optics_finding.txt` | HsH commit `4053a74d31baf2a2f06981e79e85b0b62fec0c7e` (2026-10-01); blob `d4843caa0dff3b1193f3758790d8c8a27802a4aa` | Assistant transcript containing 0.125/0.246 summaries, tables, and later admission that original arrays/phase curves were unavailable |
| `30SEP26_DUMP/SAT_Phase_Shift_Control_Patch.txt` | Header says 2025-05-21; repository commit is 2026-10-01 | Derived control note, not an independent experiment or primary Nathan equation |

The separately named “LABORATORY PHASE-SHIFT INDUCED CONVERSATION DECOUPLING” source was not recovered as a standalone raw file in the inspected repository/Library results.

## Original versus translated propositions

| Layer | Proposition | Attribution / status |
|---|---|---|
| Nathan Direct | Asked for a draft to be cleaned of fabricated affiliations and self-congratulation; later asked whether the result was novel and worth publishing | Formatting and novelty questions, not validation of the physics |
| Assistant reconstruction | `θ₄(x) = (2π/3)(1+tanh(μx))/2`, `Δn(x)=η sin²θ₄(x)`, `Δφ=(2π/λ)∫Δn dx`, with `μ=5 μm⁻¹`, `η=0.02`, `λ=650 nm`, and a finite 20 μm path | Assistant-generated model and parameter choices |
| Assistant reconstruction | Reports first `0.127 rad`, then `1.475 rad` for the same listed parameter set | Unexplained 11.6× result change; no parameter or baseline change documented |
| Assistant reconstruction | Calls `1.48 rad` approximately `0.24 λ` | This is a path-length fraction: `1.475/(2π) ≈ 0.2348 λ`, not `0.24 rad` |
| Assistant reconstruction | Calls `B=3/(4π)` a projection constant and associates it with `0.246 rad` | `B≈0.238732` is dimensionless; no projection map turns it into an angle or optical phase |
| Proposal | Later opacity/observation-window interpretation | A separate hypothesis; no attenuation or 4D-to-3D readout map supplied |
| Independent measurement | No retained measured optical dataset, apparatus record, uncertainty budget, or independent replication found in this source cluster | Not established |


### Message-level provenance in the June 2025 raw conversation

- `bba636e1-b9e3-48db-a083-73e31afbfce3` (user, 2025-06-22 23:51:02Z) asks whether original simulations exist; `6be0c27b-07a7-49fa-b2de-e569540afcbd` (assistant, 23:51:10Z) says the original arrays/phase curves were no longer present after an environment reset.
- `18c77acf-4cfb-4586-b744-e01c910d3b09` (assistant, 23:52:19Z) then calls `SAT_optics_finding.txt` “raw simulation outputs” and reports `0.127 rad`; `47f821b6-e775-42af-92a4-314d28ca62c0` (assistant, 23:53:20Z) reports `1.475 rad` for the same listed `η`, `μ`, and `λ`, without documenting a changed path or baseline.
- `115a7a64-afe1-4a4f-a2b1-bae842d81a0f` (user, 2025-06-23 00:14:02Z) asks for cleanup of fabricated affiliations and self-congratulation; `e61c0f62-b967-4b28-9ed2-ae7d07eab0e6` (assistant, 00:14:04Z) returns the `1.48 rad` draft. That request is not a physics endorsement.
- `73bab87f-6a86-45a8-aa20-6837b362438c` (user, 01:36:34Z) requests a SAT-free rewrite for possible publication; `7b3532ea-c5ce-40d4-882a-45e15ff50cd3` (assistant, 01:38:31Z) calls it publishable and supplies a “cleanroom” rewrite without a demonstrated novelty/prior-art review.
- `799b6a4e-4e80-4554-a43d-d2076ee21359` (user, 02:52:39Z) supplies an audit claiming a finite `π/(3μ)` improper integral; `2201eda1-e660-442c-998e-99134b9b0318` (assistant, 02:52:40Z) praises that result despite its contradiction with the nonzero asymptote.

## Mathematical and measurement checks

1. For the stated tanh profile, `θ₄(0)=π/3` and `θ₄(+∞)=2π/3`. Thus `sin²θ₄(+∞)=3/4`. The un-subtracted integral `∫₋∞⁺∞ sin²θ₄(x) dx` diverges. A finite-window result necessarily depends on the chosen path length and baseline.

2. The June 2025 draft’s `1.475 rad` is approximately `0.2348` optical wavelengths. `0.24 λ` corresponds to about `1.508 rad`; it is not `0.24 rad`. The later `0.246 rad` is about `0.03915` wavelengths. These quantities must remain separately typed.

3. In `SAT_optics_finding.txt`, the stated profile gives `θ₄(0)=π/3`; with `η=0.012`, the stated law gives `Δn(0)=0.009`. The displayed table instead lists `θ₄(0)=2.618 rad` and `Δn(0)=6.8×10⁻⁵`. The table therefore does not follow its own displayed profile and constitutive formula. It also says `0.246` only “slightly” exceeds `0.125`, although it is nearly double, and attributes this to a broader `η` spread without defining `η(x)`.

4. A later audit response claims `∫₋∞⁺∞ sin²θ₄ dx = π/(3μ)` while also noting that `sin²θ₄→3/4` at the positive tail. Those statements are incompatible: after `u=tanh(μx)`, the integrand has a logarithmically divergent `1/(1-u)` tail. The assistant then praised that false closed form rather than checking it.

5. The separate arctan-profile `0.239 rad` result and its `9.513` code output are already documented in the Tern Rook and BP-SRC-002 audits; they are not the same calculation as the tanh-profile `1.475 rad` result.

6. A global optical phase `E↦e^{iφ}E` leaves `|E|²` unchanged. A relative phase can shift an interferometer fringe when a reference is present. Attenuation requires a separate amplitude-loss or projection map. An “observation window” likewise requires an explicit 4D-to-3D projection and detector/readout map. None is supplied by the archived `θ₄` formula.

## Geometry / observable map

```text
θ₄(x) kink
   ├── [missing constitutive map] ──> Δn(x)
   │                                  │
   │                                  └── [path, baseline, units] ──> Δφ
   │                                                               │
   │                                                               └── [reference/analyzer] ──> I(α)
   │
   └── [missing projection/attenuation map] ──> amplitude A(x) ──> Iobs

4D geometry ── [missing projection/readout map] ──> observed 3D detector data
```

Stable terms: `θ₄` = geometric angular field; `η` = unspecified optical coupling; `Δn` = refractive-index perturbation; `Δφ` = relative optical phase/retardance; `λopt` = optical wavelength; `B` = assistant-labelled dimensionless constant; `A` = proposed amplitude/projection factor; `I` = intensity. No map currently identifies `θ₄`, `Δφ`, and attenuation as equivalent quantities.

## Formal verification and tool check

- The current canonical BEDROCK defines θ₄ as the angular-misalignment field relative to the time-normal reference; it contains no optical constitutive law, phase functional, `B=3/(4π)` phase assignment, or obscuration term. None is promoted here.
- No new Mersearch request was submitted because all four canonical request lanes remain occupied. Existing Loom/Tern optical-kink Mersearch receipts were reused as navigation records; their hits were checked against source conversations rather than treated as proof of authorship.
- Existing draft PR [#814](https://github.com/Satobloc/HsH/pull/814), branch `research/alberr-polarimeter-signed-phase-20261027t2324z`, exact head `5d2794e15a013f4142aea2752a0473c409503d59`, contains `AlberrPolarimeterPhaseGate`, `AlberrPolarimeterContrastGate`, and `AlberrInterferometricReference`. Exact-head Lean/Mathlib Actions run [#40745468034](https://github.com/Satobloc/HsH/actions/runs/40745468034) succeeded on head `5d2794...`. The PR remains draft/open/unmerged and these modules are not on `main`.
- Those theorems formalize readout facts: a fixed zero-reference intensity is even in phase, while a calibrated phase scan/reference can recover signed phase. They do **not** prove any `θ₄→Δn` coupling, kink phase, opacity, or physical premise.
- No new Lean theorem was added: the optical statement lacks a specified baseline, support, constitutive map, and readout. Local Lean is not installed in this execution environment.
- Math Hopper issue [#578](https://github.com/Satobloc/HsH/issues/578) and draft PR [#991](https://github.com/Satobloc/HsH/pull/991) concern extraction, not proof; smoke/three-repository verification is not established. Whirligig issues [#2537](https://github.com/Satobloc/HsH/issues/2537) and [#1415](https://github.com/Satobloc/HsH/issues/1415) concern a different geometry/equation workflow, not this optical readout.
- SciSpace is available but unnecessary for this source-archive task. The HsH repository reports zero forks. No new tool, paid service, dependency, branch, or PR was created.

## Discrepancy ledger

- **OG-01 — Nested authorship:** outer `user` role was mistaken for authorship of embedded assistant text.
- **OG-02 — Quantity collision:** `0.24 λ`, `0.24 rad`, `0.239 rad`, `0.246 rad`, and `3/(4π)` are distinct.
- **OG-03 — Result drift:** `0.127` to `1.475 rad` without a documented parameter/baseline change.
- **OG-04 — Nonlocalized background:** the tanh profile has a nonzero positive-side `sin²θ₄` asymptote.
- **OG-05 — Table/formula mismatch:** displayed `θ₄`, `Δn`, `η`, and `Δφ` values do not cohere.
- **OG-06 — False closed form:** the claimed finite improper integral contradicts its own asymptotic statement.
- **OG-07 — Phase/attenuation conflation:** no amplitude/projection map connects phase to dimming or an observation-window loss.
- **OG-08 — Publication provenance:** a historical request for a SAT-free rewrite was endorsed without a novelty/prior-art audit. Any future manuscript must disclose derivation and source provenance; no submission is established here.

## Next deeper cursor

1. Recover the separately named phase-shift conversation and the referenced `SAT 22Jun25.pdf`, if still available.
2. Recover the original code, arrays, plots, and exact parameter record; distinguish them from later assistant summaries and report-generation code.
3. Specify a localized, baseline-subtracted optical constitutive law, boundary conditions, path, wavelength, and units.
4. Define the analyzer/reference and detector maps; keep phase, polarization rotation, intensity loss, and geometric projection separate.
5. Only then formalize a well-typed proposition and seek an identifiable measured system with provenance and uncertainties.

**Disposition:** historical assistant claims remain unvalidated; Nathan’s later attenuation idea remains a proposal; no optical prediction, CODATA score, physical calculation, or BEDROCK promotion is made.
