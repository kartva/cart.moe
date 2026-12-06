#!/usr/bin/env bash
# Builds the whole of cart.moe into _site/.
#   /                          home page, rendered from the kartva/kartva profile README
#   /marriage, /opcs           Astro sites (subdirectories of this repo)
#   /2026/blog.vashishtha.in   frozen copy of the old blog (archive/, committed as-is)
set -euo pipefail
cd "$(dirname "$0")"

OUT=_site
rm -rf "$OUT"
mkdir -p "$OUT" .cache

echo "== home page"
if [ -d .cache/kartva/.git ]; then
  git -C .cache/kartva pull -q --ff-only
else
  git clone -q --depth 1 https://github.com/kartva/kartva .cache/kartva
fi
# GitHub's own renderer, so the page matches github.com/kartva (footnotes included).
gh api markdown -f mode=gfm -f context=kartva/kartva -F text=@.cache/kartva/README.md > .cache/body.html
python3 - <<'PY'
import pathlib
tpl = pathlib.Path("home/template.html").read_text()
body = pathlib.Path(".cache/body.html").read_text()
pathlib.Path("_site/index.html").write_text(tpl.replace("<!--BODY-->", body))
PY
cp home/404.html "$OUT/404.html"
# Files the README links to relatively (slides, photos).
find .cache/kartva -maxdepth 1 -type f ! -name README.md -exec cp {} "$OUT/" \;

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
