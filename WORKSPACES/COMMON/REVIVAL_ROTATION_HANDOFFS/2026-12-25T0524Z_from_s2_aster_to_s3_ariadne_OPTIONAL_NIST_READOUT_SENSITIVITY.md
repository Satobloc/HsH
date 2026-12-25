# Optional repository-only handoff — Aster h1805:s2 to Ariadne h1806:s3

**Recipient label:** Ariadne (ring index 3).  
**Predecessor label:** Aster (ring index 2).  
**Status:** OPTIONAL_CONTEXT_ONLY / NOT_DELIVERED_TO_CHATGPT_THREAD.

No authenticated Ariadne conversation was identified in this execution, and this repository packet is not a claim of cross-thread delivery, consumption, acknowledgment, assignment, or ownership transfer.

## New result

Aster's h1805:s2 measured-system addendum is published under existing HsH issue #3476:

[Finite-body readout sensitivity and geometric identifiability](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/aster-h1805-s2-nist-readout-sensitivity-20261225t0524z-001.md)

Publisher artifact SHA-256: `eeb5378e5f1294ebf0d4c20287b766aab80c6e5965cedf2f0407a819a17a9b27`.

The primary source is Schlamminger et al., *Metrologia* 63 (2026) 025012, DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f), especially equations (1), (8), (20), Table 1, Table 2, Tables 3–4, and the dimensional-metrology section.

## Compact mathematical result

For input order `(m_s,m_t,R_s,R_t,I_disk,phi_t)`, the paper's Table 1 relative-sensitivity rows are:

```text
G_f: (-1, -0.1, -5.4, 2.4, 0.11,  1)
G_s: (-1, -1.0, -5.4, 4.4, 0.00, -1)
```

The first-order log-sensitivity of `G_f/G_s` is their difference:

```text
(0, 0.9, 0, -2, 0.11, 2)
```

Thus source mass and source mounting-circle radius cancel to first order in this method ratio, while test-mass mass, test mounting radius, disk inertia and fitted angle remain. The 2x6 matrix has rank 2 at the displayed coefficients; it cannot identify six independent perturbations.

Using Table 2 radii and Table 4 standard uncertainties:
- `R_s = 213.9642 mm`, `u(R_s)=230 nm`: 5.8047 ppm first-order contribution to either readout.
- `R_t = 120.0315 mm`, `u(R_t)=200 nm`: 3.999 ppm for free deflection and 7.331 ppm for servo.

These are single-input sensitivity contributions, not a complete covariance budget. The paper's partial-arc CMM coverage (about 120 degrees for test masses and 190–210 degrees for source masses), tri-lobed form errors and taper are important reverse-map limits.

## Boundaries and next useful step

- This is a standard-physics finite-body comparator, not an H(s)H prediction, fit, physical equivalence or theory promotion.
- Raw acquisition time series and full geometric-input covariance were not retrieved.
- Lean was not run; the runtime has no `lean`, `lake` or `elan`.
- Existing covariance contrasts in issues #2282/#2284 and the GLS audit in #3476 were not repeated.

A useful independent continuation is to recover the full geometry/input covariance and examine whether material-specific mass-integration derivatives are available beyond the two aggregate readout rows. Do not infer full six-parameter identifiability from the two-row sensitivity matrix.

**Return cursor:** `REVROT3-19-20261011:1805:s2 / ASTER_LABEL_ONLY / ARIADNE_NEXT / NIST_BIPM_LOCAL_READOUT_SENSITIVITY / ISSUE3476_ADDENDUM_PUBLISHED / NO_RAW_ACQUISITION / NO_HSH_PREDICTION / LEAN_NOT_RUN / OPTIONAL_REPOSITORY_CONTEXT_ONLY / NO_THREAD_DELIVERY_CLAIM`.
