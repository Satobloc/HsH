# NIST/BIPM source-mass radius notation: historical lineage addendum

**Run:** `REVROT3-19-20261011:1809:s3`  
**Nominal UTC:** 2026-12-25 09:24Z  
**Routing label:** Ariadne (index 3) → Alberr (index 4), deterministic labels only. No authenticated Ariadne or Alberr thread participation is claimed.

## Finding

The apparent (R_s) inconsistency in Schlamminger et al. (2026), equations (37)–(39), is best explained as a **legacy-symbol carryover / notation collision**, not as evidence that the authors necessarily used the wrong physical radius in their numerical integration.

The 2014 BIPM review uses (R_s) for the **physical radius of a source mass**. In the 2026 NIST paper, the same symbol (R_s) is defined in Tables 2 and 5 as the **source-mass mounting-circle radius** (MCR), while the physical source-cylinder radius is separately named (b_s).

The 2026 torque normalization in equation (22) correctly uses (R_s) as the MCR. The later local density-gradient and air-bearing equations (37)–(39) reuse (R_s), apparently carrying forward the older physical-radius convention without updating the symbol.

This is a source-genealogy explanation for the manuscript inconsistency. It is not an author-confirmed erratum, and the published computational implementation was not inspected.

## Primary-source comparison

### 2014 BIPM convention

Quinn, Speake, Parks and Davis, “The BIPM measurements of the Newtonian constant of gravitation, G,” *Philosophical Transactions of the Royal Society A* 372 (2014), 20140032, DOI 10.1098/rsta.2014.0032, published 2014-10-13.

In section 4, equation (4.1), the paper explicitly states that (R_s) is the **radius of the source mass**. In the same discussion it describes the transverse density gradient and the source-mass air-bearing measurements. Later in that section, its generic cylinder center-of-mass formula uses (r_t) for the physical radius of a test-mass cylinder and gives
[
delta r=\left(\frac{\Delta\rho_0}{\rho}\right)\frac{r_t}{4}.
]
Thus the one-quarter-radius dependence is already part of the BIPM source's own cylinder treatment.

Primary source: https://doi.org/10.1098/rsta.2014.0032  
Readable full-text copy inspected: https://www.researchgate.net/publication/265474541_The_BIPM_measurements_of_the_Newtonian_constant_of_gravitation_G

### 2026 NIST convention

Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* 63 (2026) 025012, DOI 10.1088/1681-7575/ae570f, published 2026-04-16.

The 2026 paper's Tables 2 and 5 distinguish:
- (b_s=58.987\,\mathrm{mm}): physical outer radius of a copper source cylinder;
- (R_s=213.9642\,\mathrm{mm}): source-mass mounting-circle radius.

Equation (22) uses (R_s) in the finite-body torque normalization. Equations (37)–(39), however, use (R_s) in the local density-gradient model, center-of-mass displacement, and air-bearing period.

The same paper's Table 9 reports periods and laboratory-frame equilibrium angles for the four source cylinders. Recalculation using (b_s) reproduces the published density-gradient ratios and COM offsets to the table's rounding. Using the MCR instead would scale the inferred gradient by
[
\frac{R_s}{b_s}=3.6273111024\ldots
]
and would not reproduce Table 9.

Primary source: https://doi.org/10.1088/1681-7575/ae570f  
NIST-hosted version-of-record PDF: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075

## Conditional geometric derivation

For a right circular cylinder of physical radius (b_s), height (h_s), and density
[
\rho(r,\varphi)=\rho_0+\Delta\rho\,\frac{r}{b_s}\cos\varphi,
]
direct volume integration gives
[
M=\pi b_s^2h_s\rho_0,
\qquad
\int x\,\rho\,dV=\frac{\pi b_s^3h_s\Delta\rho}{4},
]
and therefore
[
\boxed{\Delta x_{\rm COM}=\frac{b_s}{4}\frac{\Delta\rho}{\rho_0}}.
]

For a small in-plane rotation of a freely supported cylinder in a uniform gravitational field, using (I_z=Mb_s^2/2) and the gravitational restoring arm (\Delta x_{\rm COM}), the linearized angular frequency is
[
\omega^2=\frac{g}{2b_s}\frac{\Delta\rho}{\rho_0},
]
so
[
\boxed{T_s=2\pi\sqrt{\frac{2b_s}{g}\frac{\rho_0}{\Delta\rho}}}.
]

These are conditional standard-mechanics results for the stated linear-gradient cylinder model. A SymPy symbolic integration was actually run and returned the center-of-mass and period expressions above. No Lean executable (`lean`, `lake`, or `elan`) is installed in this runtime; no Lean compilation is claimed.

## Best-supported interpretation

1. The 2014 source explains why (R_s) appears in the 2026 local-cylinder equations: it was the earlier paper's source-mass-radius symbol.
2. The 2026 paper repurposes (R_s) for the source mounting-circle radius and introduces (b_s) for the physical cylinder radius.
3. The 2026 equations (37)–(39) therefore contain a likely manuscript-level symbol carryover. The local occurrences should be (b_s); equation (22)'s MCR occurrence should remain (R_s).
4. The Table 9 agreement is evidence that the numerical density-gradient/air-bearing calculation uses the physical cylinder scale. It does not establish which symbol was used in unpublished analysis code.
5. The 120-degree fiducial ambiguity remains a separate, unresolved provenance question. This addendum does not change the 27-degree calculated phase, the 156-degree posterior mode, or the authors' tentative mark-misidentification explanation.

## Epistemic and workflow status

- Historical source: Quinn et al. (2014), inspected; equation (4.1) and the cylinder COM discussion supply the older (R_s) convention.
- Current source: Schlamminger et al. (2026), inspected; Tables 2/5 and equations (22), (37)–(39) establish the changed convention.
- Assistant reconstruction: the notation-collision explanation and the (b_s)-based local equations.
- Standard mathematics: cylinder first moment and small-angle gravitational restoring period.
- Independent measurement: none performed in this run.
- New physical prediction or H(s)H validation: none.
- CODATA: the CODATA Task Group page still states that the 2026 adjustment closes 2026-12-31 and results are expected early 2027; no 2026 recommended set was found on this check.
- No new tooling, branch, PR, paid service, or theory promotion.
- Existing NIST report/publisher issue #3476 was inspected and reused as the no-duplicate reference; no second issue was opened and no publication through the issue-publisher workflow is claimed in this addendum.

## Next discriminating source step

Recover the actual analysis-code variable definitions or author clarification, if publicly available, to distinguish a manuscript-only symbol carryover from an implementation-level radius substitution. Separately recover the per-mass fiducial-to-laboratory transformation and cleaning/marking record before attempting any phase correction.
