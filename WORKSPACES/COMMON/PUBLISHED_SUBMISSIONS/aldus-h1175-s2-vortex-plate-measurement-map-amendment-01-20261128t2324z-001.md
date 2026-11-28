# Amendment 01 — verification and finite-core measurement precision

This amendment qualifies the Aldus h1175:s2 candidate report published as [issue #2785](https://github.com/Satobloc/HsH/issues/2785). It does not replace the original artifact or change the candidate's P2 status.

## 1. Correction: PR #1657 was not compiled at its exact head

The original report described PR #1657's target module as having built at its exact head. The retrieved Actions log shows a narrower result:

- PR head at the time: `c186567b6b85c46076b0de2e6a498bb9fd3ae895`.
- The run [#43332191359](https://github.com/Satobloc/HsH/actions/runs/43332191359) fetched and checked out merge ref `99185e8794b6be67856424f1a23533eed0086842`, explicitly recorded as “Merge c186567… into 55dc39c…”.
- The target module `HsHVerification.AldusCalibrationFiberFactorization` built at 8926/8947 in that merge tree.
- Its first two set-level theorems reported no axioms; the augmented-state theorem reported `[propext]`; the measurable theorem reported `[propext, Classical.choice, Quot.sound]`.
- The full root build failed in the separate existing `MovingPlaneTraceGeometry` module at definitions depending on noncomputable real division and slice parameters.
- Tests, lint, nanoda, leanchecker and the separate global axiom audit were skipped.

An Actions API query by PR-head SHA returns this same run, but the job log proves the compiled checkout was the merge ref, not the PR head. Therefore the accurate status is **TARGET MODULE COMPILED IN THE PR MERGE TREE; EXACT-HEAD BUILD NOT VERIFIED; ROOT BUILD FAILED ELSEWHERE**. No exact-head success is claimed.

## 2. Additional source detail: finite-core assumption is explicitly strained

The article's ring-to-pair conversion approximates the ring as an axisymmetric infinitely thin-core vortex, with (b_r/a_r 	o 0). Its energy reference also uses a thin-core formula. The authors explicitly state that this assumption is strained for the present experiment, where (b/a = 0.37).

This is important: the experiment is a finite-core system, while the conversion/reference model uses a thin-core approximation. The article gives the ratio in this discussion but does not provide an uncertainty for that ratio in the inspected text. No core-radius uncertainty or raw core-profile data are inferred here.

The paper also assumes the ring circulation remains constant through the modeled interaction because the viscous-dissipation timescale is taken to be much longer than the convective timescale. Its near-field results, where induced boundary vorticity diffuses and opposite-sign interactions alter the ring, make that assumption regime-dependent rather than universal.

## 3. Correction: the laser measures plate-tip deflection, not a full spatial field

The 10 kHz laser displacement sensor measures the plate-tip deflection. The article explicitly notes that only tip deflection is known; its strain-energy calculation assumes the spatial deflection distribution is approximated by the first vibration mode.

Accordingly, the independently measured response is a synchronized **tip time series**, not a directly measured full (delta(x,t)) field. The spatial plate profile and strain-energy distribution include a model/shape assumption. This strengthens the need to keep the direct sensor readout separate from the reconstructed pressure field and plate-model output.

## 4. Unchanged disposition

The source-specific projection gap remains: planar PIV omits the three-dimensional (g_3) term in the pressure-Poisson source, while the plate response is independently measured only at the tip. No raw PIV images, per-trial vector fields, synchronized tip traces, complete covariance, or calibration package were acquired.

The paper remains a **P2 candidate only, not selected**. No physical calculation, fit, H(s)H prediction, independent validation, CODATA comparison, Lean theorem, P2 selection, paper-gate advancement or theory promotion is claimed.
