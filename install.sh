#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"

LINKS=(
  ".config/foot/foot.ini:.var/app/page.codeberg.dnkl.foot/config/foot/foot.ini"
  ".config/foot/foot.ini:.config/foot/foot.ini"
  # "src/relative/to/repo:dest/relative/to/home"
)

for entry in "${LINKS[@]}"; do
  src="$DIR/${entry%%:*}"
  dest="$HOME/${entry#*:}"
  mkdir -p "$(dirname "$dest")"
  ln -sfn "$src" "$dest"
done