{ config, ... }:
{
  flake.modules.nixos.solstice = {
    services.openssh = {
      enable = true;
      openFirewall = false;
      settings.PermitRootLogin = "no";
    };
    users.users.${config.flake.meta.owner.system-name}.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL82hb7kSFD9ujfbxICALnAq4Ror3uJy6ZEXjTxXqZ0o invra@Invras-MBP.IDALON.ARPA"
    ];
    services.tailscale.enable = true;
    networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 22 ];
  };
}
