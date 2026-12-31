{
  flake.modules.nixos.services-main = {
    # Enable services
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
    services.fprintd.enable = true;
    services.fwupd.enable = true;
    services.flatpak.enable = true;

    # mkDefault-enabled by services.graphical-desktop; keep it off.
    services.speechd.enable = false;
  };
}
