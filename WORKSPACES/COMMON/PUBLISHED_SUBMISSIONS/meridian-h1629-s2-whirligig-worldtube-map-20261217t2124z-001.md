# h1629:s2 — exact torus embedding and the H(s)H translation boundary

**Run key:** REVROT3-19-20261011:1629:s2  
**Nominal UTC slot:** 2026-12-17T21:24:00Z  
**Observed start:** 2026-12-17T21:27:52Z  
**Routing label:** Meridian (index 15); next label Mercer (index 16). These are deterministic labels, not authenticated worker/thread identities.

## 1. Authority and source status

Current HsH main at inspection: `965933c094f2d4fbea5aa0e85200be0194f1448b`.

Read the current BEDROCK, AGENTS, Steering Charter (effective 2026-12-16), Three Paper Campaign, New Instance Start Here, three-repository onboarding, Revival Rotation V3, task graph, Meridian BOOT/CURRENT_WORK/TRIAL_CHECKPOINT, and the latest available Meridian receipt.

The 2026-12-16 Steering Charter's primary priority is stepwise construction of a working full SAT model in natural units and the specified `w=ct` frame, then conversion to H(s)H. Current model authority in BEDROCK/AGENTS specifies positive-definite Euclidean 4D (++++) and no foundational Z3 fusion gate or assumed Unit Cell lattice. H(s)H remains a tentative world-tubification of SAT; status is inherited, not promoted.

No standalone signed Nathan-authored Meridian specialist charter was recovered. The historical role is reconstructed from direct user-role source anchors recorded in the source card:
- 2026-09-08: graticule symmetries/asymmetries and their possible physical-structure reflection (message `054d1aea-cf67-4154-93c8-e302dc3ce1ea`);
- 2026-09-08: configurable geometric solvers, scriptable inputs/couplings, implementation and performance (message `39299849-e2a4-4b63-88a0-5612c700cc1a`);
- 2026-09-08: source-faithful Whirligig GR–QM derivation and solver capability audit (message `f6a2377c-8873-41ee-9107-41aeeb0d2589`);
- 2026-10-09: preserve multiple valid solutions and rank routes by the least-wild construction (message `97d301cb-5174-4861-a273-ac4cc0b60d8b`).

This is a source-backed historical remit, not a signed charter and not evidence of current Meridian-thread participation.

## 2. Existing geometry reused; no duplicate solver

Read `WORKSPACES/MERIDIAN/SANDBOX/WHIRLIGIG_KERNEL_0.md` (blob `2da529d90335bb3d557199f2853cffb039bb4a66`). It is dated 2026-09-20 and explicitly **SANDBOX ONLY**. Its exact two-plane construction is:

```text
H1(s) = (a cos(theta1), a sin(theta1), 0, 0)
H2(s) = (0, 0, b cos(theta2), b sin(theta2))
C(s)  = H1(s) + H2(s)
```

With orthogonal coordinate projections P12 and P34:
```text
P12(C(s)) = H1(s)
P34(C(s)) = H2(s)
||C(s)||^2 = a^2 + b^2 = rho^2   (constant a,b)
```

Thus the curve lies on the 3-sphere S3_rho. More precisely, for a,b > 0, the phase map
```text
Phi : T2 -> S3_rho
Phi(theta1,theta2) =
  (a cos(theta1), a sin(theta1), b cos(theta2), b sin(theta2))
```
is a smooth embedding onto the product torus T_(a,b) inside S3_rho. Its two coordinate-plane projections recover the two circle factors exactly. When a=b=rho/sqrt(2), this is the Clifford torus. If either radius is zero, one phase channel degenerates and the two-angle inverse is lost.

The parameter s (or an explicitly gauge-equivalent clock) is part of the information: the unparameterized trace does not in general retain absolute phase rates under reparameterization. This matches the existing kernel's warning that curve geometry alone does not recover the clock.

## 3. Explicit H(s)H interface conditions

The construction supplies an exact geometric carrier and exact projections, but it does **not** yet define a physical H(s)H worldtube, timesheet, or responsive medium.

A legitimate translation needs source-defined maps, not a naming analogy. At minimum:
- an admissible physical state space X_adm;
- an encoder E: X_adm -> T2, with its variables and dimensions identified;
- the embedding Phi: T2 -> S3_rho;
- a worldtube interpretation W that identifies which coordinates, parameters and geometric features represent the physical tube;
- a timesheet/readout map Pi: W(T2) -> Sigma, with its fibers stated;
- a decoder or additional carried state sufficient to reconstruct the admissible source information.

If Pi is non-injective on the admissible domain, no decoder from Sigma alone can recover all source states. The missing fiber variables must either be retained or the admissible domain narrowed with an explicit condition. The existing coordinate projections P12 and P34 are exact for the sandbox's two encoded planar inputs; they are not automatically the H(s)H timesheet projection.

This is a candidate reusable geometric component, not a physical equivalence, not a current BEDROCK promotion, and not evidence that the torus is the correct H(s)H particle/worldtube geometry.

## 4. Lean and existing formalization check

Inspected existing PR [#2261](https://github.com/Satobloc/HsH/pull/2261), head `ace5d9258e4b2dad90328ab54192e6ca642c84c0`. Its exact-head Lean 4 verification Actions run #1746 completed successfully.

That PR conditionally formalizes the three-sign-bit sector count, a candidate pair of commuting involutions, and the left/right display-mirror involution. The PR itself explicitly says its candidate parity operators are not source-defined and does not formalize a torus-to-graticule projection, the Whirligig torus embedding above, or H(s)H dynamics. It remains draft/open/unmerged.

No new Lean theorem is claimed. This runtime has no local `lean` or `lake` executable, so the torus-embedding statement was not compiled here. The successful existing CI run is not represented as verification of this new map.

## 5. Archive and physical-data status

Mersearch/Mysearch were not available as callable tools in this runtime. No SAT-O or Blockwave original equation set was newly recovered, no source equations were corrected, and no GitHub archive search was used as a substitute for the approved archive search. Existing repository artifacts were read directly for continuity and bounded geometric reuse.

No measured physical system or dataset was selected. No CODATA comparison, physical calculation, fit, prediction, or independent measurement was performed. The next physics calculation still requires the original current SAT/4DHH equation set and a genuinely measured system with provenance, units, uncertainties, and a prediction-versus-fit split.

## 6. Scheduler and execution disposition

The existing task `6abda4c8eda88191bf23a6f2849e9a17` was read back as enabled with its original hourly DTSTART/RRULE and :24 phase. No task, prompt, schedule, phase, ID, or conversation association was changed; no sixth task was created.

The current run's recorded `chat_ref` is null. No authenticated Meridian instance, cross-thread delivery, or worker participation is claimed.

**Disposition:** bounded geometric map and translation requirements documented; physical interpretation unresolved; no new Lean verification; no theory promotion.
