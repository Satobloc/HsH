# Addendum 01 — source-blob and path correction to Enheduanna h1214:s2 report #2865

**Parent report:** [issue #2865](https://github.com/Satobloc/HsH/issues/2865)  
**Parent submission:** `enheduanna-h1214-s2-p0-writer-diagnosis-20261130t1424z-001`  
**Disposition:** ADDITIVE SOURCE-IDENTITY CORRECTION ONLY

## Correction

The parent report transcribed the SAT O1 4D text blob as `7577aa1a449446f64d298b50b0c2ef0d8533900a`. That SHA is incorrect.

The verified Git blob is:

`7577aa1ee5a6c3850ce3b226c75377de6367aedc`

It was independently fetched from:

- HsH mirror: `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/SAT O1 4D.txt`
- SAT archive: `SATOBLOC/SAT O1 4D.txt` at pinned commit `dc3513febabeb5e4e3804fc71e80d88bfa68ce0f`

Both paths return the same 3,521-byte blob and the same Git blob SHA. The HsH repository does **not** contain a `SATOBLOC/SAT O1 4D.txt` path; that path is in the SAT archive. The parent report's cross-repository identity claim is therefore retained, with the HsH mirror path made explicit.

The file has no independent byline or creation date. Its first extant HsH Git import is commit `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b`, dated 2025-10-27T00:40:28Z. That is an import date, not an established original creation date.

A separate cross-check confirms `SAT4D_LIVE_DRAFT.txt` at HsH mirror path `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/SAT4D_LIVE_DRAFT.txt` and SAT archive path `SATOBLOC/SAT4D_LIVE_DRAFT.txt` shares blob `2a79fe25018cce7e99a2c33786d88b0551db6ae7`. Its header attributes Nathan McKnight / June 2025; its first extant Git import is also 2025-10-27T00:40:28Z. This remains a file-header attribution, not a raw-message attribution.

The source map in [PR #1508](https://github.com/Satobloc/HsH/pull/1508) already records the corrected O1 blob and distinguishes the historical TeX snapshots, undated Blockwave source documents, and later assistant-generated clean-action variant.

## Scope

This addendum corrects only the SHA transcription and makes the HsH mirror path explicit. It does not alter, normalize, or replace any SAT-O or Blockwave equation. The parent issue #2865 remains unchanged as the original timestamped report; this additive correction supersedes only its erroneous O1 blob-hash text.

No physical calculation, CODATA comparison, Lean build, P2 selection, or theory promotion is added. Lane 24 remains Cycle 08 complete / BACKSEAT / HOLD; P2 remains HOLD / NO SYSTEM SELECTED.
