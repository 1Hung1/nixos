{ config, ... }:
{
  flake.modules.homeManager.base = {
    home.stateVersion = config.flake.meta.stateVersion;
    programs.home-manager.enable = true;
  };
}
