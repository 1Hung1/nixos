{
  flake.modules.homeManager.base = {
    home.stateVersion = "27.05";

    # Let Home Manager manage itself when changes are applied
    programs.home-manager.enable = true;
  };
}
