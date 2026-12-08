{ config, ... }:
{
  flake.modules.nixos.users = { pkgs, ... }: {
    # Define a user account
    users.users.${config.flake.meta.owner.system-name} = {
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
    home-manager.users.${config.flake.meta.owner.system-name}.imports =
      with config.flake.modules.homeManager; [
        base
        desktop
        terminal
        user-dirs
      ];
  };
}
