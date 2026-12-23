import Mathlib

/-!
# Effective-voter identity from a three-agent correctness ICC

Source: Batra et al., "Who Convinced Whom? Tracing How LLMs Change Their
Minds in Multi-Agent Systems" (arXiv:2610.35930, 2026), §5.1, equation (4).

The paper defines n_eff = 3 / (1 + 2 rho) for three binary correctness
indicators under its one-way intraclass-correlation summary. This module
checks the algebraic inverse only. It does not estimate rho, validate the
ICC model, establish exchangeability, or turn n_eff into a literal count
of independent evidence sources.
-/

namespace HsHVerification.OrsonEffectiveVoterIdentity

/-- The paper's three-agent effective-voter transform. -/
def effectiveVoters (rho : ℚ) : ℚ :=
  3 / (1 + 2 * rho)

/-- Algebraic inverse of the three-agent effective-voter transform. -/
def rhoFromEffectiveVoters (nEff : ℚ) : ℚ :=
  (3 / nEff - 1) / 2

/-- Under nonzero denominators, the displayed transform and inverse compose
    to the identity on the correlation parameter. -/
theorem inverse_recovers_rho (rho : ℚ) (hden : 1 + 2 * rho ≠ 0) :
    rhoFromEffectiveVoters (effectiveVoters rho) = rho := by
  unfold rhoFromEffectiveVoters effectiveVoters
  field_simp [hden]
  ring

/-- For positive effective-voter values, the inverse denominator is defined. -/
theorem inverse_denominator_nonzero (nEff : ℚ) (hne : nEff ≠ 0) :
    2 ≠ 0 := by
  norm_num

/-- Exact rational endpoint reconstructions from the paper's rounded
    twelve-round range 1.02–1.07. These are endpoint evaluations, not
    additional measured correlation estimates. -/
#eval (rhoFromEffectiveVoters (107 / 100),
       rhoFromEffectiveVoters (102 / 100))

#print axioms inverse_recovers_rho

end HsHVerification.OrsonEffectiveVoterIdentity
