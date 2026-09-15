{
  config,
  pkgs,
  inputs,
  ...
}: {
  time.timeZone = "Asia/Krasnoyarsk";
  i18n.defaultLocale = "en_US.UTF-8";
  system.stateVersion = "26.05";
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    trusted-users = ["root" "n"];
    experimental-features = ["nix-command" "flakes"];
    substituters = [
      "https://cache.nixos.org"
      "https://veloren-nix.cachix.org"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "veloren-nix.cachix.org-1:zokfKJqVsNV6kI/oJdLF6TYBdNPYGSb+diMVQPn/5Rc="
    ];
  };

  boot = {
    blacklistedKernelModules = ["nouveau"];
    kernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "hid-ite8291r3"];
    supportedFilesystems = ["ntfs" "exfat" "vfat"];
    extraModulePackages = [config.boot.kernelPackages.nvidiaPackages.stable];
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernel.sysctl = {
      "vm.swappiness" = 100;
      "vm.overcommit_memory" = 2;
      "vm.overcommit_ratio" = 90;
      "vm.min_free_kbytes" = 524288;
    };
  };

  networking = {
    hostName = "mbb";
    wireless.iwd.enable = true;
    networkmanager.enable = false;
    nameservers = ["1.1.1.1" "8.8.8.8"];
  };

  hardware = {
    graphics.enable = true;
    bluetooth.enable = true;
    bluetooth.powerOnBoot = true;
    nvidia = {
      modesetting.enable = true;
      open = false;
      nvidiaSettings = false;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      prime = {
        offload.enable = false;
        offload.enableOffloadCmd = false;
        nvidiaBusId = "PCI:1:0:0";
        amdgpuBusId = "PCI:6:0:0";
      };
    };
  };

  services = {
    resolved.enable = true;
    udisks2.enable = true;
    libinput.enable = true;
    xserver.videoDrivers = ["nvidia"];

    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      wireplumber.extraConfig = {
        "bluetooth" = {
          "monitor.bluez.properties" = {
            "bluez5.codecs" = ["ldac"];
          };
        };
      };
    };

    qbittorrent = {
      enable = true;
      user = "n";
      group = "users";
    };
  };

  users.users.n = {
    isNormalUser = true;
    extraGroups = ["wheel" "audio" "video" "plugdev" "render" "boinc" "lp" "scanner" "libvirtd"];
  };
  users.groups.libvirtd.members = ["n"];

  virtualisation = {
    libvirtd = {
      enable = true;
    };
  };

  programs = {
    amnezia-vpn.enable = true;
    nh = {
      enable = true;
      flake = "/home/n/.nixos";
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        gfortran.cc.lib
        gfortran
      ];
    };
    virt-manager = {
      enable = true;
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

    WGPU_BACKEND = "vulkan";
    WEBKIT_DISABLE_DMABUF_RENDERER = "1";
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
    # (mistral-rs.override
    #   {
    #     acceleration = "cuda";
    #     cudaCapability = "8.9";
    #   })
    vulkan-loader
    vulkan-tools
    git-lfs
    eza
    udiskie
    yazi
    virt-viewer
  ];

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

  systemd.oomd.enable = false;
  systemd.tmpfiles.rules = ["d /var/lib/boinc 0750 boinc boinc -"];

  xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-wlr pkgs.xdg-desktop-portal-gtk];
    config.common.default = "*";
  };
}
