{ config, ... }:
let
  inherit (config.flake.meta.owner) system-name;
in
{
  flake.modules.nixos.services-noc-greeter =
    { inputs, pkgs, ... }:
    {
      imports = [ inputs.noc-greeter.nixosModules.default ];
      services.displayManager.noctalia-greeter = {
        enable = true;
        settings = {
          cursor = {
            theme = "breeze_cursors";
            size = 24;
            path = pkgs.kdePackages.breeze;
          };
        };
        passwordless-sync-users = [ system-name ];
      };
    };
}
