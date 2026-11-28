{config, ...}: let
  inherit (config.flake.modules.homeManager) dotfiles;
in {
  flake.modules.homeManager.agents =
    # Skills and instructions shared by every agent, at ~/.agents.
    {config, ...}: {
      imports = [dotfiles];
      home.file.".agents".source = config.zoldt.dotfiles.link "agents";
    };
}
