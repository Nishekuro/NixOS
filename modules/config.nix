{ inputs, self, ... }: {
  flake.nixosConfigurations.mbb = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      self.nixosModules.system
      inputs.home-manager.nixosModules.home-manager {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          users.n = self.homeModules.homeModule;
        };
      }
    ];
  };

  flake.nixosModules.system = { config, pkgs, ... }: {
    imports = [
      self.nixosModules.hardware
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "mbb";

  networking.wireless.iwd.enable = true;
  networking.networkmanager.enable = false;

  # Set your time zone.
  time.timeZone = "Asia/Irkutsk";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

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

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.n = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "video" ]; # Enable ‘sudo’ for the user.
  };

  programs.firefox.enable = true;
  programs.niri.enable = true;
  programs.amnezia-vpn.enable = true;

  environment.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };

  environment.systemPackages = with pkgs; [
    wget
    curl
    git
    # gcc
    # rust-analyzer
    # rustup
    alacritty
    wl-clipboard
    fuzzel
    bluetuith
    tinymist
    # clang
    helix
    arp-scan-rs
    brightnessctl
    # gcc-arm-embedded
    # pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc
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
  ];

  environment.variables.EDITOR = "helix";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.05";


  };

}
