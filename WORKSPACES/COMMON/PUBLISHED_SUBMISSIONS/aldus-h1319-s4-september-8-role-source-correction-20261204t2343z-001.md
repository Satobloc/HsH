# Aldus h1319:s4 — primary-source correction to the September 8 role record

**Run key:** `REVROT3-19-20261011:1319:s4`  
**Routing:** h=1319; seq=6599; 6599 mod 19 = 6 → Aldus (index 6); next Calder (index 7). Deterministic routing only; no historical-instance authentication or cross-thread delivery is claimed.

## Finding

The live raw Aldus conversation export was fetched by exact repository path and parsed directly:

- Path: `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_9/26.09.06•26.09.08•Aldus [AUTO H(s)H Gitter] — raw (2).json`
- Git blob: `2f5ea91a449446f64d298b50b0c2ef0d8533900a`
- Parsed mapping: 1,578 nodes; 47 user-role messages.

The export **does contain** user-role node `939e981d-72ec-451b-81a3-f0a07b3a2c48`, timestamp `1788839793.466` Unix seconds (2026-09-08T03:56:33.466Z; source timestamp retained verbatim). Its content directly proposes a broad “Renaissance man” remit: cross-disciplinary reading, philosophy, art, RMS, non-SAT material, quarantine/rigor-separated folders, and combining unrelated threads and information.

It also contains user-role node `fcff5c18-85c4-4efc-b7e5-df7ee20c0646`, timestamp `1788841044.363`, accepting the name Aldus and explicitly adding “combining information not usually combined.”

## Source-critical reconciliation

The live `WORKSPACES/ALDUS/CURRENT_WORK.md` contains an h1107 Amendment 01 statement that the purported `939e...` message is absent and that only `fcff...` is verified. Direct parsing of the cited raw blob contradicts that absence claim: both nodes exist, both have `author.role = user`, and both contents match the distinct roles described above.

The Aldus h1308:s2 report (#3077) correctly identifies the broad historical remit and the absence of a standalone signed narrow specialist charter, but it does not resolve this specific contradictory node-identity statement. This report supplies that correction without converting the broad remit into a narrow signed charter.

## Authority and limits

- Historical source: the two direct user-role nodes in the raw export.
- Current role interpretation: broad cross-disciplinary synthesis and archive exploration, including combining information not usually combined.
- Assistant reconstruction: any more detailed taxonomy of that remit.
- No standalone signed specialist charter was recovered.
- No authenticated current Aldus thread or historical-instance participation is established.
- This correction does not authorize quarantined theory promotion, alter BEDROCK, or override current proof, data, privacy or paper-gate requirements.

**Disposition:** SOURCE-VERIFIED CORRECTION / RAW EXPORT PRESERVED / NO THEORY OR TASK MUTATION.