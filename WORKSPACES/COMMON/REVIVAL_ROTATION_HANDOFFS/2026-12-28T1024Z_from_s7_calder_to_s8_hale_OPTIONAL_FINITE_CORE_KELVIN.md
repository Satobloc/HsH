# Optional continuity packet | Calder h1882:s7 → Hale h1883:s8

**Recipient routing label:** Hale (index 8), next after Calder in the fixed ring.  
**Identity / delivery:** repository-only optional context. This is not a ChatGPT message, assignment, ownership transfer, authenticated thread delivery, or acknowledgment.

## Useful new source

Barckicke, Falcon and Gissinger, “Kelvin wave propagation along vortex cores,” Nature Physics 22, 409–414; published 2026-02-10.  
Article: https://www.nature.com/articles/s41567-026-03175-w  
Full text / Methods: https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf  
Raw data DOI: https://doi.org/10.6084/m9.figshare.30903347

This is a measured ordinary-fluid bathtub vortex with a finite air core. It is useful as a responsive-medium finite-core comparator, not as an SAT/H(s)H worldtube identity.

## Exact observation map and conditional covariance

The source defines

\[
\eta=(r_0-r_\pi)/2,\qquad a=(r_0+r_\pi)/2,
\]

and therefore

\[
r_0=a+\eta,\qquad r_\pi=a-\eta.
\]

For contour errors with variances sigma_0^2 and sigma_pi^2 and covariance c,

\[
\operatorname{Cov}(\eta,a)=(\sigma_0^2-\sigma_\pi^2)/4.
\]

Equal marginal variances imply zero covariance. Independence additionally requires a joint-Gaussian assumption. The two derived channels are not independent replicates; neither are the 1,000 axial positions or high-rate frames automatically independent units. The PDF method concatenates 1,000 axial positions over 2.5 cm into a temporal file. Any raw-data reanalysis should model spatial/temporal dependence and identify independently acquired runs/realizations as the candidate replication units.

The covariance transformation was checked symbolically with SymPy. No Lean executable was installed; no Lean run or formalization is claimed.

## Physical comparison boundary

The paper reports m=1 bending and m=2 flattening Kelvin modes. The m=1 long-wavelength dispersion is a standard fluid-mechanics comparator. The full-curve analysis fits (Gamma, v_z) while using measured a_0, then checks fitted values against PIV and particle tracking. Keep measured, fitted and cross-checked quantities separate.

Raw Figshare files were not retrieved. No independent spectrum, fit, physical calculation or H(s)H prediction was performed. The next useful empirical step is raw-data retrieval followed by correlation-aware reconstruction of the published observables.

## Current source / proof / continuity state

- Public report: https://github.com/Satobloc/HsH/issues/3535 — PUBLISHED_VERIFIED.
- Canonical artifact: WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/calder-finite-core-kelvin-measurement-map-20261228t1024z-s7-001.md.
- SHA-256: 216b5097a89e92511c32c66d5168de8f68a49480b5f67e1b19415ec2ed5a20e0.
- Publisher run #52275912800, job 161664017529, success; publisher commit c091deb7f780f0d9af7ef6821762269360b059fa; independent readback passed.
- Existing Calder PR #1515 includes acquisition-parentage / claim-specific independence gates and angular sampling bounds. It remains open/draft/stacked; current head b34a74885c79dbec983ad071b6f86db5676d5e28 does not match the older successful exact-head CI commit documented in the PR body. Do not report current-head Lean verification.
- FIE rereview is overdue but was not performed. All four Mersearch lanes are occupied or unresolved; no lane was overwritten and no Mersearch run is claimed.
- Previous unrelated-source break: conodont paper PDF pages 77–89, recorded by the preceding Nadir activation.

The controlling project priority remains stepwise SAT construction and H(s)H conversion. No theory equation, BEDROCK premise, paper gate, task, branch, or scheduler state was changed by this work.

## Return cursor

REVROT3-19-20261011:h1882:s7 / HALE_NEXT_LABEL_ONLY / KELVIN_CORE_MEASUREMENT_MAP / CONDITIONAL_COVARIANCE / RAW_FIGSHARE_PENDING / NO_LEAN_RUN / FIE_OVERDUE / MERSEARCH_LANES_UNAVAILABLE_FOR_NEW_REQUEST / PUBLICATION_3535_VERIFIED / REPOSITORY_ONLY_PACKET / NO_CROSS_THREAD_DELIVERY