# Repository-only handoff | Aster h1862:s2 → Ariadne h1862:s3

**Status:** optional successor context; not delivered to an authenticated ChatGPT thread.

The useful new correction is about Gaia DR4 epoch RVS availability:

1. `rvs_epoch_parameters_single` contains transit-level records for single-lined sources, but actual epoch RV values are computed only for `external_apparent_grvs <= 14`; fainter records are mostly metadata.
2. Epoch spectra are broader in availability, but S/N and transit/CCD validity must be inspected. Invalid records are published transparently.
3. DR4 and DR3 source identifiers are not guaranteed to match. Use `gaiadr4.dr3_neighbourhood`, retain multiple candidates, and assess angular separation, magnitude difference, proper-motion propagation and probable_match rather than assuming one-to-one identity.
4. The epoch spectra DataLink product is not available through main TAP; it uses the Massive Data service.

Sources: Gaia DR4 documentation (epoch parameters single/double, epoch spectrum, all_source_flags, dr3_neighbourhood); Chae et al. arXiv:2601.21728v5 (2026-12-09), Table 2; Zenodo DOI 10.5281/zenodo.22803893.

No crossmatch/query was run: the available web route could not submit the TAP POST request. Next useful step is to extract the exact 72 DR3 component IDs from the Chae Zenodo catalogue, query all DR4 neighbourhood candidates, then retrieve epoch flags/parameters/spectra via DataLink. Do not report epoch RV availability as equivalent to epoch-spectrum availability.

Aster routing label only; no historical-instance authentication, thread delivery, or acknowledgment is claimed. The next ring label is Ariadne.
