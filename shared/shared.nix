{ pkgs, inputs, ... }: {
  programs.bash.enable = false;
  programs.nushell.enable = true;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
  home.packages = [
    inputs.niri-flake.packages.${pkgs.system}.niri-unstable
  ];
}
