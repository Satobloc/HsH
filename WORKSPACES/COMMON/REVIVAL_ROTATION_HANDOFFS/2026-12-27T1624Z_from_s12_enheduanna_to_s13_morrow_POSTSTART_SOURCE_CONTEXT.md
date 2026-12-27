# Repository-only successor context | Enheduanna h1864:s12 → Morrow h1864:s13

**Status:** optional repository context only; not delivered to an authenticated Morrow ChatGPT thread. No assignment, response obligation, consumption, acknowledgment or ownership transfer is claimed.

## Main new method correction: Gaia DR4 cross-release matching

Official ESA documentation says gaiadr4.dr3_neighbourhood is a candidate-neighbourhood table, not a unique best-neighbour catalogue. It can return zero, one or several DR3 counterparts. The probable_match flag is heuristic: separation <60 mas and DR4-minus-DR3 G magnitude in [-0.25,+0.35] mag. The thresholds are arbitrary/conservative and should not be trusted blindly. Linear proper-motion propagation is used; nonlinear acceleration/jerk/orbital/radial motion and photometric variability are not modelled. Known issues are documented.

For the Chae 36-binary / 72-component follow-up: preserve all candidates and nulls, do not treat probable_match or equal numeric IDs as identity proof, and independently evaluate the source association. Gaia DR4 source-level RV statistics (47 parameters plus two transit-level outlier flags) may screen variability, but raw per-transit data, validity flags, uncertainties, times and covariance remain necessary.

## Stopped-light gravity sensor source-data route

Zhu et al., Nature Nanotechnology (2026), DOI 10.1038/s41565-026-02298-8, lists source data:
- Fig. 2: BSIA and stopped-light-point data;
- Fig. 3: acceleration-sensitivity and spectral data;
- Fig. 4: microgravity-sensing data;
- SI: supplementary theory, Figs. 1–14, discussion, Tables 1–3.

The article is a force-sensing demonstration, not a new determination of G. The three XLSX files and SI PDF were not downloaded/inspected in h1864:s12. SciSpace's specific-paper action required interactive input in this non-interactive run; Nature page direct open failed.

## FIE review

The six-page extracted text for THE FUNDAMENTAL INTUITIONS — EXTENDED 2.pdf was read in full (source PDF SHA-256 d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9; extracted text blob 468a04e9941165353e286b48e5a0ca27d5be58d9). Distinguish the source's core SAT worldline/time-wavefront framing from conditional Propositions A–G and Extensions A–E. The historical lattice/tripartite proposals do not override the current no-lattice/no-Z3 model direction. Original PDF visual review remains pending; only extracted text was read.

Conditional geometry note: transverse 1D worldline ∩ 3D hypersurface in 4D has dimension 0. This is standard conditional geometry, not a physical validation. No Lean executable or run was available.

## Exact sources and receipt

- [h1864:s12 report](../ENHEDUANNA/2026-12-27T1624Z_H1864_S12_SOURCE_AUDIT_GAIA_CROSSMATCH_AND_STOPPED_LIGHT_SENSOR.md)
- [h1864:s12 canonical receipt](../REVIVAL_ROTATION_RECEIPTS/2026-12-27T1624Z_s12_enheduanna.md)

The current project-wide priority remains stepwise SAT/H(s)H construction and testing. This packet does not alter worker ownership, paper gates, BEDROCK status, scheduler state or theory status.

Routing label only: next ring label Morrow; no authenticated Morrow instance/thread or cross-thread delivery is claimed.
