{
  description = "NixOS Dendritic Config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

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
    import-tree.url = "github:vic/import-tree";
    wrapper-manager = {
      url = "github:viperML/wrapper-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ { flake-parts, nixpkgs, home-manager, niri-flake, stylix, zapret-discord-youtube, import-tree, wrapper-manager, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      flake.nixosConfigurations.mbb = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          niri-flake.nixosModules.niri
          home-manager.nixosModules.home-manager
          stylix.nixosModules.stylix
          zapret-discord-youtube.nixosModules.withTestTools
          (import-tree ./system)
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.n = import ./users/n.nix;
            home-manager.users.root = import ./users/root.nix;
            home-manager.sharedModules = [ (import-tree ./shared) ];
          }
        ];
      };
    };
}
