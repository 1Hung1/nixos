{ lib, ... }:
let
  mkWorkspaceControls = lib.mergeAttrsList (
    map (
      n:
      let
        num = toString n;
      in
      {
        "Mod+${num}" = "workspace-switch --index ${num}";
        "Mod+Shift+${num}" = "window-move-to-workspace --index ${num}";
      }
    ) (lib.range 1 9)
  );
in
{
  flake.modules.homeManager.desktop = { inputs, ... }: {
    # Import umbriel Home Manager module
    imports = [ inputs.umbriel.homeModules.default ];

    # umbriel settings
    programs.umbriel = {
      enable = true;

      settings = {
        include.optional.files = [
          "~/.config/umbriel/noctalia.toml"
        ];

        # General settings
        general = {
          autostart = [ "noctalia" ];
          mod_key = "Super";
          xwayland = true;
          xwayland_native_resolution = true;
          show_cheatsheet = true;
          focus_on_activate = true;
          honor_restored_maximize = true;
        };

        # Appearance settings
        appearance = {
          prefer_no_csd = true;
          border_width = 4;
          corner_radius = 14;
          opaque_fullscreen = true;
          blur = {
            enabled = true;
            optimized = true;
            passes = 3;
            radius = 5;
            noise = 0.02;
            contrast = 0.9;
            saturation = 1.1;
            client_requests = false;
          };
          title_bar = {
            mode = "on";
            height = 30;
            font = "Lilex Nerd Font Mono 11";
            button_position = "right";
            buttons = [
              "minimize"
              "maximize"
              "close"
            ];
            button_corner_radius = -1;
          };
          shadow.enabled = false;
        };

        # Input settings
        input = {
          middle_click_paste = true;
          client_window_drag = true;
          keyboard.numlock_toggle = true;
          touchpad = {
            tap = true;
            natural_scroll = true;
            accel_profile = "flat";
            disable_while_typing = false;
            disable_on_external_mouse = false;
          };
        };

        # Keybind settings
        keybinds = {
          # Application keybinds
          "Mod+Return" = "spawn foot";
          "Mod+D" = "spawn noctalia msg panel-toggle launcher";
          "Mod+Q" = "window-close";
          "Ctrl+Alt+Delete" = "session-quit";
          "Mod+I" = "spawn noctalia msg settings-toggle";

          # Focus and movement keybinds
          "Alt+Tab" = "spawn noctalia msg window-switcher hold";
          "Mod+Up" = "window-focus-previous";
          "Mod+Down" = "window-focus-next";
          "Mod+Ctrl+F" = "window-toggle-maximize-to-edges";
          "Mod+Shift+F" = "window-toggle-fullscreen";
          "Mod+F" = "window-toggle-maximize";
          "Mod+O" = "overview-toggle";
          "Mod+V" = "spawn noctalia msg panel-toggle clipboard";

          # Screenshots
          "Print" = "spawn noctalia msg screenshot-region";
          "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
          "Mod+Print" = "spawn noctalia msg screenshot-region --annotate";
          "Mod+Alt+S" = "spawn noctalia msg screenshot-region --annotate";
        }
        // mkWorkspaceControls;

        # Layout settings
        layout = {
          mode = "stacking";
          gap = 6;
        };

        # Window and layer rules settings
        window_rule = [
          {
            blur = true;
            blur_optimized = true;
          }
          {
            match.title = "^notificationtoasts_.+_desktop";
            default_position = {
              x = 0;
              y = 0;
              anchor = "bottom_right";
            };
            default_focused = false;
            default_pinned = true;
          }
        ];
        layer_rule = [
          {
            match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
            blur = true;
            blur_ignore_alpha = 0.1;
            blur_popups = true;
            blur_optimized = false;
          }
        ];

        # Other settings
        environment = {
          ELECTRON_OZONE_PLATFORM_HINT = "auto";
          QT_QPA_PLATFORM = "wayland";
          QT_QPA_PLATFORMTHEME = "qtengine";
          QT_QPA_PLATFORMTHEME_QT6 = "qtengine";
          FROSTSTRAP_FORCE_WAYLAND = "1";
          SDL_VIDEODRIVER = "wayland";
        };
        screencast.disable_dynamic_confirmation = false;
      };
    };
  };
}
