{ config, lib, ... }:
{
  flake.modules.nixos.nix = {
    # Set Nix settings
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        trusted-users = [ config.flake.meta.owner.system-name ];
        auto-optimise-store = true;

        # Noctalia & Umbriel binary caches setup
        extra-substituters = [
          "https://noctalia.cachix.org"
          "https://cache.manic.systems"
        ];
        extra-trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
        ];
      };
    };

    # Enable nh
    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 3d --keep 3";
      clean.dates = "daily";
      flake = "/home/${config.flake.meta.owner.system-name}/nixos";
    };

    # Enable tack
    programs.tack.enable = true;

    # Only allow the unfree packages we actually use (nixcord's Discord Phoenix,
    # including its -unwrapped and -payload derivations)
    nixpkgs.config.allowUnfreePredicate = pkg: lib.hasPrefix "discord-phoenix" (lib.getName pkg);
  };
}
