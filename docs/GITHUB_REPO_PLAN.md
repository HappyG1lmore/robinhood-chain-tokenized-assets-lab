# GitHub repo plan - Robinhood Chain Tokenized Assets Lab

## Repo name

```text
robinhood-chain-tokenized-assets-lab
```

## One-line description

```text
Foundry lab for Robinhood Chain testnet: tokenized asset registry, stock basket simulator and compliance transfer hook.
```

## Why this repo exists

This package is designed as developer proof-of-work for Robinhood Chain's tokenized asset theme:

- tests for core contracts;
- deploy script;
- one post-deploy interact script;
- official deploy and verification notes;
- technical post draft.

## Suggested README sections

1. What it demonstrates.
2. Official Robinhood Chain testnet docs.
3. Local test/build commands.
4. Deploy command.
5. Interact scenario.
6. Blockscout verification.
7. Evidence checklist.
8. Safety policy.

## Files to include

```text
README.md
SOURCES.md
PUBLISH_READY.md
foundry.toml
contracts/TokenizedAssetRegistry.sol
contracts/StockBasketSimulator.sol
contracts/ComplianceTransferHookMock.sol
tests/TokenizedAssets.t.sol
script/Deploy.s.sol
script/Interact.s.sol
docs/ROBINHOOD_CHAIN_DEPLOY_GUIDE.md
docs/OPEN_HOUSE_SUBMISSION_DRAFT.md
posts/robinhood-tokenized-assets-thread.md
reports/deploy-ready-2026-05-14.md
```

## Files to exclude

```text
.env
.env.*
cache/
out/
broadcast/
reports/deployments.json
```

## First public post draft

```text
Prepared a Robinhood Chain tokenized assets lab for deploy after testnet funding.

The package includes:
- tokenized asset registry
- stock basket simulator
- compliance transfer hook
- Foundry tests
- deploy script
- post-deploy interact script
- Blockscout verification notes

No main wallet, no real funds, no repeated transaction spam.
```

## Deploy blocker

Deploy only after a test wallet is funded through the official faucet and the official docs still confirm the same network details.
