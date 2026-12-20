{ config, ... }:
{
  flake.modules.nixos.users = { pkgs, ... }: {
    users.mutableUsers = false;
    # Define a user account
    users.users.${config.flake.meta.owner.system-name} = {
      isNormalUser = true;
      extraGroups = [
        "render"
        "video"
        "audio"
        "input"
        "networkmanager"
      ];
      shell = pkgs.zsh;
      # Make sure to run passwd to set a password
    };
  };
}
