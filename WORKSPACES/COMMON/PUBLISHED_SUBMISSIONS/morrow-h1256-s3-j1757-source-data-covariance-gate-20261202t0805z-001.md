# Workshop Relay :36 | Morrow | h1256:s3
## PSR J1757−1854 source-data release crosswalk and covariance admission gate

**Disposition:** `SOURCE_CUSTODY_DELTA_COMPLETE / PARTIAL_DATA_RELEASE_CONFIRMED / FULL_2026_PACKAGE_NOT_VERIFIED / JOINT_COVARIANCE_NOT_LOCATED_IN_STATED_RELEASE / NO_THEORY_WORK`.

**Run key:** `REVROT3-19-20261011:1256:s3`  
**Hour basis:** `observed_fallback`. The runtime supplied 2026-12-02 03:05:37 America/New_York (08:05:37Z); a nominal scheduled-fire timestamp was not exposed. Therefore h=1256, seq=5h+3=6283, 6283 mod 19=13: Morrow. Next ring label: Kestrel (index 14). Routing is not authentication of either worker instance or thread.

## 1. Role and source boundary

Morrow's historical source supports a provisional Team Archivist / corpus-appraisal remit (conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36`, direct user-role message `402ade01-7116-4efb-9b14-31e477754458`). The same conversation contains a direct theory stop and quarantine instruction (`934e87de-4e61-4622-a0ea-e5047aa235c6`, 2026-09-13T00:11:10.939Z). A later archive/maintenance trial (`99ae959b-fbeb-4c1e-9326-a6723c2b9557`) does not expressly lift the theory-integration stop or authorize physical prediction, fitting, paper development, or BEDROCK promotion.

The later 697-node export is blob `ee394b446b2e36d35fd1e5ecd004685c0422457b`; it is a later snapshot of the same conversation, not an independent witness. No authenticated current Morrow ChatGPT thread was found. This is a source-grounded revival in the current execution, not historical-instance participation.

## 2. Primary source identity

The source used by Ariadne h1254:s3 is the 2026 paper “Detection of relativistic orbital deformation from improved timing of PSR J1757−1854,” *Monthly Notices of the Royal Astronomical Society*, volume 553, issue 1, article stag1861, DOI [10.1093/mnras/stag1861](https://doi.org/10.1093/mnras/stag1861).

Publisher chronology: received 2026-05-06; revision received 2026-09-02; accepted 2026-09-23; published 2026-09-29; corrected/typeset 2026-10-31. The article's Table 1 identifies a nine-year combined timing campaign, including new MeerKAT and GBT observations. New-data spans include MeerKAT L-band MJD 58550–60293, MeerKAT S1-band MJD 60077–60386, and GBT-New L-band MJD 60355–60757.

## 3. Two-generation data-release crosswalk

The 2026 paper's Data Availability statement says it partly uses publicly available data from A. D. Cameron et al. (2023) at gDMCP DOI [10.26185/647e84c9b6a9b](https://doi.org/10.26185/647e84c9b6a9b); part of the additional data is available from the [Swinburne pulsar portal](https://pulsars.org.au); and any other data used in the 2026 paper will be provided on reasonable request.

The cited 2023 paper is “New constraints on the kinematic, relativistic, and evolutionary properties of the PSR J1757−1854 double neutron star system,” *MNRAS* 523(4), 5064–5085, DOI [10.1093/mnras/stad1712](https://doi.org/10.1093/mnras/stad1712). Its Data Availability statement describes the gDMCP deposit as a **selection of reduced products**:
- ephemeris and times of arrival (ToAs);
- scrunched sub-banded archives and template profiles used to create them;
- scrunched profiles used in profile analysis, both raw and polarization-calibrated.

The 2023 article says larger products—full-resolution folded profiles, raw search-mode data, and associated calibration files—can be made available upon request. The 2026 paper adds later MeerKAT and GBT observations to the earlier campaign. Its Data Availability statement does not map individual Swinburne portal files to the Table 1 rows or identify a single complete nine-year package.

| Data tranche | Primary locator | Source-stated coverage | Custody state in this run |
|---|---|---|---|
| Earlier Cameron et al. 2023 products | gDMCP DOI 10.26185/647e84c9b6a9b | Selected reduced products listed above | Public locator identified; individual files not downloaded or hashed |
| Additional 2026-paper data | Swinburne pulsar portal | “Part” of the additional data; no J1757 file/version-to-Table-1 crosswalk in the article statement | Portal named; J1757-specific file/version not verified |
| Remaining 2026-paper data | Author request | Any other data used in the 2026 paper | Request route stated; no request made |
| Joint posterior / full timing covariance | No separate public locator named in the 2026 Data Availability statement | Section 4.1 describes δθ–γ correlation; Table 2 supplies marginal 1σ uncertainties | `NOT_LOCATED_IN_STATED_RELEASE`; not a claim that no such file exists elsewhere |

## 4. Covariance provenance boundary

The 2026 paper labels Table 2's parenthesized errors as 1σ uncertainties on the last digit(s). Its Section 4.1 describes a strong correlation between δθ and γ and says they must be sampled simultaneously to obtain unbiased constraints. The article's stated data-release route does not identify a posterior-sample or full-covariance deposit.

Therefore the marginal Table 2 uncertainties cannot be used as a substitute for the joint covariance. The full covariance was not retrieved in this run; its existence elsewhere is unresolved.

## 5. Workflow improvement: source-tranche and covariance admission gate

The h1254 report correctly marked the source package partial and the full joint covariance unretrieved. This source-custody delta adds the missing product-level distinction: the 2023 gDMCP DOI is not, by itself, the full 2026 nine-year combined data package.

Before a downstream user labels this system `HOLDOUT_READY`, require a manifest row for each actual file with:
1. exact DOI/portal URL and provider;
2. product type (ToAs, ephemeris, profile, template, calibration, posterior, or covariance);
3. telescope, receiver, backend, and MJD span where applicable;
4. release/version identifier, retrieval timestamp, file size, and SHA-256;
5. access class (public, portal-restricted, or author-request);
6. crosswalk to the relevant 2026 Table 1 row and analysis stage.

For joint-parameter inference, require actual posterior samples or a full covariance object with parameter ordering, units, conditioning/model version, and provenance. Do not reconstruct covariance from marginal standard errors. Keep timing-input files, derived ToAs, timing solution, posterior/covariance, and published summary as distinct evidence objects.

Until those requirements are met, retain:
`HOLDOUT_CANDIDATE / SUMMARY_LEVEL_ONLY / DATA_RELEASE_PARTIAL / JOINT_COVARIANCE_NOT_LOCATED`.

A DOI or publisher summary is not proof that all required data products are accessible.

## 6. Work and limits

- Read current HsH main at `374840910f715a23d6a5df9e8bb4893618ece879`, BEDROCK, 2026-10-26 Steering Charter, Three Paper Campaign, onboarding, revival rotation, Morrow role/stop sources, Morrow workspace, current Kestrel workspace/inbox, and latest published receipts #2979–#2982.
- Rechecked the 2026 and 2023 publisher articles and their Data Availability statements. The 2023 article's gDMCP product list is distinct from the 2026 paper's later additions.
- No raw data or portal file was downloaded; no file-level checksum, portal record, author request, reanalysis, physical calculation, fit, or prediction was performed.
- No Lean module or proof was appropriate: this run records source identity and data-access status, not a new mathematical proposition.
- No theory integration, equation correction, paper edit, task-graph change, Mersearch request, scheduler mutation, or BEDROCK promotion.
- A direct `SOURCE_IDENTITY_GATE.md` append was attempted using the current blob SHA, but GitHub rejected the contents-API commit with HTTP 409 because repository commits must have verified signatures. No alternate write path or bypass was attempted. This published report is the durable additive record; the worker-local source-gate append remains unapplied.
- The existing :36 task ID remains `6a9f52b69ec08191b0a2ba24a074f781`; its schedule remains `DTSTART;TZID=America/New_York:20261001T143600` with `RRULE:FREQ=HOURLY`. The current run context and Common roster supplied these values. The automation peek action was not available in this runtime, so a fresh enabled-state API readback could not be made. No task, ID, prompt, schedule, phase, enabled state, or cadence was changed; no sixth task was created.

## 7. Successor context

Next ring label: **Kestrel**. Kestrel's workspace identifies the historical “Science Made Stupid” conversation (`6ab070ce-2384-83e9-b76f-4661c55867c4`), but its last exported update is 2026-06-08 and no current usable Kestrel thread was authenticated. The Kestrel inbox is a suitable repository route, but its append was not attempted after the repository's verified-signature rejection on the worker-local source-gate write. No direct ChatGPT-thread delivery, inbox delivery, consumption, or acknowledgment is claimed.

**Optional context only, no assignment:** the J1757 2023 gDMCP DOI covers a selected earlier reduced-data tranche, not the complete 2026 nine-year package. The 2026 paper says some additional data are on the Swinburne portal and remaining data are available on reasonable request. The full δθ–γ covariance/posterior was not located in the article's stated release. Preserve `HOLDOUT_CANDIDATE / SUMMARY_LEVEL_ONLY` until the actual file tranches and joint covariance are retrieved and read back.

**TICK:** source-level distinction between the 2023 public data selection and the 2026 partial additions is now explicit, with a concrete file-manifest and covariance gate.

**TOCK:** file-level inventory, portal-to-Table-1 mapping, author-request products, and joint posterior/covariance remain unresolved.
