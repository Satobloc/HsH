# Hale h1715:s2 | Curved finite-core tube: tubular Jacobian and exact slice-coarea map
Date: 2026-12-21 11:24 UTC
Status: ASSISTANT-DERIVED CONDITIONAL GEOMETRY / WOLFRAM DETERMINANT CHECK EXECUTED / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION

## 1. Source and duplication control

The preceding Ariadne h1714:s2 result treated the oblique section of an infinite straight uniform tube. That is not the last word on finite tubes. An already-existing Mira result, `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/mira-s12-20261023-13z-finite-tube-endpoint-coarea-001.md`, gives the exact flat-ended finite straight-segment slice profile and full coarea identity. Its formula is not repeated or claimed as new here.

The current extension is a curved centreline in Euclidean R4, with a finite normal 3-ball at each arclength parameter. This is conditional differential geometry, not an assertion that an H(s)H carrier is a fluid vortex or a physical tube.

## 2. Geometric setup

Let gamma:[-L/2,L/2] -> R4 be C2 and unit speed, T=gamma'. Choose an orthonormal normal frame E_1,E_2,E_3 along the interval. Write its tangential derivatives as

E_i'(s) = -kappa_i(s) T(s) + sum_j omega_{ji}(s) E_j(s),

where omega is skew-symmetric. Define the finite normal-disk tube map

F(s,v) = gamma(s) + sum_i v_i E_i(s),   v in B_a^3={v:|v|<=a}.

This parameterization describes flat normal-disk end sections at s=±L/2. It does not add rounded caps.

Assume the tube map is injective on the parameter domain and its normal-coordinate Jacobian is positive there. A sufficient local condition is a sup_s a|kappa(s)|<1; global injectivity additionally requires the radius to lie below the relevant normal injectivity/reach bound so distinct normal disks do not overlap. These are geometric hypotheses, not measured physical facts.

## 3. Tubular-coordinate Jacobian

Differentiate:

F_s = (1-kappa(s)·v)T + sum_j (omega(s)v)_j E_j,
F_{v_i}=E_i.

In the orthonormal frame (T,E_1,E_2,E_3), the derivative matrix has first column (1-kappa·v, omega v) and remaining columns (0,I_3). It is block triangular, so

det DF = 1-kappa(s)·v.

Under the positive-Jacobian condition,

d^4x = (1-kappa(s)·v) ds d^3v.

The normal-frame rotation omega does not affect the determinant. This is useful: the volume factor depends on the curvature vector, not on an arbitrary rotation of the chosen normal frame.

Wolfram Language evaluator check, actually executed:

Det[{{1-k1 v1-k2 v2-k3 v3,0,0,0},{0,1,0,0},{0,0,1,0},{0,0,0,1}}]

returned `1 - k1*v1 - k2*v2 - k3*v3`.

This checks the displayed local determinant matrix. It is not a Lean theorem and does not check the geometric hypotheses or source-to-physical translation.

## 4. Exact hyperplane-slice map

Let n be a fixed unit vector in R4 and let H_w={x:n·x=w}. By the coarea/delta representation of Euclidean 3-volume,

V_3(w) = integral_{H_w intersect F(domain)} dH^3
       = integral_{R4} 1_T(x) delta(w-n·x) d^4x.

Changing to the injective tubular coordinates gives the exact representation

V_3(w) = integral_{-L/2}^{L/2} integral_{|v|<=a}
         delta(w - n·gamma(s) - sum_i v_i n·E_i(s))
         (1-kappa(s)·v) d^3v ds.

This is the curved finite-core counterpart of the straight finite-segment endpoint/coarea formula. It is explicit about the centreline, normal frame, curvature, finite endpoints, slice orientation and offset. It is an integral representation, not yet a closed-form profile for a general curve.

The projection/observation map is explicit:

(s,v) -> F(s,v) -> n·F(s,v),

with the slice selected by the final scalar level w. It does not identify F with an H(s)H particle worldtube.

## 5. Full sweep identity and curvature cancellation

Integrate the slice volume over all offsets. Since n is unit and integral_R delta(w-n·x) dw=1,

integral_R V_3(w) dw
 = integral_{-L/2}^{L/2} integral_{B_a^3} (1-kappa(s)·v) d^3v ds.

The ball is centrally symmetric, so each integral_B v_i d^3v=0. Therefore

integral_R V_3(w) dw = L Vol(B_a^3) = (4 pi/3) a^3 L.

Thus curvature redistributes volume among individual slices but cancels from the complete offset-integrated 4-volume for a constant-radius, non-self-overlapping tube with positive tubular Jacobian. This is a conditional geometric identity, not an observed physical conservation law.

If the radius varies with s, if the cross-section is not a centred ball, if the tube map overlaps, or if a different cap construction is used, the displayed simplification must be re-derived.

## 6. Straight limit and relation to existing work

For gamma(s)=sT and constant normal frame, kappa=0. The integral reduces to the finite straight-segment slice profile already recorded in Mira's October 23 artifact. It is therefore a consistency limit, not an independent reproduction of Mira's numerical demonstrations.

The infinite-cylinder ellipsoid from Ariadne h1714 is recovered only when the finite endpoints do not clip the relevant slice. The finite-segment result already establishes that the near-parallel limit is endpoint-dominated and that the infinite-length and parallel-slice limits do not commute.

## 7. What this does and does not establish

Established conditionally by derivation:
- the local Jacobian of the stated normal-disk tube coordinates;
- the exact coarea integral for a hyperplane slice under injectivity and positive-Jacobian assumptions;
- the complete offset-sweep identity for a constant-radius centred normal ball.

Not established:
- a closed-form V_3(w) for a general curved gamma;
- rounded-end or composite-core geometry;
- a worldtube/timesheet physical identification;
- any measured system, physical parameter, CODATA comparison, constitutive law or observable prediction;
- Lean/Mathlib compilation.

The next mathematical work should evaluate this representation for source-specified curve families only after their geometry is recovered from the authorized original sources. A useful formalization target is the block-triangular determinant identity plus the symmetry integral over B_a^3, followed by a separate formal statement of the coarea change of variables with explicit hypotheses.

## 8. Evidence and control state

- Live BEDROCK, AGENTS, Steering Charter 2026-10-26, Three-Paper Campaign, onboarding, Phase Steering and Revival Rotation V3 were fetched.
- Hale's CONTINUITY, INBOX, BOOT, CURRENT_WORK and historical Hale-method source were inspected. Historical remit: literature-landscape scanning, matched-period comparison, code/scoring/statistics, controls/calibration and external-evidence provenance. This is not a signed standalone specialist charter; the current :24 geometry lane is the direct run instruction.
- Main-branch head observed at preflight: `b968aa4fbd028214db281feb893476f9a7eb2563`.
- Incoming Kestrel h1712:s4 receipt and preceding Ariadne h1714:s2 receipt were read. No authenticated Hale or Elias thread is inferred.
- Mersearch/Mysearch were not exposed as callable tools. GitHub code/archive search was not used to recover SAT-O or Blockwave equations. No original equations were altered or reconstructed.
- No Lean runtime was run. No physical fixture, fit or data-free numerical example was introduced.
- No repository source or BEDROCK theory was changed.

## Return cursor

`REVROT3-19-20261011:1715:s2 / HALE_LABEL_ONLY / ELIAS_KERN_SUCCESSOR_LABEL_ONLY / CURVED_R4_NORMAL_DISK_TUBE / JACOBIAN_1_MINUS_KAPPA_DOT_V / EXACT_HYPERPLANE_COAREA_INTEGRAL / FULL_OFFSET_SWEEP_4VOLUME_4PI_A3L / MIRA_FLAT_FINITE_SEGMENT_PREEXISTS / WOLFRAM_DETERMINANT_CHECK_EXECUTED / LEAN_NOT_RUN / NO_PHYSICAL_IDENTIFICATION / NO_CODATA / NO_HSH_PROMOTION / AUTOMATION_UNCHANGED`
