# Robinhood Chain publish-ready checklist

## Current state

- Local Tokenized Assets lab exists.
- Deploy script exists.
- Post-deploy interact script exists.
- Tests pass.
- Build passes.
- Deploy is blocked until manual official faucet funding.

## Files to publish

- `README.md`
- `contracts/TokenizedAssetRegistry.sol`
- `contracts/StockBasketSimulator.sol`
- `contracts/ComplianceTransferHookMock.sol`
- `tests/TokenizedAssets.t.sol`
- `script/Deploy.s.sol`
- `script/Interact.s.sol`
- `docs/ROBINHOOD_CHAIN_DEPLOY_GUIDE.md`
- `posts/robinhood-tokenized-assets-thread.md`
- `reports/deploy-ready-2026-05-14.md`

## Public positioning

Title:

```text
Robinhood Chain Tokenized Assets Lab
```

Short description:

```text
A Foundry lab for Robinhood Chain testnet builders: tokenized asset registry, stock basket simulator, compliance transfer hook, deploy guide, interact script and Blockscout verification notes.
```

## Before deploy

```bash
forge fmt --check
forge test
forge build --sizes
```

## Do not do

- Do not deploy until test wallet has official faucet funds.
- Do not use main wallet funds.
- Do not repeat interact transactions as a daily routine.
- Do not claim reward eligibility from testnet activity.
