{
  flake.modules.homeManager.terminal =
    {
      config,
      lib,
      ...
    }:
    let
      # Pad the label before the separator; Nerd Font icons occupy one cell.
      key =
        icon: label: "${icon}  ${label}${lib.strings.replicate (12 - builtins.stringLength label) " "}";
    in
    {
      programs.fastfetch = {
        enable = true;
        settings = {
          logo = {
            type = "file";
            source = "${config.xdg.configHome}/fastfetch/ascii.txt";
            color = {
              "1" = "cyan";
              "2" = "blue";
              "3" = "magenta";
            };
            padding = {
              left = 4;
              right = 2;
            };
          };
          display = {
            separator = "  ";
            color = {
              keys = "blue";
              title = "blue";
              separator = "bright_black";
            };
            size = {
              binaryPrefix = "iec";
              ndigits = 2;
            };
            percent = {
              type = [ "num" ];
              color = {
                green = "default";
                yellow = "default";
                red = "default";
              };
            };
          };
          modules = [
            {
              type = "title";
              color = {
                user = "cyan";
                at = "default";
                host = "magenta";
              };
              format = "{user-name-colored}{at-symbol-colored}{host-name-colored} ~";
            }
            {
              type = "os";
              key = key "" "System";
              format = "{pretty-name}";
            }
            {
              type = "kernel";
              key = key "" "Kernel";
              format = "{sysname} {release}";
            }
            {
              type = "cpu";
              key = key "" "CPU";
              format = "{name} @ {freq-max}";
            }
            {
              type = "cpu";
              key = key "" "Topology";
              format = "{cores-physical} cores, {cores-logical} threads";
            }
            {
              type = "shell";
              key = key "" "Shell";
              format = "{process-name}";
            }
            {
              type = "uptime";
              key = key "" "Uptime";
            }
            {
              type = "wm";
              key = key "" "Desktop";
              format = "{process-name} ({protocol-name})";
            }
            {
              type = "memory";
              key = key "󰍛" "Memory";
              format = "{used} / {total} ({percentage})";
            }
            {
              type = "disk";
              key = key "󱥎" "Storage (/)";
              folders = "/";
              format = "{size-used} / {size-total} ({size-percentage})";
            }
            {
              type = "custom";
              key = key "" "Colors";
              format = "{#31}  {#32}  {#33}  {#34}  {#35}  {#36}{#}";
            }
          ];
        };
      };

      xdg.configFile."fastfetch/ascii.txt".source = ./ascii.txt;
    };
}
