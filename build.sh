#!/usr/bin/env bash
# Builds the whole of cart.moe into _site/.
#   /                          redirect to github.com/kartva
#   /marriage, /opcs           Astro sites (subdirectories of this repo)
#   /2026/blog.vashishtha.in   frozen copy of the old blog (archive/, committed as-is)
set -euo pipefail
cd "$(dirname "$0")"

OUT=_site
rm -rf "$OUT"
mkdir -p "$OUT"

echo "== home page"
# The home page just sends people to the GitHub profile, which is the real landing page.
cp home/index.html home/404.html "$OUT/"

for app in marriage opcs; do
  echo "== $app"
  (cd "$app" && bun install --frozen-lockfile && bun run build)
  cp -r "$app/dist" "$OUT/$app"
done

echo "== archive"
cp -r archive/. "$OUT/"

echo "cart.moe" > "$OUT/CNAME"
touch "$OUT/.nojekyll"
echo "Built $(find "$OUT" -type f | wc -l) files into $OUT/"
