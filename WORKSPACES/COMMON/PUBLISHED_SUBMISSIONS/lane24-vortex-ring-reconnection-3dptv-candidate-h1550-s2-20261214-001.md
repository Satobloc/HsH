# Lane 24 source-readiness — 3D PTV vortex-ring collision and reconnection

**Disposition:** MEASURED CONTACT/RECONNECTION CANDIDATE / SOURCE-VERIFIED / NOT SELECTED FOR P2 / NO RAW-DATA REANALYSIS / NO H(s)H PREDICTION.

**Primary source:** Takumi Matsuzawa, Noah P. Mitchell, Stéphane Perrard and William T. M. Irvine, “Creation of an isolated turbulent blob fed by vortex rings,” *Nature Physics* 19, 1193–1200 (2023), DOI [10.1038/s41567-023-02052-0](https://doi.org/10.1038/s41567-023-02052-0). The companion *Physical Review Fluids* Gallery of Fluid Motion article is “Turbulence through sustained vortex ring collisions,” 8, 110507 (2023), DOI [10.1103/PhysRevFluids.8.110507](https://doi.org/10.1103/PhysRevFluids.8.110507).

## 1. Identifiable measured system

The experiment generates coherent water vortex rings through multiple chamber orifices using a piston actuator. Eight incoming rings are arranged to collide in the chamber. The authors report:

- A single-shot collision at initial Reynolds number approximately 1000.
- Reconnection producing six outgoing secondary rings.
- Each outgoing ring contains four sections carrying particles from four distinct parent rings.
- Repeated injection at 0.2 Hz produces repeated coherent reconnections; at 4 Hz, outgoing rings interact with subsequent incoming rings and a sustained turbulent region forms.
- Helicity transfer from injected coherent rings to the turbulent state is measured and discussed.

The 2023 paper is a distinct ring–ring collision/reconnection experiment. It is not the finite-wall collision in issue #1684, the rotating-fluid ring experiment in #1662, or the bubble/particle-vortex candidates in #1339. A bounded search of those records and the P2 docket found no existing Matsuzawa/Irvine record.

## 2. Measurement chain and resolution

The authors combine several measurement modalities:

- 2D PIV at three magnifications, with spatial resolutions 0.5, 1.3 and 2.4 mm.
- 3D particle tracking velocimetry (PTV), using three to four high-speed cameras, pulsed laser illumination, timing equipment and the Shake-the-Box tracking method.
- More than 100,000 fluorescent tracer particles are tracked in the illuminated volume.
- Lagrangian particle trajectories are binned to obtain an Eulerian velocity field. The article describes a 3D-plus-time (4D) velocity field; this is not a four-spatial-dimensional reconstruction.
- The reported PTV measurement volume is approximately 120 × 100 × 80 mm, with voxel width about 2.9 mm and an average of three to seven trajectories per voxel. Voxels without trajectories are linearly interpolated or filled from neighboring values.

The paper’s Fig. 2 trajectory visualization superimposes tracks from five runs for visibility. It must not be treated as a single-run realization. Supplementary videos provide public visual evidence of the reconnection process, but are not substitutes for the underlying calibrated particle tracks or velocity arrays.

## 3. Observables and model boundary

Reported measurement/analysis products include Lagrangian trajectories, 3D velocity fields, mean and fluctuating energy, enstrophy, dissipation, mass/enstrophy flux, and helicity-related transport.

A source-grounded processing map is:

[
	ext{tracked particle trajectories}
longrightarrow
	ext{binned } mathbf{u}(x,y,z,t)
longrightarrow
{	ext{energy, enstrophy, flux, helicity observables}}.
]

This is a reconstruction of the experimental data-reduction chain, not an H(s)H forward map. The article does not provide a primary, calibrated vortex-core-radius time series comparable to the NASA HVAB core-size spreadsheet. It is therefore strongest as a 3D reconnection/topology and transport candidate, not yet as a core-radius calibration dataset.

## 4. Data custody and admission

The article states that plotted data and other findings are available from the corresponding author on reasonable request; the processing/analysis code is also available on request. Supplementary figures, tables and videos are publicly listed. No raw image sequence, calibrated particle-track file, voxel field, covariance package, checksum or versioned downloadable dataset was acquired in this activation.

Accordingly:

- MEASURED SYSTEM: identified.
- Experimental methods and reported spatial/temporal representation: source-recovered.
- Raw data and calibration package: NOT ACQUIRED.
- Per-voxel covariance and interpolation mask: NOT RECOVERED.
- Independent holdout: NOT DEFINED.
- H(s)H geometry-to-instrument map: NOT DEFINED.
- Physical calculation, CODATA comparison, fit or prediction: NOT PERFORMED.

No graph-digitized values or synthetic physical fixtures are used.

## 5. Relevance and limits

This is a strong observed contact/reconnection comparator because coherent finite-core vortex rings collide, reconnect, exchange material/particle lineage and produce new rings. It may support tests of explicit topology-changing and transport maps.

It does **not** establish that vortex tubes obey climbing-rope mechanics, that a mechanical rope is physically equivalent to a vortex core, or that a universal rope constraint applies across fluids. The WWRD rope picture remains a first-blush geometric heuristic. The experiment supplies a real fluid-mechanical comparator, not a rope-law validation.

The measured 3D-plus-time field could eventually support a worldtube-oriented reconstruction only after the raw trajectory, calibration, frame, interpolation and uncertainty data are obtained and a specific H(s)H projection/readout is independently defined. No 4D Euclidean geometry is inferred from the word “4D” in the experimental paper.

## Sources

- [Nature Physics article and data-availability statement](https://www.nature.com/articles/s41567-023-02052-0)
- [Author-hosted full article PDF](https://irvinelab.uchicago.edu/papers/s41567-023-02052-0.pdf)
- [Physical Review Fluids 3D PTV paper](https://doi.org/10.1103/PhysRevFluids.8.110507)
- [Author-hosted full PR Fluids PDF](https://knowledge.uchicago.edu/nanna/record/11760/files/PhysRevFluids.8.110507.pdf?registerDownload=1&version=1&withMetadata=0&withWatermark=0)
