{
  flake.modules.homeManager.host-programs = { inputs, pkgs, ... }: {
    home.packages = with pkgs; [
      inputs.cressida.packages.${pkgs.stdenv.hostPlatform.system}.default
      bitwarden-desktop
    ];
  };
}
