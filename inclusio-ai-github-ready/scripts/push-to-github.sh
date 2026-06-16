#!/usr/bin/env bash
set -euo pipefail

OWNER="${1:-}"
REPO="${2:-inclusio-ai}"

if [ -z "$OWNER" ]; then
  echo "Uso: scripts/push-to-github.sh <github-owner> [repo-name]"
  exit 1
fi

git init -b main

git add .
git commit -m "Initial BMAD architecture for Inclusio AI"

git remote add origin "git@github.com:${OWNER}/${REPO}.git"
git push -u origin main
