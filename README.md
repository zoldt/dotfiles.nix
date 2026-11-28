# dotfiles.nix

Config files that apps edit at runtime live in `config/`. Each Home Manager
module links one app's files into place with `mkOutOfStoreSymlink`, so edits
land in this repo instead of the Nix store:

| Module | Links |
| --- | --- |
| `modules.homeManager.nvim` | `~/.config/nvim` (LazyVim) |
| `modules.homeManager.pi` | `~/.pi`, `~/.pi-lens`, and pi addons' `~/.config` dirs |
| `modules.homeManager.agents` | `~/.agents` (shared agent skills) |
| `modules.homeManager.dotfiles` | Nothing; declares `zoldt.dotfiles.*`. The others import it. |

Import each one next to the app it configures.

The links point into a checkout at `~/.config/dotfiles` (set
`zoldt.dotfiles.directory` to move it). Only `config/` is needed, so check out
just that directory before switching:

```sh
git clone --depth 1 --filter=blob:none --sparse git@github.com:zoldt/dotfiles.nix.git ~/.config/dotfiles
git -C ~/.config/dotfiles sparse-checkout set config
```

Commit and push from there as usual. Keep credentials that apps write here, like
`config/pi/agent/mcp-auth.json`, out of Git.
