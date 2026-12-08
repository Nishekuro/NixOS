{
  pkgs,
  inputs,
  ...
}: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    clippy
    minicom
    typst
    bottom
    qbittorrent
    stix-two
    airshipper
    pdfcraft
    photocraft
    microfetch
    solidcraft
    anyrun-provider
    oculante
    celluloid
    wordcraft
    deckcraft
    gridcraft
    filmcraft
    soundcraft
    termusic
    amberol
    gapless
    rmpc
    wl-screenrec
    tt
    dua
    mindustry-wayland
  ];

  programs.ashell = {
    enable = true;
    systemd.enable = true;
    settings = {
      region = "ru-RU";
      language = "en-US";
      position = "Bottom";
      animations.enabled = true;
      appearance = {
        scale_factor = 1.2;
        font_name = "JetBrainsMono NFM";
        bar = {
          surface = "solid";
          radius = "none";
          margin = "none";
        };
      };
      modules = {
        left = ["Settings" "SystemInfo" "Tray" "Privacy"];
        center = ["MediaPlayer"];
        right = ["KeyboardLayout" "Tempo" "Notifications"];
      };
      settings = {
        keyboard_backlight_slider = true;
        battery_format = "IconAndPercentage";
        indicators = ["IdleInhibitor" "PowerProfile" "Audio" "Microphone" "Bluetooth" "Network" "Vpn" "Battery"];
      };
      system_info.indicators = [
        "Cpu"
        "Memory"
        "Temperature"
        {
          Disk = "/";
        }
      ];
      media_player.indicator_controls = {
        left = "PlayPause";
        middle = "Prev";
        right = "Next";
        scroll = "Volume";
      };
      tempo.weather_location = {City = "Krasnoyarsk";};
      keyboard_layout.labels = {
        "English (US)" = "EN";
        "Russian" = "RU";
      };
    };
  };

  programs.anyrun = {
    enable = true;
    config = {
      plugins = [
        "${pkgs.anyrun}/lib/libapplications.so"
        "${pkgs.anyrun}/lib/libshell.so"
      ];
      y.fraction = 0.3;
      width.fraction = 0.3;
      # height.fraction = 0.05;
      showResultsImmediately = true;
      closeOnClick = true;
      hidePluginInfo = true;
      maxEntries = 10;
    };
  };

  programs.yazi = {
    enable = true;
    enableNushellIntegration = true;
  };

  programs.vesktop = {
    enable = true;
    settings = {
      opener = {
        edit = [
          {
            run = ''hx "$@"'';
            block = true;
            for = "unix";
          }
        ];
      };
    };
  };

  services.playerctld.enable = true;
  services.mpd.enable = true;

  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "auto";
  };

  stylix.targets.zen-browser.enable = false;
  stylix.targets.zen-browser.profileNames = ["f51a9t3l.Default Profile"];
  stylix.targets.gtk.extraCss = ''
    window,
    window.background,
    window.csd,
    window.solid-csd,
    dialog,
    messagedialog,
    popover,
    popover.background,
    tooltip,
    headerbar,
    .titlebar,
    decoration,
    decoration:backdrop {
      border-radius: 0px;
      border-top-left-radius: 0px;
      border-top-right-radius: 0px;
      border-bottom-left-radius: 0px;
      border-bottom-right-radius: 0px;
    }

    decoration,
    decoration:backdrop,
    window.csd,
    window.csd:backdrop,
    .window-frame,
    .window-frame:backdrop {
      box-shadow: none;
      margin: 0px;
    }
  '';
}
