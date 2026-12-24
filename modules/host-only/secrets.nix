{ config, ... }:
{
  flake.modules.nixos.hosts-secrets = {
    # agenix uses the SSH host key as its identity. Keep host-key generation
    # enabled even though the SSH daemon itself is disabled.
    age.identityPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    services.openssh.generateHostKeys = true;

    # Password secret
    age.secrets.login-password-hash = {
      file = ../../secrets/login-password-hash.age;
      mode = "0400";
    };

    # Proton VPN private key secret
    age.secrets.wireguard-protonvpn-key = {
      file = ../../secrets/wireguard-protonvpn-key.age;
      owner = config.flake.meta.owner.system-name;
      group = config.flake.meta.owner.system-name;
      mode = "0400";
    };
  };
}
