{
  config,
  inputs,
  ...
}:
let
  baseModules = [
    inputs.home-manager.nixosModules.home-manager
    inputs.agenix.nixosModules.default
    {
      system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    }
  ];
  hostModules = with config.flake.modules.nixos; [
    # Import normal/common modules
    common

    # Import host-specific modules
    solstice
    hosts-protonvpn
    hosts-openssh
    # hosts-tablet
    hosts-wacom
    hosts-secrets
    hosts-secureboot
    hosts-minimal-firmware
    user-password

    # Import host-specfic Home Manager modules
    {
      home-manager.users.hung.imports = with config.flake.modules.homeManager; [
        solstice
        hosts-git
        hosts-wacom
        programs-cressida
      ];
    }
  ];
in
{
  flake.nixosConfigurations.solstice = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    specialArgs = {
      inherit inputs;
    };

    modules = baseModules ++ hostModules;
  };
}
