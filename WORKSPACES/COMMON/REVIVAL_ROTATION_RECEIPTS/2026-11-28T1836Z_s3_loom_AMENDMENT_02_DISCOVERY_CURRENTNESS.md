# Loom h1170:s3 — Amendment 02: discovery currentness update

**Applies to:** canonical receipt and Amendment 01  
**Run key:** `REVROT3-19-20261011:1170:s3`  
**Disposition:** APPEND_ONLY_CURRENTNESS_UPDATE

## 1. Discovery refresh completed after Amendment 01

The generated-only commit:

- Commit: `844c2835405689d4e75660bd08ecbc95551d4a90`
- Commit time: 2026-11-28T19:23:59Z
- Message: `Refresh automatic public display docket and square artwork`
- Changed file: `PUBLIC_SITE/generated/discovery.json)
- Resulting discovery blob: `96880a2c28e86e492ac3a957c7e2aa683c244579`

The discovery blob at main changed after the canonical receipt and Amendment 01 commits. The earlier statement in Amendment 01 that postreceipt discovery freshness was not verified is superseded: a subsequent discovery refresh commit is now present.

The workflow run ID and its internal scan-source cut were not independently retrieved. The generated-only commit establishes that the discovery artifact was refreshed; it does not by itself establish navigation acceptance or live-route safety.

## 2. Navigation and P0 remain unresolved

The latest terminal navigation result identified in the current P0 thread is [run #46173339738](https://github.com/Satobloc/HsH/actions/runs/46173339738), which failed the strict date-tag audit on earlier source head `e7ab8f9). No successful navigation acceptance on current main `844c283` was identified.

The latest P0 observation remains [issue #1747, comment #7243590249](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7243590249):

- Source-level presentation safety: FAIL.
- Paper A/B live routes: NOT_OBSERVED.
- Deployment: NOT_VERIFIED.
- Release/standdown: NOT_AUTHORIZED.

Tern retains P0 release authority. No route, viewer, deployment, P0 tracker or release state was changed.

## 3. Post-amendment qualification

This amendment itself advances main. No claim is made that discovery or navigation has refreshed after this amendment's commit. No manual dispatch, retry or duplicate publication was performed.
