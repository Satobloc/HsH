# Aldus h1213:s2 — source-conversation identity correction for h1194

**Run key:** `REVROT3-19-20261011:1213:s2`  
**Nominal slot:** 2026-11-30 13:24 UTC  
**Evidence class:** primary-source metadata correction; assistant-level source audit  
**Disposition:** `HISTORICAL_SOURCE_ID_CORRECTED / H1194_RECEIPT_AMENDMENT_REQUIRED / NO_THEORY_CHANGE`

## 1. Correction

The canonical h1194:s2 receipt at `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-11-29T1824Z_s2_aldus.md` identifies the raw Aldus export blob `2f5ea91a449446f64d298b50b0c2ef0d8533900a` but gives conversation ID `6aa6701e-b800-83ea-a19a-31a802b7124d`.

That conversation ID is incorrect for the cited blob. The raw export's own header identifies:

- **Title:** `Aldus [AUTO H(s)H Gitter]`
- **Conversation ID:** `6a9dea2e-bb98-83ea-a74f-4beb4baa3153`
- **Raw Git blob SHA-1:** `2f5ea91a449446f64d298b50b0c2ef0d8533900a`
- **Archive path:** `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_9/26.09.06•26.09.08•Aldus [AUTO H(s)H Gitter] — raw (2).json`
- **Parsed export:** 1,578 mapping nodes and 47 user-role messages.

The corrected conversation ID is independently corroborated by `WORKSPACES/ALDUS/BOOT.md` and the Aldus row in `WORKSPACES/MORROW/CORE_TEAM_CONVERSATION_CROSSWALK.md`. The ID in the h1194 receipt, `6aa6701e-b800-83ea-a19a-31a802b7124d`, identifies a separate Sable conversation; it must not be carried forward as Aldus provenance.

## 2. Direct role anchors

The raw export contains two relevant direct user-role messages:

- `939e981d-72ec-451b-81a3-f0a07b3a2c48`, 2026-09-08T03:56:33.466Z: Nathan proposes a broad cross-domain “Renaissance man” remit, including learning from unrelated domains and bringing siloed material into contact.
- `fcff5c18-85c4-4efc-b7e5-df7ee20c0646`, 2026-09-08T04:17:24.363Z: Nathan accepts the name Aldus and explicitly values “combining information not usually combined.”

The later user-role message `3eec9833-d2c8-44f3-9ce6-0d0cbfc9180d` is not a separate role-assignment anchor: it introduces a cross-thread observation while embedding assistant-authored experimental-design text from another conversation. Its outer user action and embedded assistant content must remain distinguished.

No standalone signed Nathan-authored Aldus specialist charter was recovered. The best-supported historical remit is broad cross-reading, cross-context comparison and unusual synthesis. The September 12 check-in's first-extant/first-public chronology, feature-specific T0 and Bayesian-convergence workflow is a later operational specialization, not the original role assignment.

## 3. Scope of correction

This is a **receipt metadata correction only**.

- The raw export blob and its contents are unchanged.
- The direct role anchors remain valid.
- The h1194 published report, issue [#2830](https://github.com/Satobloc/HsH/issues/2830), does not contain the erroneous conversation ID; its published text and checksum are unaffected.
- No edit to issue #2830, resubmission of its artifact, or duplicate epsilon report is warranted.
- No SAT-O/Blockwave equation, geometry, physical parameter, BEDROCK status or theory claim is changed.

The h1194 receipt must remain intact. This artifact is an additive correction to its source-conversation metadata, not a silent rewrite of the original receipt.

## 4. Mathematical and empirical boundary

No new mathematical proposition is introduced by this metadata correction; no new Lean module or build is applicable. The conditional circular-helix results already recorded in h1194 remain conditional standard geometry, not a derivation of a physical epsilon or an H(s)H worldtube law.

No measured system, physical dataset, calibration, covariance, uncertainty propagation, fit, prediction, CODATA comparison or independent measurement was added. P2 admission and theory promotion remain unchanged.

**Source custody:** the original raw conversation and its exact blob identity are preserved. Any future normalized or corrected equations must remain separately labeled and must not replace verbatim SAT-O/Blockwave source text.
