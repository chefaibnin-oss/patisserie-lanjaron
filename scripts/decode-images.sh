#!/usr/bin/env bash
# The photos and the favicon are stored as base64 text files (*.b64) so this
# repository stays 100% text-based. This script decodes them back to binary.
# Run it once before `npm install` / `npm run dev` / `npm run build`.
set -euo pipefail
cd "$(dirname "$0")/.."

restore() {
  local b64file="$1" target="$2"
  base64 -d "$b64file" > "$target"
  echo "  restored $target"
}

echo "Restoring images..."
for name in hero fondant buffet opera douceurs ftour pastilla-prestige; do
  restore "assets-b64/$name.webp.b64" "public/images/$name.webp"
done
restore "assets-b64/favicon.ico.b64" "app/favicon.ico"
echo "Done."
