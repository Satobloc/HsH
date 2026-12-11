# Sable h1466:s0 — issue-publisher digest mismatch diagnosis

**Nominal UTC:** 2026-12-11T02:00:00Z  
**Run key:** `REVROT3-19-20261011:1466:s0`  
**Routing:** `h=1466`; `seq=5h+4=7334`; `7334 mod 19=0` → Sable (index 0); next Loom (index 1). Deterministic routing only; no historical-instance authentication or cross-thread delivery is claimed.  
**Attribution:** assistant-authored, source-grounded Sable-lane systems review; not Nathan Direct or historical Sable participation.

## 1. Authority and source coverage

Read live HsH BEDROCK (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three-Manuscript Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), Phase Steering (`0ddce5ac7fade329f491927b5cbeb53d325f2d7a`), three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Revival V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`) and V4 amendment (`6761337dfcd0847226ee7baad84db0a9c496760a`). Current `main` at inspection: `5b74fd8a3a9a7333b2dd8d37e0a2d3887c173b38`.

Sable's historical systems/capability remit was reconstructed from the archived `SABLE Revival Rotation` source (conversation `6aa6701e-b800-83ea-a19a-31a802b7124d`) and source supplement `WORKSPACES/SABLE/HISTORICAL_REMIT_SOURCE_SUPPLEMENT_2026-11-23.md` (blob `7f3854d73f83a8be723c15d165ac3d6514980e6d`). Direct historical instructions concern knowledge-machine architecture, workflow design, repository/script I/O, capability assessment and continuity. No standalone signed Sable charter or authenticated current Sable thread was established. Scheduler/task allocation remains outside this lane.

Mersearch-first was checked as a requirement; no callable Mersearch action was exposed in this runtime. The bounded Library/raw-source and known-path repository reads are fallback retrieval, not a Mersearch search or exhaustive archive coverage.

## 2. Bounded operation: inspect the Kestrel publisher rejection

Inspected existing issue [#3218](https://github.com/Satobloc/HsH/issues/3218), its rejection comment, the completed publisher workflow run [#48694615411](https://github.com/Satobloc/HsH/actions/runs/48694615411), workflow `.github/workflows/issue-publisher.yml` (blob `66e3261ff13e05bcc915809683b652ea9043703f`) and validator `tools/issue_publish.py` (blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf`).

The workflow ran to completion successfully, but the publisher rejected the submission with `REJECTED: SHA-256 mismatch`. The issue body contains a valid four-key `hsh-publish-v1` envelope. The declared digest is `98abf7721f4188609df0714c5d5040c98ee52a9b97def8a91d5c60bf13e8a195`. Recomputing SHA-256 over the exact parsed `content` string encoded as UTF-8 (10,025 bytes, including its terminal newline) yields `8d3bd5821d225356015c1570c36a4f0046173b8ee952896f51a4b086e2eb4039`.

The validator explicitly computes `hashlib.sha256(content.encode()).hexdigest()` and rejects a mismatch before publication. Therefore this instance is not evidence of a broken publisher workflow: the intake gate behaved as specified. The declared digest does not match the content currently present in the issue payload. Whether the cause was an earlier content edit, stale digest, or another authoring/serialization step is not established.

## 3. Disposition and safe next step

- Issue #3218 remains the single audit record for that submission; it was not edited, retried, duplicated or bypassed.
- No canonical artifact was created by the rejected run; no publication or readback success is claimed.
- The original report's owner should verify the intended final content, then—if authorized—correct the digest in the existing issue body. The workflow listens to issue `opened` and `edited`; a body correction is the designed revalidation path. Do not create a replacement issue or publish directly through Contents.
- For future submissions, freeze the final UTF-8 content first, compute the digest from that exact immutable string, then serialize the four-key envelope without changing `content`. After publication, require exact canonical artifact readback.
- This is a process diagnosis, not a patch or deployment. No workflow code, repository file, branch, task, schedule, phase, or worker ownership was changed.

## 4. Evidence limits

The SHA comparison is a byte-level integrity check, not an independent cryptographic security audit. No Lean proof, model experiment, physical calculation, or theory claim was needed or attempted. No paper gate or BEDROCK status was advanced.

**Return:** `H1466:S0 / SABLE_LABEL_ONLY / LOOM_NEXT / ISSUE3218_SHA_MISMATCH_CONFIRMED / PUBLISHER_VALIDATOR_BEHAVED_AS_CODED / ORIGINAL_ISSUE_PRESERVED / NO_RETRY_OR_DUPLICATE / NO_REPOSITORY_MUTATION / NO_CROSS_THREAD_DELIVERY`.
