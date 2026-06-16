#!/usr/bin/env bash
set -euo pipefail

FOUNDRY_LOCAL_ENDPOINT="${FOUNDRY_LOCAL_ENDPOINT:-}"

printf "Inclusio AI technical stack validation\n"
printf "======================================\n"

printf "\n[1] Docker Compose services\n"
docker compose ps || true

printf "\n[2] Qdrant health\n"
if curl -fsS http://localhost:6333/healthz >/dev/null; then
  echo "Qdrant OK"
else
  echo "Qdrant NOT READY"
fi

printf "\n[3] API health\n"
if curl -fsS http://localhost:8081/health >/dev/null; then
  echo "API OK"
else
  echo "API NOT READY"
fi

printf "\n[4] Embeddings health\n"
if curl -fsS http://localhost:8082/health >/dev/null; then
  echo "Embeddings OK"
else
  echo "Embeddings NOT READY"
fi

printf "\n[5] Foundry Local host endpoint\n"
if [ -z "$FOUNDRY_LOCAL_ENDPOINT" ]; then
  echo "FOUNDRY_LOCAL_ENDPOINT not set"
  echo "Set it in .env after checking the host Foundry Local service."
else
  echo "Checking $FOUNDRY_LOCAL_ENDPOINT/v1/models"
  if curl -fsS "$FOUNDRY_LOCAL_ENDPOINT/v1/models" >/dev/null; then
    echo "Foundry Local OK"
  else
    echo "Foundry Local NOT REACHABLE"
  fi
fi
