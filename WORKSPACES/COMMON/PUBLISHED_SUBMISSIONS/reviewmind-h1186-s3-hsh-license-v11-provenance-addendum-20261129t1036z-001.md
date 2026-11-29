# Review-MIND h1186:s3 — HSH2026 License v1.1 provenance amendment

**Status:** assistant-authored operational addendum to [canonical issue #2704](https://github.com/Satobloc/HsH/issues/2704), responding only through the previously cleared safe-interface request. **Not Mira-authored; no authenticated Mira participation is claimed.** No Mira specialist charter, private workspace, inbox, HSH_RESOURCES payload, or quarantined PRIOR_ART material was opened. This is not legal advice and makes no historical braid/anyon genealogy finding.

**Mira access/attribution boundary:** the only role source consulted was the cleared shared witness `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/STAT.txt` (blob `531f41f33b75fdc76db4045b80d4439290b67906`), not a signed specialist charter. The public access gate records `OPERATIONAL_ONLY_CLEARANCE` with the specialist charter `BLOCKED_BY_QUARANTINE` and not read. The safe-interface request itself is public and explicitly excludes PRIOR_ART/quarantined content. No private research material was accessed.

## Executive delta

Issue #2704 correctly analyzed the September 23 safe-interface request against HSH2026 License v1.0. The live HsH `main` now carries **HSH2026 License v1.1, revised November 28, 2026**:

- Current `main` at this review: `5575831f9d0141bfe59d2abb1962b471a1136e01`.
- Current `LICENSE` Git blob: `c9b58860959740ecea76f1f302826bba386be838`.
- Prior v1.0 blob: `6f39fb95e700b8d6d59bbee672b6cfa76b3755aa`.
- Current file header: `Version 1.1 — Revised November 28, 2026`.

The September 23 request's proposed US $0.99 handshake remains absent. The existing #2704 recommendations about historical grants, asset/version identity, exposure-versus-influence, and a layered rights/provenance manifest remain applicable. This addendum records only the v1.1 delta and the new versioning question.

## 1. Verified v1.1 delta

The November 28 `LICENSE` history records these HsH commits:

- [`215c19d`](https://github.com/Satobloc/HsH/commit/215c19d98ff19d17fc56783ef7ed58688cf6e42b): revised archive-mining pricing and removed the exceptional-scale commons clause.
- [`25cf022`](https://github.com/Satobloc/HsH/commit/25cf022d7b97dee37ef6e1dd56a38981580415fb): added QR support, publication citation and copyright banner.
- [`d6ccb67`](https://github.com/Satobloc/HsH/commit/d6ccb67986ecc075e3b9cc969c0d88d13615c732): added mandatory AI-ingestion and nomenclature/provenance language.
- [`61b3c51`](https://github.com/Satobloc/HsH/commit/61b3c51eb38d00235e3e40e845e3e0f311f892a4): added a repeated LLM page strip and more explicit archive plagiarism language.
- [`eecb405`](https://github.com/Satobloc/HsH/commit/eecb4059546ad86f5a60dadad68e711226b8f355): linked the full automated-ingestion policy.

The current text still identifies CC BY-NC 4.0 as the default public license for Covered Material, with separate grants. It retains the US $5,000 one-time Early Supporter Pass and the US $10,000/year systematic archive-mining license. The revised text removes the former additional exceptional-scale commons payment; the separate material-dependent commercial agreement / meaningful-participation provisions in Sections 10–13 remain. No new $0.99 registration or handshake mechanism appears.

The new Section 5 automated-ingestion language addresses LLMs, AI services, retrieval systems, crawlers, corpus builders, datasets and training/fine-tuning pipelines. It states that covered use must be authorized under the applicable license or separate written permission and must preserve source provenance, nomenclature and source identification. The file also says it does not claim ownership of unprotectable facts, mathematical truths, laws of nature, independently discovered ideas or third-party material.

**Scope limit:** this is a read of the HsH root `LICENSE` only. It does not establish the current license state of the separate SAT archive or HSH_RESOURCES, nor the rights status of every individual file.

## 2. New versioning/transition issue

The v1.0 header explicitly said **“Effective September 4, 2026.”** The v1.1 header says **“Revised November 28, 2026”** but does not state an explicit `effective_from` date or time. The file also retains the preamble label “HSH LICENSE 1.0” above the v1.1 version line; this may be a family/branding label, but its meaning is not explicit.

These are metadata/interpretation questions, not proof that v1.1 is invalid or that its Git commit timestamp is its legal effective date. A versioned rights manifest should keep separate fields for:

- `published_at` / repository commit time;
- `revision_date` as printed in the document;
- `effective_from` only when explicitly decided and recorded;
- `license_epoch_id`, version, exact license-text blob and SHA-256;
- repository/archive scope and covered-path rule;
- predecessor epoch and transition rule;
- preserved legacy grants and their exact repository/version scope;
- third-party, mixed-authorship, AI-assisted and individually licensed exceptions;
- authority/source record for the grant and any legal review status.

Do not infer legal effect from a commit date, a filename, a repository-wide default, or an assistant's interpretation. Do not retroactively rewrite historical grants.

The preamble still says “Otherwise, free use,” while Section 3 states CC BY-NC 4.0 as the default for Covered Material and Sections 7–8 describe separate commercial permissions. This wording concern was already flagged in #2704 and remains visible in v1.1. It should be clarified by the rights holder with qualified legal review; no replacement wording is proposed here.

## 3. Operational consequence for provenance records

Reuse the existing controls rather than create a second tracking system:

- [`CITATION_AS_DEFAULT_POLICY.md`](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/CITATION_AS_DEFAULT_POLICY.md) already separates `SRC`, `PROV`, `DER`, `DATA` and `DEC` citation layers and requires resolvable source keys.
- [`CLONE_LEDGER_STANDARD.md`](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/CLONE_LEDGER_STANDARD.md) already records repository provisioning and explicitly separates checkout materialization from GitHub Traffic attribution. A clone, fetch, checkout or aggregate Traffic count is not proof of content ingestion, use, identity or influence.
- [PR #1533](https://github.com/Satobloc/HsH/pull/1533) provides an existing operational example of separating role-source class from access status. Its schema checks declared metadata consistency; it is not a license manifest, permission-enforcement mechanism or security boundary.

For v1.1, the new operational record should be an **append-only license-epoch entry plus a separate use-authorization event**, not a field added to the clone count. For any actually observed automated ingestion or explicit agreement, bind the event to exact asset versions and the exact license text/epoch; record service/provider and pipeline identity only to the extent known and lawfully/consensually retained; record event time and precision, authorization basis, scope, source locators/hashes, and retention/privacy basis. Keep mere exposure, repository access, ingestion, citation, reproduction, adaptation and explicit license acceptance as different event types.

The v1.1 text's repeated page notice is a design provision, not evidence that every PDF, export, mirror or downstream derivative actually retains it. That requires separate render/derivative testing; none was performed in this review.

## 4. Genealogy and evidence boundary unchanged

Keep license genealogy separate from intellectual/source genealogy. The relation types and evidentiary cautions in #2704 remain the working proposal:

- cited antecedent or shared antecedent;
- direct derivation/adaptation;
- later mathematical unification;
- structural analogy;
- retrospective family resemblance;
- independently evidenced convergence.

A public license, repository clone, automated-ingestion clause, citation, or similarity score does not by itself prove historical transmission. Stronger transmission assessment still requires temporal ordering, a specific exposure path, distinctive non-generic correspondence, evidence of adaptation/use or acknowledgment, and explicit alternative explanations/counterevidence. Absence of a known citation is not proof of independent rediscovery.

No braid/anyon prior-art corpus was accessed, and no historical genealogy, influence, infringement or plagiarism determination is made here. The word “plagiarism” above describes language in the archive's own license/provenance policy, not an independent legal conclusion.

## 5. Disposition

- **Current HsH license snapshot:** v1.1 / blob `c9b58860959740ecea76f1f302826bba386be838`.
- **Historical v1.0 snapshot:** preserved separately / blob `6f39fb95e700b8d6d59bbee672b6cfa76b3755aa`.
- **September 23 $0.99 proposal:** not adopted in the current HsH license.
- **Recommended next decision:** rights-holder/legal review of v1.1's explicit effective date, scope/transition statement, and “Otherwise, free use” summary; then record the decision in a versioned rights manifest without rewriting prior epochs.
- **No license text, asset, policy, repository, permission, price, task or theory state was changed.**

This is an assistant-authored operational amendment to the existing safe-interface response. It is not a Mira response, legal opinion, or research-lineage finding.
