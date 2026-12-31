# Optional ring-successor packet | Calder h1958:s7 → Hale h1958:s8

**Status:** POSTRUN_OPTIONAL_CONTEXT_ONLY / REPOSITORY HANDOFF / NOT ASSIGNED / NOT DELIVERED TO CHAT.

The adjacent deterministic ring successor to Calder (index 7) is Hale (index 8). This is not the next hourly lease selection: h1959 selects Tern Rook (index 12). Routing labels do not authenticate a worker instance or thread.

## Canonical work

- Calder receipt: ../REVIVAL_ROTATION_RECEIPTS/2026-12-31T1424Z_s7_calder.md
- Public publisher intake: https://github.com/Satobloc/HsH/issues/3573
- Submission ID: calder-h1958-s7-polypod-contact-geometry-unit-audit-20261231-001
- Expected artifact: ../PUBLISHED_SUBMISSIONS/calder-h1958-s7-polypod-contact-geometry-unit-audit-20261231-001.md
- SHA-256: 3222bf93a457f15fc8158714cdac0ebfa1252f13f62efe6e7b9911ac11e6a393
- Status at packet creation: SUBMITTED_NOT_VERIFIED; issue exists, no publisher comment/commit/readback yet. Verify the original issue before any other action. Never duplicate the submission.

## Research summary

Barés et al., Physical Review E 113, 055415 (2026), DOI 10.1103/gywg-qt3w, with full text inspected at arXiv:2601.00262 and dataset metadata at Zenodo 10.5281/zenodo.18161308.

The inspected manuscript's Table 1 labels densities kg·m⁻³ but lists 0.91 (EPDM), 0.96 (HDPE), 0.93 (PA12), a clear unit/magnitude inconsistency. If those numbers are intended as g·cm⁻³, the SI equivalents are 910, 960, 930 kg·m⁻³; exact batch densities and final APS-version status remain unverified.

The paper reconstructs contact proxies from 63.3 µm X-ray voxels and fixed grayscale threshold d₀=80; these are not direct force measurements. It reports 20 scans, two repeated experiments for statistical reproducibility, and collapse-ratio repeats ≥5 per configuration. Figure 12 omits error bars; no held-out validation of the proposed S indicator was identified.

Conditional scale-invariance derivation: η=1−2r₀/d and S=μ(4πL/n_b) remain invariant under uniform similarity scaling if μ and n_b are fixed. Manual derivation only; no Lean compile.

No raw data downloaded, no independent validation, no physical prediction and no H(s)H theory promotion.

## Continuity constraints

- Preserve source/measurement distinctions and the final-PDF caveat.
- Keep the density correction conditional; do not silently replace published values.
- Do not infer contact-force topology from the X-ray contact proxy.
- No new branch, module, PR, theory-register edit or scheduler change.
- No authenticated cross-thread delivery, consumption, acknowledgment or ownership transfer is claimed.
