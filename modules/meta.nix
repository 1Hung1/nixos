{ lib, ... }:
{
  options.flake.meta = lib.mkOption {
    type = lib.types.anything;
  };

  config = {
    flake = {
      meta = {
        owner = {
          email = "legiahung.ny@gmail.com";
          name = "Hung Gia Le";
          git-name = "1Hung1";
          system-name = "hung";
        };
        stateVersion = "27.05";
      };
    };
  };
}
