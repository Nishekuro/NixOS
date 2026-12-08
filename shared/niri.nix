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
        border.width = 0;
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
        }
      ];

      binds = {
        "Mod+T" = {
          action.spawn = ["alacritty"];
        };
        "Mod+D" = {
          action.spawn = ["anyrun"];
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

        "Mod+O" = {
          action.toggle-overview = [];
          repeat = false;
        };
        "Mod+Q" = {
          action.close-window = [];
          repeat = false;
        };

        "Mod+Left" = {action.focus-column-left = [];};
        "Mod+Down" = {action.focus-window-down = [];};
        "Mod+Up" = {action.focus-window-up = [];};
        "Mod+Right" = {action.focus-column-right = [];};
        "Mod+H" = {action.focus-column-left = [];};
        "Mod+J" = {action.focus-window-down = [];};
        "Mod+K" = {action.focus-window-up = [];};
        "Mod+L" = {action.focus-column-right = [];};

        "Mod+Ctrl+Left" = {action.move-column-left = [];};
        "Mod+Ctrl+Down" = {action.move-window-down = [];};
        "Mod+Ctrl+Up" = {action.move-window-up = [];};
        "Mod+Ctrl+Right" = {action.move-column-right = [];};
        "Mod+Ctrl+H" = {action.move-column-left = [];};
        "Mod+Ctrl+J" = {action.move-window-down = [];};
        "Mod+Ctrl+K" = {action.move-window-up = [];};
        "Mod+Ctrl+L" = {action.move-column-right = [];};

        "Mod+Shift+Left" = {action.focus-monitor-left = [];};
        "Mod+Shift+Down" = {action.focus-monitor-down = [];};
        "Mod+Shift+Up" = {action.focus-monitor-up = [];};
        "Mod+Shift+Right" = {action.focus-monitor-right = [];};
        "Mod+Shift+H" = {action.focus-monitor-left = [];};
        "Mod+Shift+J" = {action.focus-monitor-down = [];};
        "Mod+Shift+K" = {action.focus-monitor-up = [];};
        "Mod+Shift+L" = {action.focus-monitor-right = [];};
        "Mod+Shift+T" = {action.spawn-sh = ["theme-toggle"];};

        "Mod+Shift+Ctrl+Left" = {action.move-column-to-monitor-left = [];};
        "Mod+Shift+Ctrl+Down" = {action.move-column-to-monitor-down = [];};
        "Mod+Shift+Ctrl+Up" = {action.move-column-to-monitor-up = [];};
        "Mod+Shift+Ctrl+Right" = {action.move-column-to-monitor-right = [];};
        "Mod+Shift+Ctrl+H" = {action.move-column-to-monitor-left = [];};
        "Mod+Shift+Ctrl+J" = {action.move-column-to-monitor-down = [];};
        "Mod+Shift+Ctrl+K" = {action.move-column-to-monitor-up = [];};
        "Mod+Shift+Ctrl+L" = {action.move-column-to-monitor-right = [];};

        "Mod+U" = {action.focus-workspace-down = [];};
        "Mod+I" = {action.focus-workspace-up = [];};
        "Mod+Ctrl+U" = {action.move-column-to-workspace-down = [];};
        "Mod+Ctrl+I" = {action.move-column-to-workspace-up = [];};

        "Mod+Shift+U" = {action.move-workspace-down = [];};
        "Mod+Shift+I" = {action.move-workspace-up = [];};

        "Mod+BracketLeft" = {action.consume-or-expel-window-left = [];};
        "Mod+BracketRight" = {action.consume-or-expel-window-right = [];};

        "Mod+R" = {action.switch-preset-column-width = [];};
        "Mod+Shift+R" = {action.switch-preset-column-width-back = [];};
        "Mod+Ctrl+Shift+R" = {action.switch-preset-window-height = [];};
        "Mod+Ctrl+R" = {action.reset-window-height = [];};

        "Mod+F" = {action.maximize-column = [];};
        "Mod+Shift+F" = {action.fullscreen-window = [];};

        "Mod+Minus" = {action.set-column-width = ["-10%"];};
        "Mod+Equal" = {action.set-column-width = ["+10%"];};
        "Mod+Shift+Minus" = {action.set-window-height = ["-10%"];};
        "Mod+Shift+Equal" = {action.set-window-height = ["+10%"];};

        "Mod+Shift+E" = {action.quit = [];};
        "Ctrl+Alt+Delete" = {action.quit = [];};
        "Print" = {action.screenshot = {show-pointer = false;};};
        "Mod+Print" = {action.screenshot-screen = {show-pointer = false;};};

        "Mod+Alt+R" = {
          action.spawn = [
            "sh"
            "-c"
            "pkill -INT wf-recorder || wf-recorder -f ~/videos/recording-$(date +%s).mp4"
          ];
        };
      };
    };
  };
}
