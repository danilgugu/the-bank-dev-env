#!/usr/bin/env bash
# Clones all The Bank repositories next to this one and creates a go.work
# in the parent folder for local cross-repo development.
# Usage (from the-bank-dev-env): ./bootstrap.sh
set -euo pipefail

OWNER="danilgugu"
PARENT="$(cd "$(dirname "$0")/.." && pwd)"

REPOS=(
  the-bank-contracts the-bank-go-kit
  the-bank-identity-service the-bank-ledger-service the-bank-transfers-service
  the-bank-fx-service the-bank-gateway-service
  the-bank-web the-bank-ci the-bank-gitops the-bank-infra the-bank-docs
)
GO_MODULES=(
  the-bank-contracts the-bank-go-kit
  the-bank-identity-service the-bank-ledger-service the-bank-transfers-service
  the-bank-fx-service the-bank-gateway-service
)

cd "$PARENT"
for r in "${REPOS[@]}"; do
  if [ -d "$r/.git" ]; then
    echo "ok      $r"
  else
    git clone "https://github.com/${OWNER}/${r}.git" && echo "cloned  $r"
  fi
done

# go.work lives in the parent folder (not a repo) and is never committed.
mods=()
for m in "${GO_MODULES[@]}"; do
  [ -f "$m/go.mod" ] && mods+=("./$m")
done
if [ ${#mods[@]} -gt 0 ] && command -v go >/dev/null; then
  rm -f go.work go.work.sum
  go work init "${mods[@]}"
  echo "go.work created with: ${mods[*]}"
fi
