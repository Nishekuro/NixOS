{ self, inputs, ... }: {

  flake.homeConfigurations.n = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = import inputs.nixpkgs { system = "x86_64-linux"; };
    modules = [
      self.homeModules.homeModule
      {
        home.username = "n";
        home.homeDirectory = "/home/n";
      }
    ];
  };

  flake.homeModules.homeModule = { pkgs, ... }: {
    programs.bash.enable = true;
    programs.bash.shellAliases.ll = "ls -l";

    home.packages = [ pkgs.hello ];
    home.stateVersion = "26.05";
  };

}
