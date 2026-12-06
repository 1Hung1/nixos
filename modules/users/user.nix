{
  flake.modules.nixos.users = { pkgs, config, ... }: {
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
      # Make sure to run passwd to set a password for the user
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
