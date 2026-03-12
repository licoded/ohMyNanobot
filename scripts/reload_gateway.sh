#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

cd "${PROJECT_ROOT}"

echo "[1/3] Building nanobot-gateway image..."
docker compose build nanobot-gateway

echo "[2/3] Recreating nanobot-gateway container..."
docker compose up -d --force-recreate nanobot-gateway

echo "[3/3] Recent gateway logs:"
docker compose logs --since=2m --tail=120 nanobot-gateway

echo
echo "Done. For realtime logs:"
echo "  docker compose logs -f nanobot-gateway"
