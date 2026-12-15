{ config, ... }:
{
  flake.modules.nixos.common.imports = with config.flake.modules.nixos; [
    # Core stuff
    system
    boot
    kernel
    nix
    keyboard

    # Services
    services-main
    services-audio
    services-network
    services-journald
    services-noc-greeter
    services-flatpak

    # Programs
    programs-desktop
    programs-cli
    programs-doas
    programs-nix-ld
    programs-qtengine
    programs-font

    # Home Manager and users
    home-manager
    users
  ];
}
