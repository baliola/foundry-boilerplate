# Foundry Boilerplate

A minimal Foundry project demonstrating a simple `AuditContract` and how to deploy and interact with it locally and on a testnet.

---

## Project Overview

**AuditContract** stores simple audit records on-chain. It provides basic CRUD-like operations (create, read, mark complete) and exposes helper views:

- struct AuditRecord { auditor, description, timestamp, completed }
- createAudit(string _auditor, string_description) → returns auditId
- getAudit(uint256 auditId) → (auditor, description, timestamp, completed)
- completeAudit(uint256 auditId) → mark as completed
- getTotalAudits() → total number of audits

Events:

- AuditCreated(uint256 indexed auditId, string auditor, uint256 timestamp)
- AuditUpdated(uint256 indexed auditId, bool completed)

Files of interest:

- `src/AuditContract.sol` — the contract implementation
- `script/DeployAudit.s.sol` — deploy script (reads `PRIVATE_KEY` from env)
- `test/` — tests (uses `forge test` and `forge-std` helpers)

---

## Requirements

- Foundry (forge, cast, anvil) — <https://book.getfoundry.sh/>
- Node / NPM (optional, for auxiliary scripts)
- A funded account private key for testnet deployments

---

## Quick Commands 🚀

Run locally (build + tests):

```bash
# build contracts
forge build
```

Start a local node with Anvil:

```bash
# default anvil (provides local accounts and RPC at http://127.0.0.1:8545)
anvil
```

Deploy the contract to local Anvil (recommended workflow):

```bash
# Use an account private key (one of anvil's keys or your own)
export PRIVATE_KEY=0x...

# deploy to local anvil and broadcast the tx
forge script script/DeployAudit.s.sol:DeployAudit \
  --rpc-url http://127.0.0.1:8545 \
  --private-key $PRIVATE_KEY \
  --broadcast
```

Deploy to a testnet (example):

```bash
# set RPC and private key
export PRIVATE_KEY=0x...

# deploy to testnet and broadcast
forge script script/DeployAudit.s.sol:DeployAudit \
  --rpc-url mac_testnet \
  --private-key $PRIVATE_KEY \
  --broadcast

# optionally verify (example using Blockscout)
forge verify-contract <DEPLOYED_ADDRESS> src/AuditContract.sol:AuditContract \
  --rpc-url mac_testnet \
  --verifier blockscout \
  --verifier-url https://explorer.<testnet>.example/api
```

Interact with the deployed contract using `cast`:

```bash
# read-only call
cast call <CONTRACT_ADDRESS> "getTotalAudits()" --rpc-url mac_testnet

# send tx (create audit)
cast send --rpc-url mac_testnet \
  --private-key $PRIVATE_KEY \
  <CONTRACT_ADDRESS> \
  "createAudit(string,string)" "\"Auditor Name\"" "\"My description\""
```

---

## Troubleshooting ⚠️

- "insufficient funds" on testnet — make sure your deployer account has testnet funds.
- Contract verification fails — ensure you used the same compiler version and optimization settings in `foundry.toml` as used for compilation.

---

## Contributing & License

Contributions welcome, feel free to open issues or PRs. This repo follows the standard MIT/Apache dual-license used by Foundry examples.
