{
  flake.modules.homeManager.nvim =
    # LazyVim owns ~/.config/nvim/init.lua.
    {config, ...}: {
      xdg.configFile.nvim.source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/dotfiles/config/nvim";
    };
}
