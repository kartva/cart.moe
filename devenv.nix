{ pkgs, ... }:

{
  # One shell for the whole repo: the letter, both Astro sites, build and publish.
  packages = with pkgs; [
    just
    bun
    nodejs
    live-server
    caddy
    rsync
  ];
}
