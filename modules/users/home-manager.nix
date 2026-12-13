{ config, ... }:
{
  flake.modules.nixos.home-manager = { inputs, pkgs, ... }: {
    # Home Manager settings
    home-manager = {
      useGlobalPkgs = false;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };
      backupCommand = pkgs.writeShellScript "hm-backup" ''
        set -eu

        target="$1"
        timestamp="$(date +%Y%m%d-%H%M%S)"
        backup="''${target}.backup-''${timestamp}"

        mv -- "$target" "$backup"
      '';
      sharedModules = with config.flake.modules.homeManager; [
        base
        desktop
        terminal
        user-dirs
      ];
    };
  };
}
