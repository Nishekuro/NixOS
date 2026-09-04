{
  # Зависимости
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    zapret-discord-youtube.url = "github:kartavkun/zapret-discord-youtube";

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: let
    system = "x86_64-linux";
  in {
    nixosConfigurations.mbb = inputs.nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {inherit inputs;};
      modules = [
        ./system/system.nix
        ./system/hardware.nix
        # ./system/nh.nix
        ./system/niri.nix
        ./system/stylix.nix
        ./system/syncthing.nix
        ./system/zapret.nix
        # ./system/mistral-rs.nix

        {nixpkgs.overlays = [inputs.nix-vscode-extensions.overlays.default];}

        # Все ниже должно быть помещено в свои файлы в imports
        inputs.niri-flake.nixosModules.niri
        inputs.stylix.nixosModules.stylix
        inputs.zapret-discord-youtube.nixosModules.withTestTools
        inputs.home-manager.nixosModules.home-manager

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = {inherit inputs;};
            users.n = ./users/n.nix;

            sharedModules = [
              ./shared/shared.nix
              ./shared/alacritty.nix
              ./shared/helix.nix
              ./shared/jujutsu.nix
              ./shared/niri.nix
              ./shared/nu.nix
              ./shared/vscodium.nix
              ./shared/zen.nix
              ./shared/ltex-plus.nix
            ];
          };
        }
      ];
    };
  };
}
