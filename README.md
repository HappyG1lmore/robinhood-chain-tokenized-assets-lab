# Robinhood Chain Tokenized Assets Lab

Foundry lab for Robinhood Chain testnet builders.

It demonstrates:

- tokenized asset registry;
- stock basket simulator;
- compliance transfer hook;
- deploy script for chain ID `46630`;
- post-deploy interact script;
- Blockscout verification notes.

## Local commands

```bash
forge fmt --check
forge test
forge build --sizes
```

## Deploy status

Deploy is blocked until a test wallet is funded through the official faucet and official docs still confirm the same network details.

Do not assume testnet activity creates token entitlement. Testnet tokens have no monetary value.

## Evidence checklist

- `forge test` output.
- `forge build --sizes` output.
- Deploy tx hashes.
- Contract addresses.
- Interact tx hash.
- Explorer verification links.
- Technical post URL.
