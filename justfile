# cart.moe. Three commands, all for the whole site. `just` works from any folder in the repo.

# List the commands
default:
    @just --list

# Work on the site at http://localhost:8000; every part reloads on save
dev: _install
    #!/usr/bin/env bash
    set -euo pipefail
    trap 'kill 0' EXIT
    live-server home --port 8001 --host 127.0.0.1 &
    (cd marriage && bun run dev --port 4321) &
    (cd opcs && bun run dev --port 4322) &
    caddy run --config Caddyfile --adapter caddyfile

# Build the site as it will be published and serve that at http://localhost:8000
preview: _build
    live-server _site --port 8000 --host 127.0.0.1

# Build, then push the result live (cart.moe updates within a minute or two)
publish: _build
    ./publish.sh

_install:
    cd marriage && bun install --frozen-lockfile
    cd opcs && bun install --frozen-lockfile

_build:
    ./build.sh
