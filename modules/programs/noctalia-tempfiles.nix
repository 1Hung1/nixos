{ config, ... }:
let
  inherit (config.flake.meta.owner) system-name;
in
{
  flake.modules.nixos.programs-desktop = { ... }: {
    systemd.tmpfiles.settings."10-noctalia-chromium"."/etc/chromium/policies/managed/noctalia-color.json".f =
      {
        user = system-name;
        group = "users";
        mode = "0644";
        argument = "{}";
      };
  };
}
