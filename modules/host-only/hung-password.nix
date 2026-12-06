{ config, ... }:
let
  inherit (config.flake.meta.owner) system-name;
in
{
  flake.modules.nixos.user-password = { config, ... }: {
    users.users.${system-name}.hashedPasswordFile =
      config.age.secrets.login-password-hash.path;
  };
}
