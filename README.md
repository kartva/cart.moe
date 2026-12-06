# cart.moe

Everything served at https://cart.moe.

| Path | Source |
| :--- | :--- |
| `/` | `home/index.html`, a redirect to [github.com/kartva](https://github.com/kartva) |
| `/marriage` | `marriage/` (Astro; formerly marriage.cart.moe) |
| `/opcs` | `opcs/` (Astro; formerly opcs.cart.moe) |
| `/2026/blog.vashishtha.in` | `archive/2026/blog.vashishtha.in/`, a frozen copy of the old blog, committed as built |

## Updating the site

Nothing builds on GitHub. Run it locally:

```
just build     # builds into _site/
just serve     # look at it on localhost:8000
just publish   # pushes _site/ to the gh-pages branch
```

`just ship` does build and publish in one go.
