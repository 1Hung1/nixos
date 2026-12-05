{
  flake.modules.nixos.hosts-secureboot =
    {
      lib,
      inputs,
      pkgs,
      ...
    }:
    {
      # Import lanzaboote module
      imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

      # Install sbctl
      environment.systemPackages = [ pkgs.sbctl ];

      # Disable systemd-boot (lanzaboote replaces it)
      boot.loader.systemd-boot.enable = lib.mkForce false;

      # Setup lanzaboote
      boot.lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
        configurationLimit = 4;

        # lanzaboote settings
        settings = ''
          {
            timeout = config.boot.loader.timeout;
            console-mode = config.boot.loader.systemd-boot.consoleMode;
            editor = config.boot.loader.systemd-boot.editor;
            default = "nixos-*";
          }
        '';

        # Setup measured boot
        measuredBoot = {
          enable = true;
          pcrs = [
            0
            4
            7
          ];
          autoCryptenroll = {
            enable = true;
            device = "/dev/nvme0n1p2";
          };
        };
      };
    };
}
