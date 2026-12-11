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

There are three commands. They act on the whole site and work from any folder
in the repo:

```
just dev       # the site at http://localhost:8000, every part reloads on save
just preview   # builds the site as it will be published, serves that on :8000
just publish   # builds, then pushes the result live
```

Nothing builds on GitHub. The site changes only when `just publish` runs.

Publishing does not save source. The repo is a colocated jj repo, so `jj` and
`git` both work. To save and push source changes:

```
jj commit -m "what changed"
jj bookmark move main --to @-
jj git push
```
