{
  config,
  pkgs,
  ...
}: {
  time.timeZone = "Asia/Krasnoyarsk";
  i18n.defaultLocale = "en_US.UTF-8";
  system.stateVersion = "26.05";
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.cudaSupport = true;
  nix.settings = {
    trusted-users = ["root" "n"];
    experimental-features = ["nix-command" "flakes"];
  };

  home-manager.backupFileExtension = "backup";

  boot = {
    blacklistedKernelModules = [
      "nouveau"
      "clevo_wmi"
      "clevo_acpi"
    ];
    kernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "hid-ite8291r3"];
    supportedFilesystems = ["ntfs" "exfat" "vfat"];
    extraModulePackages = [config.boot.kernelPackages.nvidiaPackages.stable];
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = "mbb";

    networkmanager = {
      enable = true;
      connectionConfig = {
        "ipv4.ignore-auto-dns" = true;
        "ipv6.ignore-auto-dns" = true;
        "ipv4.dns" = "1.1.1.1;8.8.8.8;";
        "ipv6.dns" = "2606:4700:4700::1111;2001:4860:4860::8888;";
      };
    };
  };

  hardware = {
    tuxedo-drivers.enable = true;
    graphics.enable = true;
    graphics.enable32Bit = true;
    sane.enable = true;
    sane.extraBackends = [pkgs.hplipWithPlugin];
    printers.ensureDefaultPrinter = "HP_M1132";
    printers.ensurePrinters = [
      {
        name = "HP_M1132";
        model = "HP/hp-laserjet_professional_m1132_mfp.ppd.gz";
        deviceUri = "hp:/usb/HP_LaserJet_Professional_M1132_MFP?serial=000000000QH4HKGNPR1a";
        description = "HP LaserJet Professional M1132 MFP";
      }
    ];

    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings.General.Experimental = true;
    };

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

  security.pam.services.greetd.enableGnomeKeyring = true;

  services = {
    resolved.enable = true;
    udisks2.enable = true;
    libinput.enable = true;
    xserver.videoDrivers = ["nvidia"];
    udev.packages = [pkgs.probe-rs-tools];
    zerotierone.enable = true;
    upower.enable = true;
    dbus.packages = [pkgs.iwd];

    greetd = {
      enable = true;
      settings = {
        initial_session = {
          user = "n";
          command = "niri-session";
        };
        default_session = {
          user = "n";
          command = "niri-session";
        };
      };
    };

    printing.enable = true;
    printing.drivers = [pkgs.hplipWithPlugin];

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
    extraGroups = ["wheel" "audio" "video" "plugdev" "render" "boinc" "lp" "scanner" "libvirtd" "networkmanager"];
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

    xwayland.enable = true;
    gamescope.enable = true;

    niri.enable = true;
    niri.package = pkgs.niri;
    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run.override {
        extraPkgs = pkgs: [pkgs.haskellPackages.libfuse3];
      };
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

    SANE_DEFAULT_DEVICE = "hpaio:/usb/HP_LaserJet_Professional_M1132_MFP?serial=000000000QH4HKGNPR1a";
  };

  environment.systemPackages = with pkgs; [
    wget
    curl
    bluetui
    arp-scan-rs
    brightnessctl
    amnezia-vpn
    git
    statix
    deadnix
    glow
    zola
    unzip
    vulkan-loader
    vulkan-tools
    git-lfs
    udiskie
    mihomo
    usbutils
    img2pdf
    imagemagick
    alsa-utils
    wine
    steam-run
    gamescope
    llmfit
    ripgrep
    openrgb-with-all-plugins
    # (mistral-rs.override
    #   {
    #     cudaPackages = pkgs.cudaPackages_13_2;
    #     cudaCapability = "89";
    #   })
    # (
    #   thunderbird.override
    #   {cudaSupport = false;}
    # )
  ];

  swapDevices = [
    {
      device = "/swapfile";
      size = 32768;
    }
  ];

  xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];

    config.common.default = ["gtk" "wlr"];
  };
}
