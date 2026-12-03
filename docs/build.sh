#!/bin/sh
# ---------------------------------------------------------------------------
# Runs Zensical on the docs, after copying in the app's icons, logo and favicon.
# They come from the app repo: JAITOOL_DIR, or by default ../jaitool next to this repo.
# The theme loads icons only as .svg, so each icon is the app's file byte for byte under a .svg name.
# Usage from the repo root: sh docs/build.sh build --clean, or sh docs/build.sh serve.
# ---------------------------------------------------------------------------
set -eu

cd "$(dirname "$0")"
app=${JAITOOL_DIR:-../../jaitool}
[ -d "$app/src/templates/icons" ] || { echo "No JAI Tool repo at $app: set JAITOOL_DIR." >&2; exit 1; }

# generated/ is the theme's custom_dir and holds nothing else, so it is rebuilt from scratch each run.
rm -rf generated
mkdir -p generated/.icons/brand generated/assets
for file in "$app"/src/templates/icons/*/*.html; do
  set_dir="generated/.icons/app/$(basename "$(dirname "$file")")"
  mkdir -p "$set_dir"
  cp "$file" "$set_dir/$(basename "$file" .html).svg"
done
cp "$app/logo/jai-tool-logo-on-dark.svg" generated/.icons/brand/logo.svg
cp "$app/logo/jai-tool-icon.svg" generated/assets/favicon.svg

exec zensical "$@"
