{ inputs, ... }:
{
  # Register the external flake-parts aspect here.
  imports = [
    inputs.discord-phoenix-nix.flakeModules.aspect
  ];

  # Define your host-specific Home Manager module.
  flake.modules.homeManager.hosts-discord = { inputs, ... }: {
    imports = [ inputs.self.modules.homeManager.discord-phoenix ];
    programs.discord-phoenix = {
      enable = true;
    };
  };
}
