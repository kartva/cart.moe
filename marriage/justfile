#!/usr/bin/env just --justfile

# Default recipe — show available commands
default:
    @just --list

# Start dev server
run:
    nix-shell --run 'bun run dev'

# Build for production
build:
    nix-shell --run 'bun run build'

# Install dependencies
install:
    nix-shell --run 'bun install'

# Preview production build
preview:
    nix-shell --run 'bun run preview'

# Check types
check:
    nix-shell --run 'bun run check'

# Format code
fmt:
    nix-shell --run 'bun run fmt'

# Lint code
lint:
    nix-shell --run 'bun run lint'
