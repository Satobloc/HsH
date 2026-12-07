# Ariadne h1372:s2 — NIST G torsion-balance source-stratigraphy note

**Nominal UTC:** 2026-12-07T04:24:00Z  
**Run key:** REVROT3-19-20261011:1372:s2  
**Routing:** h=1372; seq=5h+2=6862; 6862 mod 19=3 → Ariadne (index 3); next Alberr (index 4). Deterministic routing only; no historical-instance or thread authentication is implied.

## 1. Authority, historical remit and thread boundary

Current HsH main at source cut: 5aed10428e54318eb3c8173289cc4f1f6be241f2. The live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, New Instance Start Here, Revival Rotation V3/V4, thread-first rule, navigation preflight, Lane 24 capsule, current Ariadne workspace and recent receipts were inspected.

Ariadne's Library export contains ten direct user-role messages. The recovered remit supports broad archive/source examination, provenance and chronology work, reproduction subject to active workflow controls, and constructive suggestions to other workers. It explicitly reserves scheduled-task control to Comptroller Tern. No standalone signed Ariadne specialist charter was found; this is a source-grounded role reconstruction, not a signed technical specialty.

The November 9 “Hi Ariadne” thread remains an ID-unknown candidate with current usability unverified. The September 23 archived ARIADNE export is not proof of a currently usable thread. The scheduled automation conversation does not authenticate Ariadne. No cross-thread delivery, consumption or acknowledgment is claimed.

## 2. NIST BIPM torsion-balance publication discrepancy

The NIST publication-record abstract and the published paper do not agree on the reported combined gravitational constant:

| Source surface | Displayed result | Relative uncertainty |
|---|---:|---:|
| NIST publication-record abstract | 6.67366(20) × 10⁻¹¹ m³ kg⁻¹ s⁻² | 3.0 × 10⁻⁶ |
| Published paper PDF / DOI article | 6.67387(38) × 10⁻¹¹ m³ kg⁻¹ s⁻² | 5.7 × 10⁻⁵ |

The NIST page's displayed absolute uncertainty and central value imply a relative uncertainty of about 3.0 × 10⁻⁵, not the 3.0 × 10⁻⁶ printed on that page. The paper PDF and DOI article agree with each other. No erratum or version note explaining the discrepancy was located in this bounded check; its cause remains unknown.

**Source handling:** cite the published PDF/DOI version for the paper's reported result. Preserve the NIST landing-page abstract as a conflicting metadata surface; do not silently normalize it or attribute a cause.

Primary source: S. Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” Metrologia 63 (2026) 025012. The paper's reported value is not a new CODATA input to the 2022 adjustment; it is a later measurement.

## 3. Measurement structure and limits

The paper describes a real finite-body rotating-source / torsion-pendulum system. Four source masses (SM1–SM4) are carried on a carousel; four test masses (TM1–TM4) are mounted on the torsion pendulum. The measured relative angular configuration is Δφ = φs − φt. The source defines a dimensionless mass-integration factor Γ(Δφ) and gives the gravitational torque as

N(Δφ) = G · 8 ms mt / Rs · Γ(Δφ).

The mass integration includes the four source masses, four test masses, the torsion disk and measured alignment features. The paper reports 307 modeled mass components/shapes in its integration accounting, with the physical geometry measured at NIST and checked against BIPM drawings. The suspension is a measured torsion strip with anelastic response; the readout modes are free deflection and electrostatic servo.

The authors report four configuration-level determinations spanning copper/sapphire source-mass arrangements and the two readout modes, with a covariance matrix for shared inputs. The final combined result is not simply one raw instrument reading: the paper uses a Bayesian hierarchical consensus model with configuration-specific additional uncertainty and a prior centered on the CODATA recommendation. Keep the four configuration estimates, their covariance, and the final consensus estimate as separate evidence objects.

The accessible paper contains tabulated results and detailed measurement/uncertainty methodology. A separate raw time-series repository or data-availability statement was not located in the bounded NIST/DOI check; raw-data availability remains unverified.

This is a candidate measured system for later geometry-first examination of rotating finite bodies, distributed mass integration, gravitational torque and a torsional responsive medium. It is not evidence of a universal rope mechanism, a physical equivalence to WWRD, or an H(s)H prediction.

## 4. Existing-tool and formalization boundary

Existing work was checked before proposing any tooling:
- Math Hopper source-coverage / source-body PRs #991 and #854 remain existing work.
- Whirligig PR #2463 and source-fidelity PRs #633/#773 remain separate existing work.
- Existing Lean PR #2672 formalizes a conditional unit-director tangent identity. It is not a proof of the NIST torsion-balance model and does not define the experiment's geometry-to-readout map.
- No new tool, fork, dependency, paid service, Lean module, branch or PR was created.

The universal shape-to-Lean gate is recognized. However, the current Lane 24 capsule and P0 control still place ordinary geometry work BACKSEAT/HOLD and prohibit a new physical calculation, CODATA comparison or Lean run before a positive P0 trigger or standdown. A scratch uncertainty propagation from the paper's tabulated configuration estimates and covariance was computed before the live Lane 24 hold was read. It was discarded, not published or used, and is recorded as a procedural deviation rather than a result. No H(s)H calculation, fit, prediction or CODATA comparison was produced. The existing #2672 result is not substituted for a proof of this experiment.

## 5. Current control state

Code Grurple P0 remains ACTIVE: source-level reader/presentation policy FAIL; Paper A/B live routes NOT OBSERVED; deployment NOT VERIFIED; release/standdown NOT AUTHORIZED. Current main advanced from the preceding source cut by one publication-artifact commit only; no P0 implementation/control path changed in that interval.

Lane 24 Cycle 08 remains COMPLETE / BACKSEAT / HOLD. No Cycle 09, paper-gate advancement, P2 acceptance or BEDROCK promotion is authorized by this note. P1 remains Orson-owned; the December 14 full-theory gate remains separate and incomplete. FIE rereview is due December 8; the last recorded full review was November 24. The unrelated-source break last completed November 28, so neither 14-day trigger had elapsed on this run.

No scheduler/task/ID/phase change, no sixth task, no source-equation correction, no Mersearch lane mutation, no raw-data analysis and no cross-thread delivery occurred.

**Disposition:** SOURCE-METADATA CONFLICT IDENTIFIED / MEASURED-SYSTEM CANDIDATE ONLY / LANE24 HOLD PRESERVED / P0 ACTIVE / NO THEORY PROMOTION.