# Robinhood Chain Deploy Guide

Last updated: 2026-05-14.

## Official testnet details

- Chain ID: `46630`
- RPC: `https://rpc.testnet.chain.robinhood.com`
- Explorer: `https://explorer.testnet.chain.robinhood.com`

Sources:

- https://docs.robinhood.com/chain/connecting/
- https://docs.robinhood.com/chain/deploy-smart-contracts/
- https://docs.robinhood.com/chain/contracts/

Recheck official docs before deploy.

## Flow

1. W0 deploys `TokenizedAssetRegistry`.
2. W0 deploys `StockBasketSimulator`.
3. W2 compliance admin configures `ComplianceTransferHookMock`.
4. W3-W5 act as test investors.
5. W6 rebalances the basket.
6. W9 records explorer links.

## Local proof

```bash
forge test
forge build --sizes
```

## Deploy

Only after manual faucet funding:

```bash
export RH_RPC_URL="https://rpc.testnet.chain.robinhood.com"
export W0_PRIVATE_KEY="0x..."

forge script script/Deploy.s.sol:DeployRobinhoodChainLab \
  --rpc-url "$RH_RPC_URL" \
  --broadcast
```

## Interact after deploy

Set deployed addresses:

```bash
export RH_REGISTRY_ADDRESS="0x..."
export RH_BASKET_ADDRESS="0x..."
export RH_HOOK_ADDRESS="0x..."
export RH_INVESTOR_A="0x..."
export RH_INVESTOR_B="0x..."
```

Run one meaningful post-deploy scenario:

```bash
forge script script/Interact.s.sol:InteractRobinhoodChainLab \
  --rpc-url "$RH_RPC_URL" \
  --broadcast
```

This creates a tokenized RWA basket asset, rebalances a basket, and allowlists two test investor addresses. Do not repeat it daily.

## Verify

Robinhood docs show Blockscout verification:

```bash
forge verify-contract <contract_address> \
  contracts/TokenizedAssetRegistry.sol:TokenizedAssetRegistry \
  --chain-id 46630 \
  --rpc-url "$RH_RPC_URL" \
  --verifier blockscout \
  --verifier-url https://explorer.testnet.chain.robinhood.com/api/
```

## Evidence to record

- forge test/build.
- deploy tx hashes.
- contract addresses.
- Blockscout verification links.
- interact tx hash.
- short technical post URL.
