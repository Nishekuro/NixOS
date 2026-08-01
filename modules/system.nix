{ config, pkgs, ... }:
{
  nixosConfigurations.default = { config, pkgs, ... }: {
    # Больше НЕ импортируем hardware.nix здесь

    # Загрузчик
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "mbb";
    networking.wireless.iwd.enable = true;
    networking.networkmanager.enable = false;

    time.timeZone = "Asia/Irkutsk";
    i18n.defaultLocale = "en_US.UTF-8";

    # Видео
    hardware.nvidia = {
      modesetting.enable = true;
      open = false;
      nvidiaSettings = false;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        nvidiaBusId = "PCI:6:0:0";
        amdgpuBusId = "PCI:1:0:0";
      };
    };
    hardware.opengl.enable = true;

    # Bluetooth
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    # Звук
    services.pipewire = {
      enable = true;
      pulse.enable = true;
      wireplumber.extraConfig = {
        "bluetooth" = {
          "monitor.bluez.properties" = {
            "bluez5.codecs" = [ "ldac" ];
          };
        };
      };
    };

    services.libinput.enable = true;

    # Пользователь
    users.users.n = {
      isNormalUser = true;
      extraGroups = [ "wheel" "audio" "video" ];
      initialPassword = "ваш_пароль";  # установите пароль
    };

    # Программы, которые включаются как модули NixOS
    programs.firefox.enable = true;
    programs.niri.enable = true;
    programs.amnezia-vpn.enable = true;

    # Переменные окружения
    environment.sessionVariables = {
      XDG_SESSION_TYPE = "wayland";
      QT_QPA_PLATFORM = "wayland";
      SDL_VIDEODRIVER = "wayland";
      CLUTTER_BACKEND = "wayland";
      NIXOS_OZONE_WL = "1";
      MOZ_ENABLE_WAYLAND = "1";
    };

    environment.variables.EDITOR = "helix";

    # Пакеты
    environment.systemPackages = with pkgs; [
      wget curl git
      alacritty wl-clipboard fuzzel bluetuith
      tinymist helix
      arp-scan-rs brightnessctl
      amnezia-vpn
      ironbar testdisk
      ltex-ls-plus typstyle tombi nil
      pcmanfm pinta kicad-small typst
    ];

    # Включаем flakes
    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    system.stateVersion = "26.05";
  };
}
