{
  flake.modules.homeManager.solstice = {
    programs.umbriel = {
      enable = true;
      settings = {
        output = {
          "eDP-1" = {
            scale = 1;
            hdr = "auto";
            position = [
              0
              0
            ];
            direct_scanout = true;
            workspace_axis = "horizontal";
          };
          "HDMI-A-1" = {
            scale = 2;
            hdr = "on";
            position = [
              0
              (-1080)
            ];
            direct_scanout = true;
            workspace_axis = "horizontal";
          };
        };
        events = {
          lid_close = "umbriel msg output-disable eDP-1";
          lid_open = "umbriel msg output-enable eDP-1";
        };
      };
    };
  };
}
