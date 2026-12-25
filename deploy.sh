#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

PROJECT_NAME="luisrlp-landing"

echo "==> Pulling latest changes..."
git pull --ff-only

echo "==> Removing old project containers..."
docker compose down --remove-orphans

# Limpia contenedores detenidos que hayan quedado de despliegues anteriores
# de este proyecto, sin tocar contenedores de otras apps del servidor.
old_containers="$(
  docker ps -aq \
    --filter "label=com.docker.compose.project=${PROJECT_NAME}" \
    --filter "status=exited" || true
)"
if [[ -n "$old_containers" ]]; then
  echo "$old_containers" | xargs -r docker rm
fi

echo "==> Building and starting containers..."
docker compose up -d --build --remove-orphans

echo "==> Removing dangling images..."
docker image prune -f >/dev/null

echo "==> Deploy status..."
docker compose ps

echo "Deploy complete."
