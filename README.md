# the-bank-dev-env

Local development environment for [**The Bank**](https://github.com/danilgugu/the-bank).

## Prerequisites
- Go (see each service's `go.mod`)
- Docker Desktop (with WSL2 on Windows)
- buf (for `the-bank-contracts`)

## Quick start
```bash
git clone https://github.com/danilgugu/the-bank.git
cd the-bank
./bootstrap.sh            # clone all repos into this folder + create go.work
cd the-bank-dev-env
docker compose up -d      # Postgres (databases: identity, ledger, transfers, fx) + NATS JetStream
```

Postgres runs at `postgres://thebank:thebank@localhost:5432/<db>`. NATS runs at `nats://localhost:4222`, with monitoring on http://localhost:8222.

## Cross-repo development rules
- `../go.work` points services at your local checkouts of `the-bank-go-kit` and `the-bank-contracts`. It is **never committed**.
- **Never commit `replace` directives** in a service `go.mod`. CI resolves tagged versions only and rejects `replace` (ADR-0002).
- Release order for cross-cutting changes: contracts → go-kit → services.
