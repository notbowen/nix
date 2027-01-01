# Bownt's Nix Configs

I nuke my laptop's storage about once a year as too much garbage piles up in my
filesystem and I get lazy to delete it. As such, I use `nix-darwin` to maintain
all of my configs so that I can get a newly reset Macbook up and running with a
few commands.

This repository stores all of my config files, sorted in the following manner:

- `flake.nix` - The entry point
- `configurations/` - System-specific configurations for my Macbook (ie: dock layout, settings)
- `bowen/` - User applications (ie: `tmux`, `neovim` and my terminal)

