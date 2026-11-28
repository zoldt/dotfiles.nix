{
  flake.modules.homeManager.default =
    # Config that apps rewrite at runtime, linked out of the store so it stays
    # writable and versioned in this repo's config/ directory, checked out at
    # `zoldt.dotfiles.directory`.
    #
    # pi addons that read ~/.pi/agent/<name>.json are covered by the ~/.pi link;
    # the rest live under config/pi/packages/<name>, each with a .gitignore that
    # keeps runtime state out.
    {
      config,
      lib,
      ...
    }: let
      link = path: config.lib.file.mkOutOfStoreSymlink "${config.zoldt.dotfiles.directory}/${path}";
    in {
      options.zoldt.dotfiles.directory = lib.mkOption {
        type = lib.types.str;
        default = "${config.home.homeDirectory}/.config/dotfiles";
        description = "Where this repo's config/ directory is checked out.";
      };

      config = {
        home.file = {
          ".agents".source = link "agents";
          ".pi".source = link "pi";
          ".pi-lens".source = link "pi/packages/pi-lens";
        };
        xdg.configFile = {
          # LazyVim owns ~/.config/nvim/init.lua.
          nvim.source = link "nvim";
          billion-context.source = link "pi/packages/billion-context";
          ponytail.source = link "pi/packages/ponytail";
        };
      };
    };
}
