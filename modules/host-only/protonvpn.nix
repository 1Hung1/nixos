{
  flake.modules.nixos.hosts-protonvpn =
    { config, pkgs, ... }:
    let
      vpnToggle = pkgs.writeShellScriptBin "vpn" ''
        case "$1" in
          up|on)
            doas networkctl up wg0 && echo "Proton VPN: ON"
            ;;
          down|off)
            doas networkctl down wg0 && echo "Proton VPN: OFF"
            ;;
          status)
            networkctl status wg0
            ;;
          *)
            # Toggle automatically if no argument is passed
            if ip link show wg0 | grep -q "UP"; then
              doas networkctl down wg0 && echo "Proton VPN: OFF"
            else
              doas networkctl up wg0 && echo "Proton VPN: ON"
            fi
            ;;
        esac
      '';
    in
    {
      # Enable WireGuard kernel module
      networking.wireguard.enable = true;

      # Install VPN pacakge
      environment.systemPackages = [ vpnToggle ];

      systemd.network.netdevs = {
        "10-wg0" = {
          netdevConfig = {
            Kind = "wireguard";
            Name = "wg0";
          };
          wireguardConfig = {
            PrivateKeyFile = config.age.secrets.wireguard-protonvpn-key.path;
            FirewallMark = 51820;
          };
          wireguardPeers = [
            {
              PublicKey = "FOJ0a5AFAg9qx7PyT5EPv2Puan799os+b9NT0gZEeFc=";
              Endpoint = "194.180.33.6:51820";
              AllowedIPs = [
                "0.0.0.0/0"
                "::/0"
              ];
              PersistentKeepalive = 25;
            }
          ];
        };
      };

      systemd.network.networks = {
        "10-wg0" = {
          matchConfig.Name = "wg0";
          address = [
            "10.2.0.2/32"
            "2a07:b944::2:2/128"
          ];
          routes = [
            {
              Destination = "0.0.0.0/0";
              Table = 51820;
            }
            {
              Destination = "::/0";
              Table = 51820;
            }
          ];
          routingPolicyRules = [
            {
              FirewallMark = 51820;
              InvertRule = true;
              Table = 51820;
              Priority = 100;
            }
          ];
          networkConfig = {
            DNS = [
              "10.2.0.1"
            ];
            DNSDefaultRoute = true;
          };
          linkConfig = {
            ActivationPolicy = "manual";
          };
        };
      };
    };
}
