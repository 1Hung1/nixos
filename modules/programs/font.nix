{
  flake.modules.nixos.programs-font =
    { pkgs, ... }:
    {
      fonts.enableDefaultPackages = false;

      fonts.packages = with pkgs; [
        dejavu_fonts
        freefont_ttf
        gyre-fonts
        liberation_ttf
        unifont
        noto-fonts-color-emoji
      ];
    };
}
