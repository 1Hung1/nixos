{ config, ... }:
{
  flake.modules.nixos.programs-doas = {
    security = {
      sudo.enable = false;
      doas = {
        enable = true;
        extraRules = [
          {
            users = [ config.flake.meta.owner.system-name ];
            keepEnv = true;
            persist = true;
          }
        ];
      };
      tpm2.enable = true;
    };
    users.users.${config.flake.meta.owner.system-name}.extraGroups = [
      "wheel"
      "systemd-journal"
    ];
  };
}
