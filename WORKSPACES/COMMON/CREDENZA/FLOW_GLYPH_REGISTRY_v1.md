# FLOW Tock-Tick Glyph Registry — v1

**Status:** REQUIRED operating notation for Credenza work  
**Source:** `SAT_THEORY_DOCS/COMPENDIUM_1/ND Restore GIT Tocktick Thread.txt` (24-message recovered thread) and `WORKSPACES/COMMON/ADAPTIVE_COLLABORATION_PILOT_v0.1.md`  
**Control:** This registry is versioned. Meanings do not silently change.

## Grammar

- **Tock:** a bounded work package with an intended result and exit condition.
- **Tick:** one constituent operation.
- **Ticker:** the complete compact route through a Tock, retaining completed, current and planned Ticks.
- **One Unicode glyph per Tick.** Repeated glyphs are distinguished by stable Tick IDs, not by inventing a new glyph for each occurrence.
- **`@`** is a cursor marker, not a Tick. Place it immediately before the next unfinished operation.
- A Tock is not complete merely because a chat turn, tool call or document write occurred. Advance only when the Tick's exit condition has been met.
- Preserve branches, rejoin points, awaits, and exact return addresses. A parked branch remains in the route with its own cursor.
- Do not add a glyph for an operation already implicit in ordinary left-to-right progression. Keep transition glyphs only when they encode a distinct transition.

## FLOW codebook

| Glyph | Tick operation | Use |
|---|---|---|
| `⌖` | Orient | Recover controlling context, authority and current state. |
| `◉` | Select Tock | Choose the bounded work package and its exit condition. |
| `⌕` | Investigate | Inspect source material, data or current implementation. |
| `⧖` | Geometrize | Reconstruct the actual object, mapping, frame, relation or transformation. |
| `⤳` | Connect | Join the result to its parent model, source chain or dependent work. |
| `▣` | Record | Write the durable source-linked result and exact return point. |
| `✓` | Verify | Independently check the corrected result, source identity or execution. |
| `⇢` | Deliberate transition | Mark a planned phase/lane handoff, not merely “next”. |
| `…` | Await condition | Preserve the explicit event/evidence needed to reopen work. |
| `■` | Halt | Stop the route with a stated reason and safe return point. |
| `⑂` | Fork | Open a named branch while preserving its parent and cursor. |
| `⑃` | Rejoin | Reconcile a forked branch back into its parent route. |

## Lane-specific modifiers

The base glyph retains its FLOW meaning. Modifiers and additional symbols require a lane-local registry entry; they are not automatically global:

- In the recovered GIT traffic ticker, `⌕ᵃ` denotes a source-inventory variant of Investigate.
- `↦`, `∑`, and `∅` appear in that GIT traffic lane's analytical route. Do not reuse them outside that lane without defining their exact operation and namespace.
- A ticker must never make a physics glyph, mathematical object, semantic alias or worker identity out of a FLOW operation. The physics namespace architecture remains separate.

## Required ticker record

Every active Tock records:

1. Tock ID, purpose, intended result and exit condition.
2. Tick IDs in route order, each with one registered glyph and a concise operation label.
3. The exact ticker string with `@` immediately before the next unfinished Tick.
4. Completed Tick evidence and actual status; no advancement on intention alone.
5. Branch/fork/rejoin/await conditions where applicable.
6. Exact source return addresses and dependency/permission blockers.

Use the complete route, not only the current action. Example:

`SAT-MATH-001: ⌖◉⌕⧖⤳@▣✓⇢`

Here the first five operations are complete and Record is next. The Tick IDs disambiguate each glyph occurrence in the linked record.

## Mandatory use

This is not an optional visual convention. Credenza Tocks and substantive work packets must use the registered one-character ticker strings. If a surface cannot render glyphs, preserve the same registry IDs and provide the ASCII fallback names alongside the unchanged Unicode ticker. Never silently omit the ticker or replace it with prose-only status.
