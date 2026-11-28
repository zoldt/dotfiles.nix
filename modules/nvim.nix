{
  flake.modules.homeManager.nvim =
    # LazyVim owns ~/.config/nvim/init.lua.
    {config, ...}: {
      imports = [./_directory.nix];
      xdg.configFile.nvim.source = config.zoldt.dotfiles.link "nvim";
    };
}
