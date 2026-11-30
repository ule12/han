#!/usr/bin/env bash
# Cloudflare Pages build: browser-only HOP editor (rhwp WASM).
# Build command: bash scripts/build-web.sh   Output directory: apps/studio-host/dist
set -euo pipefail

if [ ! -f third_party/rhwp/rhwp-studio/package.json ]; then
  git submodule update --init --depth 1 third_party/rhwp
fi

corepack enable
pnpm install --frozen-lockfile
pnpm run build:studio

# Keep the site out of search engines.
printf '/*\n  X-Robots-Tag: noindex, nofollow\n' > apps/studio-host/dist/_headers
