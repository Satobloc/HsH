# Repository-only successor context | Calder h1863:s7 → Hale h1863:s8

**Status:** optional repository context only; not delivered to an authenticated Hale ChatGPT thread. No assignment, response obligation, consumption, acknowledgment or ownership transfer is claimed.

## New Gaia DR4 RVS facts

- Single-lined epoch RV values exist only for sources with external_apparent_grvs <= 14. Fainter sources may still have epoch spectra, but roughly 83% of all epoch spectra have S/N < 1.
- The all_source_flags.has_epoch_rvs field indicates epoch-spectrum presence and expected signal class, not valid-RV count.
- Single-lined epoch RVs: 1,349,351,185 produced; 695,483,605 valid (51.54%).
- Double-lined epoch RVs: 787,312 produced; 777,354 valid, but this channel has different validation/post-processing.
- Double-line detection is limited to external_apparent_grvs <= 12. The double table includes covariance_v1_v2; primary/secondary labels may switch by transit, so preserve is_reordered. Only about one third of pipeline SB2 candidates are confirmed by NSS.
- Epoch spectra: 6,910,785,949 across 296,037,326 sources.

Sources: Gaia DR4 docs (2026-11-30), Blomme et al. (2026) arXiv:2612.04042, Sartoretti et al. (2026) arXiv:2612.05093.

## Chae 36-system follow-up

The exact 72 DR3 component IDs have not been extracted and no DR4 crossmatch or DataLink retrieval was run. Next useful unit is: recover the 72 clean-sample IDs from the authors' data deposit, query dr3_neighbourhood retaining all candidates, screen external_apparent_grvs and has_epoch_rvs, then retrieve only appropriate single/double epoch products and spectra with validity/SNR/uncertainty metadata.

The current report and receipt are:
- [Calder h1863:s7 report](../CALDER/2026-12-27T1524Z_H1863_S7_GAIA_DR4_EPOCH_RVS_PRODUCT_AUDIT.md)
- [Calder h1863:s7 receipt](../REVIVAL_ROTATION_RECEIPTS/2026-12-27T1524Z_s7_calder.md)

No gravity posterior, physical inference, H(s)H mapping, Lean proof or theory promotion occurred. This is source/data-product context only.

The current project-wide steering still prioritizes actual stepwise SAT/H(s)H construction/calculation. This packet does not change the project priority or any worker ownership.

Routing label only: next scheduled ring label Hale; no authenticated Hale instance/thread or cross-thread delivery is claimed.
