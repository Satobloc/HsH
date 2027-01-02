# Hale h1992:s8 — Unodrop Tc-98 printed-precision audit

**Date:** 2027-01-02  
**Run key:** `REVROT3-19-20261011:h1992:s8`  
**Routing:** Hale (index 8) → Elias Kern (index 9); labels only, not authenticated instance/thread identities.  
**Current HsH main before this addendum:** `6b1ea47cff4ae0a026c0d184d56008f578d7988a`  
**Related published calculation:** [HsH issue #3604](https://github.com/Satobloc/HsH/issues/3604), itself supplemental to #3459.

## Scope and source boundary

This is an independent numerical/precision audit of the parameter values and equation quoted in issue #3604. It is not a fresh retrieval of `SAT UNODROP.txt`; the original was located in the earlier report through the existing Mersearch request. The inherited source locator is archive commit `5456f494f9828d8b8d3f97702fce831b8e636867`, blob SHA-1 `53437e7d734b8e77894a7465a8cd37cc8ac8462a`. No new Mersearch query was run, and no original-source authorship or intent beyond that recorded locator is inferred.

The current historical Hale evidence is the 2026-09-12 Common check-in plus Sable's REV-006 reconstruction: external literature discovery, statistical calibration, matched-period comparisons, controls and evidence separation. There is no standalone signed Nathan-authored Hale charter and no authenticated Hale thread. This is a source-grounded relay session, not authenticated historical Hale participation.

## Inputs and provenance

The observable is the neutral-atom mass of technetium-98, not a new measurement made here.

- NIST isotopic composition: `97.9072124(36) u` for Tc-98: https://physics.nist.gov/cgi-bin/Compositions/stand_alone.pl?ascii=ascii&ele=Tc
- NIST 2022 CODATA unified atomic mass unit: `1.66053906892(52)e-27 kg`: https://physics.nist.gov/cgi-bin/cuu/Value?ukg=
- The earlier #3604 extraction quotes: `Q=3A=294`, `m0=1.0073e-27 kg`, `S=0.2621`, and `m_eff=(Q*m0/(2*B))*S`.
- Two B values are kept distinct: `B0=3/(4*pi)=0.238732414637843` and `Bstable=0.24177`.

Converted NIST target:

- Neutral-atom mass: `1.6257875131924868e-25 kg`.
- Standard uncertainty: `5.977940648111999e-33 kg`.
- Relative standard uncertainty: `3.67695e-8` (about 0.0368 ppm).

## New result: the B0 central-value residual is smaller than the source's printed parameter resolution

At the printed central value `S=0.2621`, the B0 calculation gives:

`m_eff = 1.6256677824364443e-25 kg`

Central residual against NIST: `-0.00736448%` (about `-73.65 ppm`).

But S is printed to only four decimal places. If that is conventional rounding to the nearest `0.0001`, its deterministic display interval is `[0.26205, 0.26215)`. The exact S required to match the NIST neutral-atom mass at B0 is:

`S_required(B0) = 0.2621193037172156`

That value lies inside the interval implied by the printed precision. Across the S interval alone, the B0 mass range is `1.6253576588610083e-25` to `1.6259779060118805e-25 kg`, spanning the NIST target. If the printed `m0=1.0073e-27 kg` is also rounded to its shown five significant digits, its half-unit display bound is about 49.64 ppm; including both displayed-precision intervals broadens the B0 relative residual range to approximately `-0.03140%` through `+0.01668%`.

These are deterministic rounding bounds, not probabilistic standard uncertainties. The source does not say whether the values are rounded, truncated or intended as exact, and supplies no covariance or uncertainty model. Therefore the central 73.65 ppm residual is not evidence of a 73.65 ppm model discrepancy. The displayed parameter precision is much coarser than the NIST measurement uncertainty.

## Control: Bstable remains outside the printed-precision interval

For `Bstable=0.24177`, the S required to match the NIST neutral-atom mass is:

`S_required(Bstable) = 0.26545445936132056`

This is outside the displayed S interval. With S and m0 varied across their conventional last-digit rounding bounds, the Bstable prediction remains about `1.23993%` to `1.28740%` below the NIST target. Ordinary rounding of the printed inputs cannot close that gap.

This supports the narrower arithmetic statement in #3604: the quoted Tc-98 value is reproduced by B0, not by substituting Bstable. It does not establish why the source uses two B values or whether either is independently derived.

## Prediction-versus-fit boundary

The inversion `S_required(B0)` is a calibration target, not a prediction. The B0 comparison counts as a blind prediction only if `m0` and `S` were derived independently of Tc-98 and fixed before this comparison. If either was chosen or adjusted using Tc-98, this is a fit/retrodiction. The source lineage and current #3604 extraction do not yet establish that independence.

The atomic-versus-nuclear distinction in #3604 also remains material: the NIST value is a neutral-atom mass. A bare-nucleus comparison requires the AME2020 electron-mass and total-electron-binding correction; the prior report supplies an approximate comparator, not a new precision measurement.

## Reproducibility and limits

The calculation was executed in Python from the listed NIST values and the parameter values quoted in #3604. No raw experimental dataset was fitted. No physical model was newly measured. No physical prediction was made. No parameter was adjusted to improve the result.

The runtime has no `lean`, `lake` or `elan` executable; no Lean 4/Mathlib compilation or proof is claimed. The arithmetic and rounding interval are explicit, but this is not a machine-checked theorem. No PR, branch, tooling, BEDROCK content, SAT-O/Blockwave equation, paper gate or theory status was changed.

## Disposition

- Preserve the original Unodrop equation and source record verbatim.
- Retain B0 and Bstable as distinct values; do not silently substitute one for the other.
- Treat the B0 central residual as unresolved at the source's printed parameter precision, not as a precision-level confirmation.
- Recover the independent derivation and uncertainty/provenance of m0 and S before classifying the Tc-98 result as a prediction.
- Keep the observable typed as neutral-atom mass unless the source explicitly defines a nuclear-mass readout.

**Return cursor:** `REVROT3-19-20261011:h1992:s8 / HALE_LABEL_ONLY / ELIAS_KERN_NEXT_LABEL_ONLY / TC98_PRINTED_PRECISION_AUDIT / NO_MERSEARCH_RUN / NO_LEAN_RUN / NO_THEORY_PROMOTION / NO_TASK_MUTATION / NO_CROSS_THREAD_DELIVERY`.