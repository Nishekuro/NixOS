{
  config,
  pkgs,
  ...
}: {
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm"];
  boot.extraModulePackages = [config.boot.kernelPackages.nvidiaPackages.stable];

  networking.hostName = "mbb";

  networking.wireless.iwd.enable = true;
  networking.networkmanager.enable = false;

  time.timeZone = "Asia/Krasnoyarsk";

  i18n.defaultLocale = "en_US.UTF-8";

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = false;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    prime = {
      offload = {
        enable = false;
        enableOffloadCmd = false;
      };
      nvidiaBusId = "PCI:1:0:0";
      amdgpuBusId = "PCI:6:0:0";
    };
  };
  hardware.graphics.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    wireplumber.extraConfig = {
      "bluetooth" = {
        "monitor.bluez.properties" = {
          "bluez5.codecs" = ["ldac"];
        };
      };
    };
  };

  nix.settings.trusted-users = ["root" "n"];
  services.libinput.enable = true;

  users.users.n = {
    isNormalUser = true;
    extraGroups = ["wheel" "audio" "video" "plugdev" "render" "boinc"];
  };

  programs = {
    amnezia-vpn.enable = true;
    nh = {
      enable = true;
      flake = "/home/n/.nixos";
    };
  };

  environment.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    JULIA_NUM_THREADS = "8";
  };

  environment.systemPackages = with pkgs; [
    wget
    curl
    fuzzel
    bluetuith
    arp-scan-rs
    brightnessctl
    amnezia-vpn
    pcmanfm
    pinta
    kicad-small
    git
    pciutils
    statix
    deadnix
    glow
    zola
    unzip
    (mistral-rs.override
      {
        acceleration = "cuda";
        cudaCapability = "8.9";
      })
  ];

  nix.settings.experimental-features = ["nix-command" "flakes"];

  system.stateVersion = "26.05";

  boot.supportedFilesystems = ["ntfs" "exfat"];

  boot.blacklistedKernelModules = ["nouveau"];

  nixpkgs.config = {
    allowUnfree = true;
    # cudaSupport = true;
  };

  services.xserver.videoDrivers = ["nvidia"];
  swapDevices = [
    {
      device = "/swapfile";
      size = 16384;
    }
    {
      device = "/swap-subvol/swapfile64";
      size = 65536;
    }
  ];

  boot.kernel.sysctl = {
    "vm.swappiness" = 100;
    "vm.overcommit_memory" = 2; # Не выделять больше, чем есть физически
    "vm.overcommit_ratio" = 90; # Использовать 90% RAM + swap
    "vm.min_free_kbytes" = 524288; # Резерв 512MB для ядра
  };
  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  systemd.oomd.enable = false;

  systemd.tmpfiles.rules = [
    "d /var/lib/boinc 0750 boinc boinc -"
  ];
}
