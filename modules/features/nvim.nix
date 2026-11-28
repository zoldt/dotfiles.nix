{config, ...}: let
  inherit (config.flake.modules.homeManager) dotfiles;
in {
  flake.modules.homeManager.nvim =
    # LazyVim owns ~/.config/nvim/init.lua.
    {config, ...}: {
      imports = [dotfiles];
      xdg.configFile.nvim.source = config.zoldt.dotfiles.link "nvim";
    };
}
