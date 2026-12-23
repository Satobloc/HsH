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

/-- Under a nonzero transform denominator, the transform is nonzero,
    so its value is a valid denominator for the inverse. -/
theorem effective_voters_nonzero (rho : ℚ) (hden : 1 + 2 * rho ≠ 0) :
    effectiveVoters rho ≠ 0 := by
  unfold effectiveVoters
  exact div_ne_zero (by norm_num) hden

/-- Under nonzero denominators, the displayed transform and inverse compose
    to the identity on the correlation parameter. -/
theorem inverse_recovers_rho (rho : ℚ) (hden : 1 + 2 * rho ≠ 0) :
    rhoFromEffectiveVoters (effectiveVoters rho) = rho := by
  unfold rhoFromEffectiveVoters effectiveVoters
  field_simp [hden]
  ring

end HsHVerification.OrsonEffectiveVoterIdentity

/-- Exact rational endpoint reconstructions from the paper's rounded
    twelve-round range 1.02–1.07. These are endpoint evaluations, not
    additional measured correlation estimates. -/
#eval (HsHVerification.OrsonEffectiveVoterIdentity.rhoFromEffectiveVoters (107 / 100),
       HsHVerification.OrsonEffectiveVoterIdentity.rhoFromEffectiveVoters (102 / 100))

#print axioms HsHVerification.OrsonEffectiveVoterIdentity.effective_voters_nonzero
#print axioms HsHVerification.OrsonEffectiveVoterIdentity.inverse_recovers_rho
