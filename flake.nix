{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    niri-flake.url = "github:sodiboo/niri-flake";
    niri-flake.inputs.nixpkgs.follows = "nixpkgs";

    stylix.url = "github:nix-community/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";

    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser.inputs.home-manager.follows = "home-manager";

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";
    nix-vscode-extensions.inputs.nixpkgs.follows = "nixpkgs";

    zapret-discord-youtube.url = "github:kartavkun/zapret-discord-youtube";
    zapret-discord-youtube.inputs.nixpkgs.follows = "nixpkgs";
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
        ./system/stylix.nix
        ./system/syncthing.nix
        ./system/fonts.nix
        ./system/zapret.nix

        {nixpkgs.overlays = [inputs.nix-vscode-extensions.overlays.default];}

        inputs.zapret-discord-youtube.nixosModules.withTestTools
        inputs.niri-flake.nixosModules.niri
        inputs.stylix.nixosModules.stylix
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
