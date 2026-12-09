{ config, ... }:
let
  system-name = config.flake.meta.owner.system-name;
in
{
  flake.modules.nixos.hosts-wacom =
    {
      pkgs,
      config,
      inputs,
      ...
    }:
    {
      # Enable x11 displaylink driver
      services.xserver.videoDrivers = [
        "displaylink"
        "modesetting"
      ];

      # Install and enable displaylink packages
      hardware.graphics.extraPackages = [ pkgs.displaylink ];
      environment.systemPackages = [ pkgs.displaylink ];

      # Setup boot stuff
      boot = {
        extraModulePackages = [ config.boot.kernelPackages.evdi ];
        initrd.kernelModules = [ "evdi" ];
      };

      # Enable displaylink service
      systemd.services.displaylink-server = {
        enable = true;
        requires = [ "systemd-udevd.service" ];
        after = [ "systemd-udevd.service" ];
        wantedBy = [ "multi-user.target" ];
        serviceConfig = {
          Type = "simple";
          ExecStart = "${pkgs.displaylink}/bin/DisplayLinkManager";
          User = "root";
          Group = "root";
          Restart = "on-failure";
          RestartSec = 5;
        };
      };

      # Enable turning handwriting into text
      imports = [ inputs.handwrite-input.nixosModules.handwrite-input ];
      services.handwrite-input.enable = true;
      services.handwrite-input.users = [ system-name ];
    };
  # Setup Home Manager side
  flake.modules.homeManager.hosts-wacom = {
    programs.umbriel.settings = {
      input.tablet = {
        enabled = true;
        map_to_output = "DVI-I-1";
      };
      keybinds = {
        "Mod+R" = "spawn handwrite-input-client toggle";
      };
    };
  };
}
