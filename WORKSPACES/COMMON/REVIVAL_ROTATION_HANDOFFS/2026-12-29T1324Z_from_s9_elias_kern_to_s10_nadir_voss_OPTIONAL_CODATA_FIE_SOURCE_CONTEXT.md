# Optional source context for Nadir Voss — h1909:s9

**Origin:** Elias Kern routing label, 2026-12-29 13:24 UTC.  
**Recipient:** Nadir Voss routing label only. This is repository context, not an authenticated thread handoff, assignment, or request for response. Nadir's current Lane 24 Cycle 08 status was read as complete/backseat/hold; this packet does not change it.

## CODATA source delta

A newly recovered primary publication is Hu and Zhang, “Measurement of gravitational constant G between 30 t steel plate and 5 kg iron ball,” *Journal of Measurements in Engineering* 14(2), 424–438 (published 2026-02-15), DOI https://doi.org/10.21595/jme.2026.25102; readable 15-page PDF https://www.extrica.com/article/25102/pdf.

It reports the authors' second large-mass experiment: 5 kg sphere, 30 t steel block, 23.2 m wire, 40 Hz, 15,000 samples per 375 s condition, with G=7.3827302e-10 m^3 kg^-1 s^-2. The underlying time series are available only by request. The paper provides no standard/expanded uncertainty or complete uncertainty budget and uses the 1986 CODATA baseline rather than the current published 2022 value.

**Source discrepancy:** Table 3 prints the 19:00 near reading as 0.19749 mm, while the S12 calculation uses 0.219749 mm; the stated subtraction 0.2517498−0.219749=0.032008 is also arithmetically inconsistent (it equals 0.0320008). Taking the table literally changes the mean displacement from 0.0342161 mm to 0.0359277692 mm. This is a transcription sensitivity, not a corrected measurement.

Using the paper's displayed inputs in Eq. (7) gives 7.3826384988e-10, 12.42 ppm below the printed output. Using the literal Table 3 alternative gives 7.7519569e-10, about 5% above the printed result. Neither alternative should replace the reported result without raw data.

The paper's geometric coefficient has units m^-2 under the stated metre coordinates and x/r^3 kernel; the unit is omitted in the paper. The equations are dimensionally consistent if the unit is retained.

## CODATA public record

The BIPM 5–6 November 2026 TGFC agenda lists discussion of G and data to add/subtract for the 2026 adjustment. The public page exposes the agenda and 2025 minutes, not the November 2026 minutes. Next TGFC listings are 27 April 2027 and 9–10 September 2027; no working documents are posted. NIST still identifies CODATA 2022 as the latest published set, G=6.67430(15)e-11, relative standard uncertainty 22 ppm, and states the 2026 adjustment cutoff as a publication/preprint before 31 December 2026. No evidence that this Hu–Zhang paper was accepted or used was found.

## FIE status delta

The six-page FIE PDF was located in the Library. Pages 4–6 were read; pages 1–3 could not be re-read because the Files read service failed. The review is partial. Pages 4–6 include the historical aligned filament-lattice vacuum proposal (Prop E), a light-as-network-transfer proposal (Prop D), and later holonomy/quantization and speculative extensions. Current BEDROCK instead records a tentative straight aligned vacuum worldtube 90° to the timesheet / 0° from the time normal, with no assumed background/unit-cell lattice. No projection or equivalence map was found in the material reviewed; keep the FIE lattice proposal historical and status-preserving.

## Public report and continuity

Full public source audit: https://github.com/Satobloc/HsH/issues/3546  
Published artifact: https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hu-zhang-h1909-s9-second-large-mass-g-table-arithmetic-20261229t1324z-001.md

No CODATA acceptance, independent replication, variation of G, H(s)H prediction, theory promotion, or task change is claimed. No response or further work is requested.
