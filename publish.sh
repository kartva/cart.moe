#!/usr/bin/env bash
# Pushes _site/ to the gh-pages branch, which GitHub Pages serves as cart.moe.
set -euo pipefail
cd "$(dirname "$0")"
[ -f _site/index.html ] || { echo "run ./build.sh first"; exit 1; }

WT=.cache/gh-pages
if [ ! -d "$WT" ]; then
  git fetch -q origin gh-pages 2>/dev/null || true
  if git show-ref -q --verify refs/remotes/origin/gh-pages; then
    git worktree add -q -B gh-pages "$WT" origin/gh-pages
  else
    git worktree add -q --orphan -b gh-pages "$WT"
  fi
fi
rsync -a --delete --exclude .git _site/ "$WT/"
git -C "$WT" add -A
if git -C "$WT" diff --cached --quiet; then
  echo "nothing changed"
else
  git -C "$WT" commit -q -m "publish $(date -I) from $(git rev-parse --short HEAD)"
  git -C "$WT" push -q origin gh-pages
  echo "published"
fi

# Publishing and saving source are separate. Say so when the live site is ahead of GitHub.
if command -v jj >/dev/null && [ -n "$(jj log --no-graph -r '(main@origin..@) ~ empty()' -T '"x"' 2>/dev/null)" ]; then
  echo "note: there is source that is not on GitHub yet. To save it: jj git push (after moving main)."
fi
