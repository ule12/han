#!/usr/bin/env bash
# Cloudflare Pages build: browser-only HOP editor (rhwp WASM).
# Build command: bash scripts/build-web.sh   Output directory: apps/studio-host/dist
set -euo pipefail

bash scripts/fetch-rhwp-web.sh

corepack enable
pnpm install --frozen-lockfile
pnpm run build:studio

# Keep the site out of search engines.
printf '/*\n  X-Robots-Tag: noindex, nofollow\n' > apps/studio-host/dist/_headers
