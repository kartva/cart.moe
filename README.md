# cart.moe

Everything served at https://cart.moe.

| Path | Source |
| :--- | :--- |
| `/` | `home/`, the letter: plain HTML with inline CSS and a few lines of JS, copied as-is |
| `/marriage` | `marriage/` (Astro; formerly marriage.cart.moe) |
| `/opcs` | `opcs/` (Astro; formerly opcs.cart.moe) |
| `/2026/blog.vashishtha.in` | `archive/2026/blog.vashishtha.in/`, a frozen copy of the old blog, committed as built |

## Working on it

Entering the repo loads the dev shell through direnv (devenv: `just`, `bun`,
`live-server`, `caddy`). The first time, run `direnv allow`.

To work on the site:

```
just dev    # the whole site at http://localhost:8000, every part reloads on save
```

Each collection can also be run alone, from the repo root or from inside its
folder:

```
just home dev        # the letter, http://localhost:8001, reloads on save
just marriage dev    # http://localhost:4321/marriage/
just opcs dev        # http://localhost:4322/opcs/
```

For the whole site:

```
just build     # builds everything into _site/
just serve     # builds, then serves _site/ on http://localhost:8000
just publish   # pushes _site/ to the gh-pages branch
just ship      # build, then publish
```

Nothing builds on GitHub. The site changes only when `just publish` runs.

The repo is a colocated jj repo, so `jj` and `git` both work. To save and push
source changes:

```
jj commit -m "what changed"
jj bookmark move main --to @-
jj git push
```
