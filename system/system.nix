{ lib, config, pkgs, ... }: {
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.nvidiaPackages.stable ];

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
          "bluez5.codecs" = [ "ldac" ];
        };
      };
    };
  };

  nix.settings.trusted-users = [ "root" "n" ];
  services.libinput.enable = true;

  users.users.n = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "video" "plugdev" "render" ];  };

  services.xserver.videoDrivers = [ "nvidia" ];
  programs.firefox.enable = true;
  programs.amnezia-vpn.enable = true;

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
    wl-clipboard
    fuzzel
    bluetuith
    tinymist
    arp-scan-rs
    brightnessctl
    amnezia-vpn
    ironbar
    testdisk
    ltex-ls-plus
    typstyle
    tombi
    nil
    pcmanfm
    pinta
    kicad-small
    typst
    git
    pciutils
    (writeShellScriptBin "nvidia-offload" ''
      export __NV_PRIME_RENDER_OFFLOAD=1
      export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
      export __GLX_VENDOR_LIBRARY_NAME=nvidia
      export __VK_LAYER_NV_optimus=NVIDIA_only
      exec "$@"
    '')
  ];

  environment.variables.EDITOR = "helix";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.05";

  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  boot.blacklistedKernelModules = [ "nouveau" ];

  nixpkgs.config.allowUnfree = true;

}
