{...}: {
  programs.niri = {
    # enable = true;
    settings = {
      input = {
        keyboard.xkb = {
          layout = "us,ru";
          options = "grp:win_space_toggle";
        };
        touchpad = {
          tap = true;
          natural-scroll = true;
        };
        mouse.enable = true;
        focus-follows-mouse = {
          enable = true;
        };
      };

      layout = {
        gaps = 0;
        empty-workspace-above-first = true;
        focus-ring.enable = false;
        # focus-ring.width = 1;
        border.enable = false;
        shadow.enable = false;

        preset-column-widths = [
          {proportion = 0.4;}
          {proportion = 0.5;}
          {proportion = 0.6;}
        ];
      };

      animations = {
        enable = true;
      };

      gestures = {
        hot-corners = {
          enable = false;
        };
      };

      overview.workspace-shadow.enable = false;

      workspaces = {
        "2" = {name = "main";};
        "3" = {name = "codium";};
      };

      spawn-at-startup = [
        {command = ["zen-beta"];}
        {command = ["alacritty"];}
      ];

      window-rules = [
        {
          matches = [{app-id = "Alacritty";}];
          open-on-workspace = "main";
          default-column-width = {proportion = 0.4;};
        }
        {
          matches = [{app-id = "zen-beta";}];
          open-on-workspace = "main";
          default-column-width = {proportion = 0.6;};
          default-window-height = {proportion = 1.0;};
          shadow.enable = false;
        }
        {
          matches = [{app-id = "codium";}];
          open-on-workspace = "codium";
          default-column-width = {proportion = 1.0;};
          geometry-corner-radius = {
            top-left = 0.0;
            top-right = 0.0;
            bottom-left = 0.0;
            bottom-right = 0.0;
          };
          clip-to-geometry = true;
        }
      ];

      binds = {
        "Mod+T" = {
          action.spawn = ["alacritty"];
        };
        "Mod+D" = {
          action.spawn = ["anyrun"];
        };

        "Mod+O" = {
          action.toggle-overview = [];
          repeat = false;
        };
        "Mod+Q" = {
          action.close-window = [];
          repeat = false;
        };

        "Mod+Shift+T" = {
          action.spawn-sh = ["theme-toggle"];
        };

        "XF86AudioRaiseVolume" = {
          action.spawn-sh = ["wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0"];
          allow-when-locked = true;
        };
        "XF86AudioLowerVolume" = {
          action.spawn-sh = ["wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-"];
          allow-when-locked = true;
        };
        "XF86AudioMute" = {
          action.spawn-sh = ["wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"];
          allow-when-locked = true;
        };
        "XF86AudioMicMute" = {
          action.spawn-sh = ["wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"];
          allow-when-locked = true;
        };

        "XF86MonBrightnessUp" = {
          action.spawn = ["brightnessctl" "--class=backlight" "set" "+5%"];
          allow-when-locked = true;
        };
        "XF86MonBrightnessDown" = {
          action.spawn = ["brightnessctl" "--class=backlight" "set" "5%-"];
          allow-when-locked = true;
        };

        "Mod+Left" = {action.focus-column-left = [];};
        "Mod+Right" = {action.focus-column-right = [];};
        "Mod+Down" = {action.focus-workspace-down = [];};
        "Mod+Up" = {action.focus-workspace-up = [];};
        "Mod+H" = {action.focus-column-left = [];};
        "Mod+L" = {action.focus-column-right = [];};
        "Mod+J" = {action.focus-workspace-down = [];};
        "Mod+K" = {action.focus-workspace-up = [];};

        "Mod+Ctrl+Left" = {action.move-column-left = [];};
        "Mod+Ctrl+Right" = {action.move-column-right = [];};
        "Mod+Ctrl+Down" = {action.move-column-to-workspace-down = [];};
        "Mod+Ctrl+Up" = {action.move-column-to-workspace-up = [];};
        "Mod+Ctrl+H" = {action.move-column-left = [];};
        "Mod+Ctrl+L" = {action.move-column-right = [];};
        "Mod+Ctrl+J" = {action.move-column-to-workspace-down = [];};
        "Mod+Ctrl+K" = {action.move-column-to-workspace-up = [];};

        "Mod+R" = {action.switch-preset-column-width = [];};
        "Mod+Shift+R" = {action.switch-preset-column-width-back = [];};

        "Mod+F" = {action.maximize-column = [];};
        "Mod+Shift+F" = {action.fullscreen-window = [];};

        "Print" = {action.screenshot = {show-pointer = false;};};
        "Mod+Print" = {action.screenshot-screen = {show-pointer = false;};};
      };
    };
  };
}
