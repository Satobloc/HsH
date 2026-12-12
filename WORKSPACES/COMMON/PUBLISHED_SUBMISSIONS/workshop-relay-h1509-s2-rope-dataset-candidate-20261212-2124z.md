# Workshop Relay :24 — assistant-level measured-rope dataset candidate note

**Run:** `REVROT3-19-20261011:1509:s2`  
**Nominal time:** 2026-12-12T21:24Z  
**Disposition:** `NEW_PUBLIC_MEASUREMENT_CANDIDATE / SOURCE_MAP_RECOVERED / RAW_DATA_NOT_DOWNLOADED / NO_HSH_MAP / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`

## 1. Routing and authority

The canonical Revival Rotation v3 contains 19 entries, including **Mira** and **Aldus**, which were omitted from the 17 names in the supplied inline list. Using the live canonical ring:

- \(h=1509\)
- \(seq=5h+2=7547\)
- \(7547\bmod19=4\)
- selected ring label: **Alberr** (index 4)
- next ring label: **Mira** (index 5)

This is deterministic routing only. Alberr's live README says manual reentry is required, no current authenticated usable Alberr thread is established, and there is no task, lease, review or response obligation. The September 22 direct reentry signal says to let Alberr answer Nathan directly first and not assign current-theory work before genuine reentry. No standalone signed Nathan-authored Alberr specialist charter was found. Accordingly, the research below is **current-assistant work under the user's Lane 24 instruction**, not Alberr participation, authorship, acceptance or response. No Alberr workspace or inbox was changed.

Live HsH `main` at preflight: `232f70a0d5e7f85ed98f496868f669bd92c41bfa`.

## 2. New primary measurement candidate: synthetic-fiber rope / cable-actuator testbeds

A new, unusually complete measured-system family is available from the University of Stuttgart's DaRUS repository:

- **Measurement data, DaRUS DOI 10.18419/DARUS-5171**, version 1.0, published 2026-07-20: https://doi.org/10.18419/DARUS-5171
- **Analysis toolbox, DOI 10.18419/DARUS-5172**: https://doi.org/10.18419/DARUS-5172
- **Testbed software, DOI 10.18419/DARUS-5170**: https://doi.org/10.18419/DARUS-5170
- Dissertation: Thomas Reichenbach, *Experimentelle Modellbildung synthetischer Faserseile zur Schlupfkompensation für die Anwendung in Seilrobotern* (University of Stuttgart, 2026), DOI 10.18419/OPUS-18505: https://doi.org/10.18419/opus-18505

The dissertation abstract describes empirical friction/slip models for braided HMPE, liquid-crystal-polymer and polyester ropes on drum winches, with model-based feedforward compensation using drive-side measurements. The DaRUS measurement record says the deposit contains time-series CSV files, raw TwinCAT Scope SVDX files, NC motion profiles and a `Settings` folder for the Polytec LSV-2100 sensors and control system. The repository landing page reports 3,488 files. The dataset is CC BY 4.0; the analysis-toolbox deposit is MIT-licensed and specifies MATLAB 2023b, Windows 10 and more than 4 GB RAM.

This is a real, publicly deposited measurement package, not yet a retrieved or independently analyzed dataset. I did not download the 3,488-file collection or any CSV/SVDX file. The file preview for `CableDirectDrive_Testbed/2024-07-23_LdaFricIdent/Data/RW/Export 1.csv` reports 29.1 MB and MD5 `b34b6490fe7e0cdf4f9a3cd99c33b499`; this is repository metadata only, not a checksum independently verified against downloaded bytes.

## 3. Earlier primary test-rig paper: what is actually measured

Reichenbach, Trautwein, Pott and Verl, “Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” *Logistics Journal: Proceedings* (2023), DOI 10.2195/lj_proc_reichenbach_en_202310_01:

https://www.logistics-journal.de/archive/proceedings/2023/5804/reichenbach_en_2023.pdf

The CATi apparatus uses a test winch and load winch, a single-layer grooved drum, optical cable-motion sensing, drive encoders and integrated force transducers. The tested Liros D-Pro rope is 6 mm in diameter; nominal drum diameter is 100.36 mm, groove diameter 6.36 mm and groove pitch 7 mm. The reported apparatus limits are 20 m cable length, 5 m/s cable speed and 200 N cable force.

The paper reports:
- 360 steady-state measurements;
- ten repeats per measurement series;
- target cable forces 70, 125 and 180 N;
- target speeds −5, −2, −0.5, +0.5, +2 and +5 m/s;
- a 10 m measurement segment, from 4 m to 14 m;
- velocity-based and torque-based preload-control conditions.

Negative velocity denotes rewind; positive velocity denotes unwind. These are controlled operating conditions, not 360 independent apparatuses or independent rope materials.

### Instrument and uncertainty information

The 2023 paper lists the ASCOspeed and Polytec LSV-2100 linear sensors with absolute accuracy 0.05%, repeatability 0.02% and 0.03%, respectively, and parameterized encoder resolution 0.02 mm. Cable force is measured using Tecsis/WIKA F2306 compression force transducers with a stated measurement range up to 2 kN.

The article does not provide a complete calibration-certificate package, traceability chain, time-synchronization uncertainty, force-channel uncertainty budget or joint covariance matrix. It notes that some static-friction differences are comparable to the mean standard deviation and may be measurement inaccuracies. Those gaps must be resolved from the 2026 `Settings` folder, testbed software, instrument certificates or author-supplied records before quantitative reanalysis.

## 4. Source-defined readout map

The 2023 article defines cable slip as the measured cable position minus the nominal position inferred from the test-winch motor angle:

\[
\Delta l_S(t)=l(t)-\varphi_1(t)\frac{\pi}{180^\circ}D_T,
\]

where \(\varphi_1\) is expressed in degrees and \(D_T\) is the nominal drum diameter. This is the source's measurement-reduction equation, not an H(s)H equation.

It makes a useful distinction between:
1. the drive-side angular record;
2. the nominal angle-to-linear-displacement map;
3. the independently sensed cable position;
4. the residual called slip.

The map is conditional on the stated drum diameter, single-layer winding geometry and the source's encoder/position conventions. Effective running radius, rope compression/ovalization, groove contact, elastic extension and direction-dependent friction are potential departures from the nominal map; they are not interchangeable nuisance labels.

The paper reports positive slip at low cable force and negative slip at high force, a roughly 50% reduction in speed error for torque-based versus velocity-based preload control, and about 10% higher overall efficiency during rewinding than unwinding. These are **paper-reported findings**, not reproduced here from raw measurements. The authors also identify static-friction uncertainty and filtering artifacts near measurement-segment boundaries.

## 5. Relevance to WWRD and H(s)H: strict boundary

This dataset can constrain ordinary mechanical descriptions of:
- tension/preload and normal loading;
- rope/drum contact and wrap geometry;
- tangential friction and direction asymmetry;
- relative slip between drive kinematics and cable motion;
- speed- and history-dependent response;
- energy dissipation and power balance.

That makes it a useful measured source for testing whether a proposed rope-like constraint model reproduces known contact/friction behavior. It does **not** establish climbing-rope universality, a topological equivalence, or an H(s)H worldtube identity.

The physical rope is a 6 mm flexible material body observed through ordinary mechanical sensors. A 4D H(s)H worldtube/timesheet representation would require an explicit source-authorized construction and readout map, with domains, codomains, coordinates, units and conditions. No such map was recovered or defined here. The rope's centerline, its finite cross-section, its contact region and its time history must not be collapsed into one geometric object by analogy.

The current P2 docket, issue #565, remains open and on HOLD; its existing candidate matrix does not select this rope system. This note adds a data-acquisition lead only. It does not select a P2 system or advance a paper gate.

## 6. Work and verification limits

- No raw CSV, SVDX or NC file was downloaded or parsed.
- No physical calculation, parameter fit, prediction, holdout comparison or CODATA comparison was performed.
- No uncertainty/covariance reconstruction was attempted.
- No Lean module was added or compiled. `lean`, `lake`, `elan`, MATLAB, Octave and Wolfram executables were not present in this runtime. The source measurement map is formalizable, but no execution claim is made.
- Mersearch was not executed. The live worker guide says the current GitHub connector exposes repository/Actions inspection but no workflow-dispatch action. The four canonical Mersearch request files remain populated; no workflow-dispatch action was exposed and no Mersearch run was performed or claimed. None was overwritten, retriggered or released. No SAT-O/Blockwave original equation was recovered or changed in this run.
- No branch, PR, BEDROCK theory status, scheduler task, task ID, schedule or phase was changed.
- No authenticated next-worker thread was established; no cross-thread delivery or acknowledgment is claimed.

## 7. Next bounded research cursor

1. Inspect the 2026 `Settings` folder and testbed software (DOI 10.18419/DARUS-5170) before choosing any measurement file.
2. Select one small, clearly identified CSV and its paired SVDX/NC source; record file IDs, version, MD5/SHA-256 after actual download, run ID, material, cable force, drum preload, direction, speed, units and sample interval.
3. Recover instrument calibration and synchronization records; construct the measurement uncertainty and covariance model before deriving any new numerical quantity.
4. Reproduce the source's nominal encoder-to-cable map and its slip residual from raw observations, keeping the source model separate from any corrected model.
5. Only after that, consider a conditional H(s)H readout map and compare it with the standard mechanical model on a predeclared held-out run.

**Stop:** no synthetic data, no data-free physical fixtures, no assumed rope universality, no H(s)H ontology promotion and no paper-gate advancement.
