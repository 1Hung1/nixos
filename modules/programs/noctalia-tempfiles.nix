{
  flake.modules.nixos.programs-desktop = { config, ... }: {
    systemd.tmpfiles.settings."10-noctalia-chromium"."/etc/chromium/policies/managed/noctalia-color.json".f =
      {
        user = "${config.flake.meta.owner.system-name}";
        group = "users";
        mode = "0644";
        argument = "{}";
      };
  };
}
