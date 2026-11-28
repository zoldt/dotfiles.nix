# dotfiles.nix

Config files that apps edit at runtime (Neovim, pi, agent skills) live in `config/`.
Import `inputs.zoldt-dotfiles.modules.homeManager.default` to link them into place
with `mkOutOfStoreSymlink`, so edits land in this repo instead of the Nix store.

Check out this repo and point `~/.config/dotfiles` at its `config/` directory, or set
`zoldt.dotfiles.directory` to wherever `config/` lives.
