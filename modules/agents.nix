{
  flake.modules.homeManager.agents =
    # Skills and instructions shared by every agent, at ~/.agents.
    {config, ...}: {
      home.file.".agents".source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/dotfiles/config/agents";
    };
}
