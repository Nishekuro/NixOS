{ pkgs, inputs, ... }: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
  home.packages = [
    inputs.niri-flake.packages.${pkgs.system}.niri-unstable
    pkgs.logseq
    pkgs.julia-bin
  ];
  services.syncthing = {
    enable = true;
  };
  programs.nushell.shellAliases = {
    BT = "bluetuith";
  };
}
