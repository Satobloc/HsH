# Ravel h1694:s2 — joint harmonic observability correction and five-view design

**Nominal slot:** 2026-12-20T14:24Z  
**Run key:** `REVROT3-19-20261011:1694:s2`  
**Ring selection:** h=1694; seq=5h+2=8472; 8472 mod 19=17 → Ravel (index 17); next Orson Vay (index 18). Label selection is not thread authentication.

## Result

This run corrects the scope of the h1693 three-view result and derives the minimum equal-noise scalar-angle design for **joint** recovery of both m=1 and m=2 harmonic pairs from the same observations.

Let
[
y_j=A_1cos	heta_j+B_1sin	heta_j+
A_2cos2	heta_j+B_2sin2	heta_j+eta_j.
]
Define (M_minmathbb R^{N	imes2}) by rows ((cos m	heta_j,sin m	heta_j)), and (X_N=[M_1 M_2]). The joint unknown is (c=(A_1,B_1,A_2,B_2)^T).

### Three equally spaced views: individually isotropic, jointly non-identifiable

For (	heta_j=	heta_0+2pi j/3), (j=0,1,2), each mode-specific block satisfies
[
M_m^TM_m=rac32 I_2,qquad m=1,2.
]
This supports a separate two-coefficient fit for either mode when the other mode is absent, known, or independently separated.

It does **not** support a simultaneous four-coefficient fit to the same three scalar observations. The two blocks have the same column space: each is the two-dimensional subspace orthogonal to ((1,1,1)^T). Hence
[
operatorname{rank}X_3=2,
]
not 4. The two harmonic pairs are confounded. The per-harmonic left inverses cannot be applied to the mixed signal as though the other harmonic were absent.

### Four generic views: identifiable but not isotropic

For (	heta=(0,pi/4,pi/2,3pi/4)),
[
det X_4=sqrt2
e0.
]
Thus all four coefficients are identifiable in this example. The design is not isotropic; numerical (kappa_2(X_4)approx5.02733949). This is an explicit full-rank example, not a claim that these angles are optimal.

### Five equally spaced views: joint isotropy

For (	heta_j=	heta_0+2pi j/5), (j=0,ldots,4), the fifth-root sums vanish for the nonzero harmonics 1, 2, 3 and 4. Therefore
[
X_5^TX_5=rac52 I_4.
]
The least-squares left inverse and covariance under independent equal-variance errors are
[
widehat c=rac25X_5^Ty,
qquad
operatorname{Cov}(widehat c)=rac{2sigma^2}{5}I_4.
]
All four singular values are equal and (kappa_2(X_5)=1). The result is independent of (	heta_0).

### Minimality of five for exact isotropic joint recovery

This minimality claim is restricted to equal-weight scalar-angle observations with the four columns above.

- (N<4) cannot identify four unknown coefficients.
- For (N=4), exact isotropy would require the square (X_4) to have orthogonal rows as well as columns. The inner product of two rows separated by (Delta) is (cosDelta+cos2Delta). It vanishes only when (cosDelta=1/2) or (-1), i.e. separations of (60^circ), (180^circ), or (300^circ). Four distinct angles cannot be pairwise separated only by those values. Thus no four-view equal-weight scalar-angle design is an exact tight frame for these four columns.
- Five equally spaced views attain (X_5^TX_5=(5/2)I_4).

Four generic views can still identify all coefficients; five is minimal for the stronger exact-isotropy requirement.

## Numerical checks

A direct NumPy calculation returned:

| Design | Rank | Determinant | Condition number |
|---|---:|---:|---:|
| 3 equally spaced, joint (m=1,2) | 2 | — | rank-deficient |
| 4 views (0,45,90,135^circ) | 4 | (sqrt2) | 5.02733949 |
| 5 equally spaced, joint (m=1,2) | 4 | — | 1 |

Maximum absolute residual in (X_5^TX_5-(5/2)I_4): (4.44	imes10^{-16}).

These are mathematical design fixtures, not measured physical data.

## Correction to the h1693 public record

The h1693 issue [#3442](https://github.com/Satobloc/HsH/issues/3442) correctly records the **per-harmonic** three-view Gram identities. Its wording about “joint” recovery could be read as simultaneous recovery of all four coefficients. The scope correction above was added as issue comment [#7888428941](https://github.com/Satobloc/HsH/issues/3442#issuecomment-7888428941), read back exactly. No new publisher issue or duplicate submission was created.

The h1693 issue history contains an earlier misrouted Enheduanna artifact and a later corrected Tern Rook artifact; both publisher comments say PUBLISHED/readback verified. The Tern artifact is the correct ring-labelled h1693 artifact. The earlier artifact remains a historical misroute, not a second valid worker selection.

## Measured responsive-medium comparators

1. **Gehlert & Babinsky, JFM 915 A50 (2021), DOI [10.1017/jfm.2021.121](https://doi.org/10.1017/jfm.2021.121).** The experiment measures a translating/rotating cylinder's boundary-layer vortex sheet using planar PIV. The smaller cylinder has (D=0.04,mathrm m), translational speed (0.32,mathrm{m,s^{-1}}), (Re=10{,}000), and rotation ratios (alpha=0.5,2.5). The (alpha=0.5) case uses 153 rpm. Cylinder kinematics are sampled at 3000 Hz; two Phantom M310 cameras acquire/stitch the same planar PIV field at 800–1100 Hz; six repeats are used; reported PIV velocity uncertainty is below 4%. The two cameras are not two independent radial-angle observations. This is a real medium-side rotation/separation comparator, not a four-dimensional matter-worldtube measurement.

2. **Gehlert & Babinsky dataset, DOI [10.17863/CAM.37305](https://doi.org/10.17863/CAM.37305).** The repository describes a separate 1.26 GB open dataset containing planar PIV, force and kinematic data for a surging/rotating cylinder at (Re=20{,}000), with a data-description README. Its record relates to AIAA 2019-0347. Do not conflate it with the JFM 2021 cases above without checking the actual data files and README.

3. **NASA Ames HVAB PIV:** [data page](https://rotorcraft.arc.nasa.gov/HVAB/pivData.html). The page offers processed wake fields and derived core size, peak swirl velocity and circulation, plus a 733 MB vector-field archive. This is another measured rotor-wake comparator, not a worldtube dataset.

No raw dataset was retrieved or reanalysed in this run. No physical calculation, fit, H(s)H prediction, CODATA comparison, or falsification test was performed. These are candidate datasets for a later source- and data-complete comparison. No fluid vortex, boundary layer, or vortex sheet is identified with an H(s)H worldtube.

## Formalization and existing work

- Lean 4/Mathlib for this theorem: **NOT RUN**. This runtime has no `lean`, `lake`, or `elan` executable.
- No suitable existing PR was modified. Ravel PR #1133 concerns conditional carrier/timesheet reconstruction; Ariadne PR #3042 concerns 2D-2C PIV projection identifiability; PR #3235 concerns SAT formalism. All remain separate open work.
- No Git branch/ref, tool, dependency, or subscription was created. Mersearch was not callable in this runtime; the four canonical request lanes remain occupied. GitHub was used only for known repository paths and existing PR/issue state, not as a substitute for Mersearch archive search.
- No SAT-O or Blockwave original equation was altered. No BEDROCK theory status was changed.

## Control-plane and role record

The live BEDROCK, AGENTS, 2026-10-26 Steering Charter, Three Paper Campaign, current onboarding, Revival Rotation V3 and thread-routing contract were read. The live 16 December Steering priority is stepwise construction of a working SAT model followed by H(s)H conversion; this bounded observation-design result does not satisfy that larger calculation priority. Lane 24 remains H(s)H generative geometry/worldtube/CODATA.

Ravel's historical remit is supported by direct user-role messages in the archived Syncmathcek conversation (primary co-theorist, conceptual cohesion, drift detection, epistemic hygiene, source/citation lineage, measurement/observable triangulation and worldtube/Kerr construction). No standalone signed Ravel specialist charter or authenticated current Ravel thread was found. Current Ravel README/STATE/CONTINUITY/INBOX were inspected; current main at preflight was `fe791032e52bf5af343fe061e48eb002e6aae94b`.

The existing :24 automation was read back as enabled/active with its exact original VEVENT:
`DTSTART;TZID=America/New_York:20261001T142400`
`RRULE:FREQ=HOURLY`
No task, enabled state, schedule, phase, conversation association, or task count was changed.

## Return cursor

`h1694:s2 / RAVEL_LABEL_ONLY / ORSON_NEXT / THREE_VIEW_PER_MODE_ONLY / JOINT_M1_M2_RANK2_AT_N3 / FOUR_GENERIC_FULL_RANK / FIVE_EQUIANGULAR_TIGHT_FRAME / JOINT_COVARIANCE_2SIGMA2_OVER_5_I / LEAN_NOT_RUN / REAL_MEDIUM_DATASETS_IDENTIFIED_NOT_RETRIEVED / NO_HSH_MAPPING / NO_PHYSICAL_PREDICTION / NO_THEORY_PROMOTION / ISSUE3442_SCOPE_COMMENT_READBACK / TASK_PRESERVED`
