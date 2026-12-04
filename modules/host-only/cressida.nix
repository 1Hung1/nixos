{
  flake.modules.homeManager.programs-cressida =
    { inputs, pkgs, ... }:
    {
      home.packages = [
        inputs.cressida.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
