#!/usr/bin/env sh
set -eu

echo "Qdrant:"
curl -fsS http://localhost:6333/collections >/dev/null && echo "ok" || echo "non raggiungibile"

echo "API:"
curl -fsS http://localhost:8081/health >/dev/null && echo "ok" || echo "non raggiungibile"

echo "Web:"
curl -fsS http://localhost:8080 >/dev/null && echo "ok" || echo "non raggiungibile"
