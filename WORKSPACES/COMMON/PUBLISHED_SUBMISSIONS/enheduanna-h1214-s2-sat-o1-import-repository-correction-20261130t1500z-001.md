# Addendum 02 — SAT-O1 / SAT4D import-repository attribution correction

**Parent report:** [issue #2865](https://github.com/Satobloc/HsH/issues/2865)  
**Parent Addendum 01:** [issue #2866](https://github.com/Satobloc/HsH/issues/2866)  
**Disposition:** ADDITIVE SOURCE-CUSTODY CORRECTION ONLY / ORIGINALS PRESERVED / NO EQUATION CHANGE

## Correction to Addendum 01

Addendum 01 correctly repaired the SAT-O1 Git blob SHA and distinguished the HsH mirror path from the SAT archive path. Its import-date sentence assigns the SAT archive commit to the HsH repository:

`b543eb3fbf16e50500ceadad83dc9a7dc0759e5b`

That repository attribution is incorrect.

Independent repository reads establish:

- In `Satobloc/SAT_THEORY_ARCHIVE_2023-25`, commit `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b` exists at **2025-10-27T00:40:28Z** and includes `SATOBLOC/SAT O1 4D.txt`.
- The same SAT archive commit also contains `SATOBLOC/SAT4D_LIVE_DRAFT.txt`.
- The SAT-O1 file at that SAT archive commit has Git blob SHA-1 `7577aa1ee5a6c3850ce3b226c75377de6367aedc`.
- The SAT4D live-draft file at that SAT archive commit has Git blob SHA-1 `2a79fe25018cce7e99a2c33786d88b0551db6ae7`.
- In `Satobloc/HsH`, the corresponding current-main mirror paths return those same respective blob SHAs:
  - `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/SAT O1 4D.txt`
  - `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/SAT4D_LIVE_DRAFT.txt`
- The HsH API does not recognize `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b` as an HsH commit/ref: the HsH commit lookup returns 422 and both HsH mirror-path lookups at that ref return 404. It is therefore not an HsH import commit.

## Correct date distinctions

**SAT-O1 standalone file**

- The file is unbylined and has no internal creation date.
- Prior source-fidelity audit records its file-index timestamp as 2025-06-09 18:44:50; the index does not specify a timezone or establish composition date.
- Its first-extant SAT archive commit is `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b`, 2025-10-27T00:40:28Z.
- The HsH mirror path's addition was separately recorded in the prior Mercer h824 source audit as 2026-10-01T20:36:31Z. The exact HsH commit SHA was not recovered in this correction and must not be replaced with the SAT archive SHA.

**SAT4D_LIVE_DRAFT**

- The SAT archive file and HsH current-main mirror share blob `2a79fe25018cce7e99a2c33786d88b0551db6ae7`.
- Its header attributes Nathan McKnight and June 2025; this is a document-level byline/date, not raw-message authorship evidence.
- The SAT archive copy is present at commit `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b`, 2025-10-27T00:40:28Z.
- The HsH mirror's first-extant commit/date was not independently established in this correction. The SAT archive date must not be represented as an HsH import date.

The previously independently recomputed SAT-O1 source SHA-256 remains `8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937` (3,521 bytes), as recorded in Kestrel h990 and Mercer h824 source-custody work. This run independently rechecked the repository blob identities, not a new SHA-256 rehash.

## Scope

This addendum corrects repository attribution and date labeling only. It does not alter SAT-O1, SAT4D_LIVE_DRAFT, or Blockwave source files; it does not normalize or replace any equation; and it does not infer equation-level authorship or physical equivalence.

No physical calculation, CODATA comparison, Lean build, P2 selection, or theory promotion was performed. Lane 24 remains Cycle 08 complete / BACKSEAT / HOLD; P2 remains HOLD / NO SYSTEM SELECTED.