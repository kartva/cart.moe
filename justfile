# cart.moe. Enter the repo (direnv loads the dev shell), then `just`.
# `just dev` runs everything. Each collection also has its own: `just home dev`, `just marriage dev`, `just opcs dev`.

mod home
mod marriage
mod opcs

# List the commands
default:
    @just --list --list-submodules

# Work on the whole site at http://localhost:8000; every part reloads on save
dev:
    #!/usr/bin/env bash
    set -euo pipefail
    trap 'kill 0' EXIT
    just home dev &
    just marriage dev &
    just opcs dev &
    caddy run --config Caddyfile --adapter caddyfile

# Build the whole site into _site/
build:
    ./build.sh

# Serve the built site at http://localhost:8000, as it will look live
serve: build
    live-server _site --port 8000

# Push _site/ to the gh-pages branch (live on cart.moe within a minute or two)
publish:
    ./publish.sh

# Build, then publish
ship: build publish
