{
  flake.modules.nixos.hosts-protonvpn =
    { config, pkgs, ... }:
    let
      vpnToggle = pkgs.writeShellScriptBin "vpn" ''
        case "$1" in
          up|on)
            doas nmcli connection up ProtonVPN && echo "Proton VPN: ON"
            ;;
          down|off)
            doas nmcli connection down ProtonVPN && echo "Proton VPN: OFF"
            ;;
          status)
            if doas nmcli -t -f NAME connection show --active | grep -Fxq "ProtonVPN"; then
              echo "Proton VPN: ON"
            else
              echo "Proton VPN: OFF"
            fi
            ;;
          *)
            # Toggle automatically if no argument is passed
            if doas nmcli -t -f NAME connection show --active | grep -Fxq "ProtonVPN"; then
              doas nmcli connection down ProtonVPN && echo "Proton VPN: OFF"
            else
              doas nmcli connection up ProtonVPN && echo "Proton VPN: ON"
            fi
            ;;
        esac
      '';
    in
    {
      environment.systemPackages = [ vpnToggle ];

      networking.networkmanager.ensureProfiles = {
        profiles.ProtonVPN = {
          connection = {
            id = "ProtonVPN";
            type = "wireguard";
            interface-name = "wg0";
            autoconnect = "false";
          };

          wireguard = {
            private-key-flags = "1";
            fwmark = "51820";
            ip4-auto-default-route = "true";
            ip6-auto-default-route = "true";
            peer-routes = "true";
          };

          "wireguard-peer.rKXFNhvVY+l4GE0STa1u3Yn/2hptVI6Dms/brS341zg=" = {
            endpoint = "37.19.201.130:51820";
            allowed-ips = "0.0.0.0/0;::/0;";
            persistent-keepalive = "25";
          };

          ipv4 = {
            address1 = "10.2.0.2/32";
            dns = "10.2.0.1;";
            dns-search = "~.;";
            dns-priority = "-50";
            method = "manual";
            route-table = "51820";
          };

          ipv6 = {
            address1 = "2a07:b944::2:2/128";
            dns = "2a07:b944::2:1;";
            dns-search = "~.;";
            dns-priority = "-50";
            method = "manual";
            route-table = "51820";
          };
        };

        secrets.entries = [
          {
            matchId = "ProtonVPN";
            matchType = "wireguard";
            matchSetting = "wireguard";
            key = "private-key";
            file = config.age.secrets.wireguard-protonvpn-key.path;
          }
        ];
      };
    };
}
