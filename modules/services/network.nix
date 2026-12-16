{
  flake.modules.nixos.services-network = { lib, ... }: {
    # Enable networking stuff
    networking = {
      useDHCP = false;
      dhcpcd.enable = false;
      networkmanager = {
        enable = true;
        wifi.backend = "iwd";
        dns = "systemd-resolved";
      };
      wireless.iwd.enable = true;
      wireless.iwd.settings.General.EnableNetworkConfiguration = false;
      firewall.enable = true;
      hostName = lib.mkDefault "nixos-temp-name"; # change to your nixosConfiguration name
    };

    # DNS configuration
    services.resolved = {
      enable = true;

      settings.Resolve = {
        DNS = [
          "1.1.1.1"
          "2606:4700:4700::1111"
        ];
        FallbackDNS = [
          "1.0.0.1"
          "2606:4700:4700::1001"
        ];
        Domains = [ "~." ];
      };
    };
  };
}
