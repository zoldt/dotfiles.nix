{
  flake.modules.homeManager.dotfiles =
    # Where the checkout lives, and how the other modules here link into it.
    # They import this one. The explicit key lets Home Manager deduplicate it,
    # so the options are declared once however many of them a home imports;
    # flake-parts doesn't key `flake.modules` entries itself.
    {
      config,
      lib,
      ...
    }: {
      key = "github:zoldt/dotfiles.nix#modules.homeManager.dotfiles";

      options.zoldt.dotfiles = {
        directory = lib.mkOption {
          type = lib.types.str;
          default = "${config.home.homeDirectory}/.config/dotfiles";
          description = "Where this repo is checked out. Only its config/ directory is needed.";
        };
        link = lib.mkOption {
          type = lib.types.functionTo lib.types.raw;
          readOnly = true;
          default = path: config.lib.file.mkOutOfStoreSymlink "${config.zoldt.dotfiles.directory}/config/${path}";
          description = "Out-of-store link to config/<path> in the checkout.";
        };
      };
    };
}
