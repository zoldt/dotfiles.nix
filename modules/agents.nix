{
  flake.modules.homeManager.agents =
    # Skills and instructions shared by every agent, at ~/.agents.
    {config, ...}: {
      imports = [./_directory.nix];
      home.file.".agents".source = config.zoldt.dotfiles.link "agents";
    };
}
