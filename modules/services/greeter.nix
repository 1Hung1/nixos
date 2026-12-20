{
  flake.modules.nixos.services-greeter = {
    services.displayManager.ly.enable = true;
    security.pam.services.ly.oo7.enable = true;
  };
}
