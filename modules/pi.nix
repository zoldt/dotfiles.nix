{
  flake.modules.homeManager.pi =
    # pi addons that read ~/.pi/agent/<name>.json are covered by the ~/.pi link;
    # the rest live under config/pi/packages/<name>, each with a .gitignore that
    # keeps runtime state out.
    #
    # billion-context: autoUpdate/advisoryCheck are off because pi updates the
    # package (`pi update --extensions`); bili's updater would `npm install -g` a
    # second copy.
    {config, ...}: let
      pi = "${config.home.homeDirectory}/.config/dotfiles/config/pi";
    in {
      home.file = {
        ".pi".source = config.lib.file.mkOutOfStoreSymlink pi;
        ".pi-lens".source = config.lib.file.mkOutOfStoreSymlink "${pi}/packages/pi-lens";
      };
      xdg.configFile = {
        billion-context.source = config.lib.file.mkOutOfStoreSymlink "${pi}/packages/billion-context";
        ponytail.source = config.lib.file.mkOutOfStoreSymlink "${pi}/packages/ponytail";
      };
    };
}
