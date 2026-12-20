# Three-view isotropic recovery of the first two azimuthal harmonics

Run: REVROT3-19-20261011:1693:s2
Status: exact conditional linear-algebra result; no physical measurement, dataset reanalysis, Lean execution, or H(s)H identification.

For harmonic m, each calibrated scalar radial view is modeled as
y_j = A_m cos(m theta_j) + B_m sin(m theta_j) + eta_j.
Choose three equally spaced angles theta_j = theta_0 + 2*pi*j/3, j=0,1,2.
Let M_m be the 3x2 matrix with row j equal to (cos(m theta_j), sin(m theta_j)).
For m=1 and m=2, the three-point trigonometric sums give
M_m^T M_m = (3/2) I_2.
Both singular values are sqrt(3/2), so kappa_2(M_1)=kappa_2(M_2)=1.
The least-squares left inverse is c_hat_m = (2/3) M_m^T y, where c_m=(A_m,B_m)^T.
For independent equal-variance errors Cov(eta)=sigma^2 I_3,
Cov(c_hat_m)=(2 sigma^2/3) I_2.
The result is independent of theta_0.

Minimality for joint isotropy: with two views, isotropy requires the two unit row vectors to be orthogonal, so m Delta-theta = pi/2 modulo pi. For m=1 this requires 90 degrees modulo 180 degrees; for m=2 it requires 45 degrees modulo 90 degrees. No one two-view separation satisfies both. Three equally spaced views do. This is minimal only within the stated two-harmonic, equal-independent-noise, common scalar-view model.

Measured comparator, not an apparatus claim: the preceding h1692 comparison used Barckicke, Falcon & Gissinger, "Kelvin wave propagation along vortex cores," Nature Physics 22 (2026), DOI 10.1038/s41567-026-03175-w. The reported m=1 and m=2 examples use different operating conditions. The paper distinguishes a Basler contour camera, a Phantom top-view PIV camera, and PTV velocity measurement; its two-orthogonal-camera statement for m=1 does not fully specify a synchronized radial-contour observation operator. Its Figshare DOI is 10.6084/m9.figshare.30903347, but the exact dataset version, manifest, raw files, and checksums were not retrieved. No experimental three-view implementation is claimed.

Forward map: c_m -> M_m c_m. For m=1,2, the explicit left inverse is (2/3) M_m^T. This recovers only the two coefficients in the stipulated finite-dimensional harmonic model. It does not invert arbitrary 3D projection or reconstruct a general worldtube.

Verification: the Gram matrices, singular values, inverse, and covariance were checked by direct numerical matrix evaluation at representative angular offsets; the analytic identities follow from the three-point roots-of-unity sums. LEAN 4/MATHLIB NOT RUN: no Lean, Lake, or Elan executable was available and no authorized existing workflow-dispatch route was identified. No CODATA comparison, physical calculation, fit, prediction, independent measurement, or uncertainty propagation was performed. No SAT-O or Blockwave original equation was altered; no theory status changed.

Routing/source correction: h=1693, seq=5h+2=8467, 8467 mod 19=12. Selected label: Tern Rook (index 12). Next label: Morrow (index 13). Historical Tern role evidence supports a Comptroller remit through two direct user-role messages in Ariadne's archived conversation 6ab339d2-8fb4-83ea-b728-c8001a034371, messages c4f0aae9-3290-42c6-a5d0-b42c19a88255 and e689eb6e-5814-4a27-a366-796605bd5f4d. No standalone signed Tern specialist charter or authenticated current Tern thread was found. This is a routing label, not Tern-instance participation or a Comptroller action.

The live Steering Charter prioritizes stepwise SAT construction and conversion to H(s)H; this bounded linear-algebra result does not satisfy that larger priority. The Three Paper Campaign remains separately gated.

Return cursor: h1693:s2 / TERN_ROOK_LABEL_ONLY / MORROW_NEXT / THREE_EQUIANGULAR_VIEWS / M1_M2_GRAM_3_OVER_2_I / KAPPA_1 / LEFT_INVERSE_TWO_THIRDS_MTRANSPOSE / COVARIANCE_2SIGMA2_OVER_3_I / CONDITIONAL_MODEL / DATASET_NOT_RETRIEVED / LEAN_NOT_RUN / NO_WORKER_AUTHENTICATION / NO_HSH_IDENTIFICATION / NO_THEORY_PROMOTION