{ config, ... }:
let
  inherit (config.flake.meta) stateVersion;
in
{
  flake.modules.homeManager.base = { ... }: {
    home.stateVersion = stateVersion;

    # Let Home Manager manage itself when changes are applied
    programs.home-manager.enable = true;
  };
}
