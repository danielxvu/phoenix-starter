#!/usr/bin/env bash
set -euo pipefail
img="est-smoke:local"
docker build -t "$img" .
net="est-smoke-net"; docker network create "$net" >/dev/null 2>&1 || true
docker rm -f est-pg est-app >/dev/null 2>&1 || true
docker run -d --name est-pg --network "$net" -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=est postgres:16 >/dev/null
trap 'docker rm -f est-pg est-app >/dev/null 2>&1 || true; docker network rm "$net" >/dev/null 2>&1 || true' EXIT
until docker exec est-pg pg_isready -U postgres >/dev/null 2>&1; do sleep 1; done
docker run -d --name est-app --network "$net" -p 4647:4647 \
  -e SECRET_KEY_BASE="$(openssl rand -base64 48)" \
  -e DATABASE_URL="ecto://postgres:postgres@est-pg/est" \
  -e PHX_HOST=localhost -e PORT=4647 "$img" >/dev/null
for _ in $(seq 1 40); do
  if curl -fsS http://localhost:4647/healthz | grep -q '"status":"ok"'; then echo "SMOKE OK"; exit 0; fi
  sleep 1
done
echo "SMOKE FAILED"; docker logs est-app; exit 1
