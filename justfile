# cart.moe: build locally, push when you want the site updated.

default:
    @just --list

# Build everything into _site/
build:
    nix-shell --run ./build.sh

# Serve _site/ at http://localhost:8000
serve:
    python3 -m http.server -d _site 8000

# Push _site/ to the gh-pages branch (live on cart.moe within a minute or two)
publish:
    ./publish.sh

# Build, then publish
ship: build publish
