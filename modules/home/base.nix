{ config, ... }:
{
  flake.modules.homeManager.base = { ... }: {
    home.stateVersion = config.flake.meta.stateVersion;

    # Let Home Manager manage itself when changes are applied
    programs.home-manager.enable = true;
  };
}
