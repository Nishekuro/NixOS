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
  nixpkgs.config.cudaSupport = true;
  nix.settings = {
    trusted-users = ["root" "n"];
    experimental-features = ["nix-command" "flakes"];
  };

  boot = {
    blacklistedKernelModules = ["nouveau"];
    kernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "hid-ite8291r3"];
    supportedFilesystems = ["ntfs" "exfat" "vfat"];
    extraModulePackages = [config.boot.kernelPackages.nvidiaPackages.stable];
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = "mbb";
    wireless.iwd.enable = true;
    networkmanager.enable = false;
    nameservers = ["1.1.1.1" "8.8.8.8"];
  };

  hardware = {
    graphics.enable = true;
    graphics.enable32Bit = true;
    bluetooth.enable = true;
    bluetooth.powerOnBoot = true;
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

    xwayland.enable = true;
    gamescope.enable = true;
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
    fuzzel
    bluetuith
    arp-scan-rs
    brightnessctl
    amnezia-vpn
    pcmanfm
    kicad-small
    git
    pciutils
    statix
    deadnix
    glow
    zola
    unzip
    vulkan-loader
    vulkan-tools
    git-lfs
    eza
    udiskie
    yazi
    virt-viewer
    mihomo
    usbutils
    kdePackages.okular
    img2pdf
    imagemagick
    alsa-utils
    wine
    steam-run
    gamescope
    ((mistral-rs.override {cudaCapability = "89";}).overrideAttrs (old: {
      env =
        (old.env or {})
        // {
          CUDA_COMPUTE_CAP = "89"; # candle-kernels и cudaforge читают именно её [92][129]
          CUDAFORGE_THREADS = "4"; # ограничение параллельных cicc [168]
        };
    }))
    llmfit
  ];

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 32768;
    }
  ];

  xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];

    config.common.default = ["gtk" "wlr"];
  };
}
