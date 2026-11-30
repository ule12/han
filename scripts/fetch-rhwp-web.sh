#!/usr/bin/env bash
# Fetch only the parts of the rhwp submodule the web build needs.
# The full upstream checkout is ~9 GB (samples, PDFs, dev notes) and can exhaust CI disks.
set -euo pipefail

dest=third_party/rhwp
if [ -f "$dest/rhwp-studio/package.json" ]; then
  exit 0
fi

url=$(git config -f .gitmodules submodule.third_party/rhwp.url)
sha=$(git ls-tree HEAD "$dest" | awk '{print $3}')

rm -rf "$dest"
git init -q "$dest"
git -C "$dest" remote add origin "$url"
git -C "$dest" sparse-checkout set --cone rhwp-studio rhwp-shared src/renderer assets/fonts
git -C "$dest" fetch -q --depth 1 --filter=blob:none origin "$sha"
git -C "$dest" checkout -q FETCH_HEAD
