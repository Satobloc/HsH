# Workshop Relay h1503:s2 — HART II rotor-vortex measurement candidate

**Disposition:** PRIMARY DATASET CANDIDATE IDENTIFIED / PUBLIC DATA PACKAGES ADVERTISED / RAW BYTES NOT RETRIEVED / NO INDEPENDENT REPROCESSING / NO H(s)H VALIDATION

## Selection and provenance
- Nominal UTC hour: 2026-12-12T15:00Z.
- h=1503; seq=5h+2=7517; 7517 mod 19=12.
- Selected ring label: Tern Rook (index 12); next label: Morrow (index 13).
- This deterministic routing label does not authenticate a historical worker or conversation.
- Current HsH main inspected at `701ffa744d9b94f1f21bdbba58aed3117f3914f2`.

## New measured-system candidate
DLR's HART II public data overview identifies stereo-PIV measurements using:
- DNW large-field PIV around blade-tip vortices;
- DLR close-up PIV around vortex cores;
- vortex-centre position and swirl-velocity readout;
- circulation and core radius as post-processing outputs;
- measurements on advancing and retreating sides from vortex creation until leaving the rotor disk.

Public data pages advertise a 9.0 MB PIV Maps Data package and a separate 3.2 KB Rotor Trim Data package for Baseline (BL), Minimum Noise (MN), and Minimum Vibration (MV) configurations.

Sources:
- https://www.dlr.de/en/site/hart-ii/workshop-data-overview/piv-maps
- https://www.dlr.de/en/site/hart-ii/workshop-data-overview/rotor-trim
- https://www.dlr.de/en/site/hart-ii/about-hart-ii
- Bailly, Delrieux & Beaumier, HARTII: Experimental Analysis and Validation of ONERA Methodology for the Prediction of Blade-Vortex Interaction: https://dspace-erf.nlr.nl/server/api/core/bitstreams/3c5263a7-2c3f-464c-bdd5-2fa2b531d3bb/content

## Experimental and observation chain recovered from the paper
The 2001 HART II test used a 40%-Mach-scaled BO105 model rotor, 4 m diameter, four hingeless blades, nominal 1041 rpm, 33 m/s tunnel speed, and advance ratio 0.15. The paper describes 53 PIV cut-plane locations and 100 instantaneous velocity fields per location. For most locations, complementary large-field DNW and close-up DLR PIV systems were used.

The reported processing chain includes:
1. Transform PIV coordinates into the hub frame.
2. Locate vortex centres, while checking that vorticity extrema are not being mistaken for adjacent shear layers.
3. Align instantaneous vortex centres and conditionally average to reduce vortex-wandering blur.
4. Integrate velocity around circles of increasing radius to obtain circulation, Γ(r)=∮V·dl.
5. Compute swirl velocity Vθ(r)=Γ(r)/(2πr).
6. Define the reported core radius at the radius of maximum swirl velocity.

The paper reports, for one Minimum Noise trajectory, the following derived values:

| Position | Γc (m²/s) | Vc (m/s) | 100 rc/c | n |
|---:|---:|---:|---:|---:|
| 17 | 0.451 | 13.053 | 4.55 | 0.884 |
| 18 | 0.425 | 11.754 | 4.76 | 0.686 |
| 19 | 0.505 | 9.737 | 6.83 | 0.582 |
| 21 | 0.832 | 7.254 | 15.10 | 0.420 |

The authors report declining peak swirl velocity and increasing core radius with vortex age along this sampled trajectory. The parameter n is obtained by iterative least-squares fitting of a Vatistas profile; it is not a direct measurement. The paper also notes reduced common-window coverage and lower expected accuracy at later trajectory position 21.

## Scope and limitations
- The DLR download links were resolved, but the 9 MB PIV archive and 3.2 KB trim package were not downloaded in this run.
- No archive checksums, calibration files, acquisition parentage, raw field inventory, or full uncertainty/covariance budget were recovered.
- The tabulated quantities are derived from measured PIV fields; no independent reprocessing was performed.
- No numerical H(s)H comparison, physical prediction, CODATA comparison, or physical calculation was performed.
- An ordinary-fluid vortex core is a responsive-medium vorticity structure. It is not an H(s)H Kerr-associated matter worldtube. No equivalence or transfer of fluid-vortex equations is asserted.

## Next evidence gate
Retrieve and checksum both DLR packages; inventory the raw maps and metadata; recover rotor phase, plane locations, calibration and acquisition parentage; determine the uncertainty/covariance model; then independently reproduce vortex-centre, circulation and core-radius extraction. Keep fit parameters separate from measured inputs and reserve independent positions/configurations as holdouts.

**Status:** candidate selected for further source/data acquisition only. No theory status or paper gate is advanced.