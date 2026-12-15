{
  flake.modules.nixos.services-main = {
    # Enable services
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
    services.fprintd.enable = true;
    services.fwupd.enable = true;

    # Disable stuff i don't use
    services.printing.enable = false;
    services.speechd.enable = false;
  };
}
