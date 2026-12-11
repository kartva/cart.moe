# cart.moe. Enter the repo (direnv loads the dev shell), then `just`.
# Each collection has the same verbs: `just home dev`, `just marriage dev`, `just opcs dev`.

mod home
mod marriage
mod opcs

# List the commands
default:
    @just --list --list-submodules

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
