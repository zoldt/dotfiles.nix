{config, ...}: let
  inherit (config.flake.modules.homeManager) dotfiles;
in {
  flake.modules.homeManager.pi =
    # pi addons that read ~/.pi/agent/<name>.json are covered by the ~/.pi link;
    # the rest live under config/pi/packages/<name>, each with a .gitignore that
    # keeps runtime state out.
    #
    # billion-context: autoUpdate/advisoryCheck are off because pi updates the
    # package (`pi update --extensions`); bili's updater would `npm install -g` a
    # second copy.
    {config, ...}: let
      inherit (config.zoldt.dotfiles) link;
    in {
      imports = [dotfiles];
      home.file = {
        ".pi".source = link "pi";
        ".pi-lens".source = link "pi/packages/pi-lens";
      };
      xdg.configFile = {
        billion-context.source = link "pi/packages/billion-context";
        ponytail.source = link "pi/packages/ponytail";
      };
    };
}
