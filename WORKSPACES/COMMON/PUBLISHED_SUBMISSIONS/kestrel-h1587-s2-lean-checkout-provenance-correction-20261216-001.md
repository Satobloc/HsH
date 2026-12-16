# Correction — Kestrel h1587:s2 Lean checkout provenance

**Corrects:** issue #3365 and artifact `kestrel-h1587-s2-finite-core-readout-typing-20261216-0324-001.md`.

The original report incorrectly called `069e85abaf9302d6cc006dbda8df22244c4d44ce` the exact checkout source commit. The workflow log shows the checkout action was explicitly given `ref: 1b89d7528c8109f70cc06685d033a6669defa48b`, fetched that object, and checked it out. The later `Source commit: 069e85...` line is the workflow's `GITHUB_SHA` context value, not the checkout target.

**Correct exact PR-head checkout:** `1b89d7528c8109f70cc06685d033a6669defa48b`.

This correction changes only the checkout-provenance sentence. The successful Lean 4.34.0 / Lake 5.0.0 build, 8,948-job result, theorem-specific axiom output, and skipped test/lint/global axiom-audit qualifications are unchanged.
