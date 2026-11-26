{
  inputs,
  pkgs,
  ...
}: {
  # nixpkgs.overlays = [ inputs.niri-flake.overlays.niri ];
  programs.niri = {
    enable = true;
    # package = inputs.niri-flake.packages.${pkgs.system}.niri-unstable;
    package = pkgs.niri;
  };
}
