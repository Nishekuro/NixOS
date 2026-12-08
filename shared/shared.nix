{pkgs, ...}: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    clippy
    minicom
    typst
    bottom
    wf-recorder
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
    kooha
    wordcraft
    deckcraft
    gridcraft
    filmcraft
    soundcraft
  ];

  programs.ashell = {
    enable = true;
    systemd.enable = true;
    settings = {
      region = "ru-RU";
      language = "en-US";
      position = "Bottom";
      appearance = {
        font_name = "JetBrainsMono NFM";
        bar = {
          surface = "solid";
          radius = "none";
          margin = "none";
        };
      };
      animations.enabled = true;
      modules = {
        left = ["Settings" "SystemInfo" "Tray" "Privacy"];
        center = ["MediaPlayer"];
        right = ["KeyboardLayout" "Tempo" "Notifications"];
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
  };

  stylix.targets.zen-browser.enable = false;
  stylix.targets.zen-browser.profileNames = ["f51a9t3l.Default Profile"];
  stylix.targets.gtk.extraCss = ''
    /* Убираем скругления углов у всех окон, панелей и всплывающих элементов */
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

    /* Убираем внешние тени (CSD) и невидимые отступы вокруг окон */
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
