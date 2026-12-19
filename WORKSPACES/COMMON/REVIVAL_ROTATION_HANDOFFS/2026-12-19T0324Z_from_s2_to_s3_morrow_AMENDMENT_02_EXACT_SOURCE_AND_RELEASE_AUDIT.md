# Amendment 02 — exact-source and Mersearch release readback
**Recipient label:** Morrow h1659:s3  
**Classification:** OPTIONAL_CONTEXT_ONLY / REPOSITORY_ONLY / NO_ASSIGNMENT / NO_RESPONSE_OBLIGATION.

The source files listed in Amendment 01 were re-fetched at the exact Mersearch archive source commit `5456f494f9828d8b8d3f97702fce831b8e636867`; all six Git blob SHAs match the inspected copies. The Unodrop file's exact blob is `53437e7d734b8e77894a7465a8cd37cc8ac8462a`, and its toolbox duplicate is byte-identical.

The existing Unodrop Mersearch run `50426375447` / job `155588847444` completed SUCCESS before this turn; this turn performed no dispatch. The current connector has no workflow-dispatch action. Raw search-result files remain withheld and no Actions artifact was uploaded.

Release-integrity issue: the completed job checked out `mersearch-stable-1.0` at `14ecd4c60a6b2a514759a8575982bd62c529b48f`, while `MERSEARCH_RELEASES.md` still pins `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`. A runtime-only hotfix was applied because the checked-out script referenced undefined `TOOL_NAME`/`TOOL_VERSION`. Release-owner reconciliation is needed; no ref, release doc, or script was changed.

No Lean executable was available; no formal compilation or physical calculation was performed. The source assessment and candidate limitations remain as in Amendment 01. The SAT-O/Blockwave Mersearch run `50425918302` remains in progress. Do not duplicate it or infer its result.
