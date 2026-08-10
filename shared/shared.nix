{ pkgs, inputs, ... }: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
  home.packages = [
    pkgs.julia-bin
    # inputs.niri-flake.packages.${pkgs.system}.niri-unstable
  ];
  services.syncthing = {
    enable = true;
  };
  programs.nushell.shellAliases = {
    BT = "bluetuith";
  };
}
