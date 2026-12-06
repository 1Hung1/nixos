{ config, ... }:
let
  inherit (config.flake.meta.owner) system-name;
  homeManagerModules = config.flake.modules.homeManager;
in
{
  flake.modules.nixos.users = { pkgs, ... }: {
    # Define a user account
    users.users.${system-name} = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "render"
        "video"
        "audio"
        "input"
      ];
      shell = pkgs.zsh;
      # Make sure to run passwd to set a password
    };
    home-manager.users.${system-name}.imports =
      with homeManagerModules; [
        base
        desktop
        terminal
        user-dirs
      ];
  };
}
