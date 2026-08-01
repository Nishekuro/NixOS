{

  flake.nixosModules.hardware = { config, lib, pkgs, modulesPath, ... }: {
    imports =
      [ (modulesPath + "/installer/scan/not-detected.nix")
      ];

    boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "usb_storage" "usbhid" "sd_mod" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/ceaaf1db-5124-4eaf-a2e9-4c1217f9a12b";
        fsType = "btrfs";
        options = [ "subvol=@" ];
      };

    fileSystems."/home" =
      { device = "/dev/disk/by-uuid/ceaaf1db-5124-4eaf-a2e9-4c1217f9a12b";
        fsType = "btrfs";
        options = [ "subvol=@home" ];
      };

    fileSystems."/nix" =
      { device = "/dev/disk/by-uuid/ceaaf1db-5124-4eaf-a2e9-4c1217f9a12b";
        fsType = "btrfs";
        options = [ "subvol=@nix" ];
      };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/6544-DE3A";
        fsType = "vfat";
        options = [ "fmask=0022" "dmask=0022" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/fe3f4ddb-d4d3-4386-9f1a-2e2bcfc85929"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  };

}

