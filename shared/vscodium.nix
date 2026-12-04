{pkgs, ...}: let
  juliaWrapped = pkgs.writeShellScriptBin "julia" ''
    export LD_LIBRARY_PATH="''${NIX_LD_LIBRARY_PATH:-/run/current-system/sw/share/nix-ld/lib}:$LD_LIBRARY_PATH"
    exec ${pkgs.julia}/bin/julia "$@"
  '';
in {
  home.packages = [
    juliaWrapped
    pkgs.cmake
    pkgs.pkg-config
  ];

  programs.vscodium = {
    enable = true;
    profiles.default = {
      enableExtensionUpdateCheck = false;
      extensions = with pkgs.vscode-extensions; [
        julialang.language-julia
        jjk.jjk
      ];
      userSettings = {
        "julia.executablePath" = "${juliaWrapped}/bin/julia";
        "julia.useJuliaup" = false;
        "telemetry.telemetryLevel" = "all";
        "julia.enableTelemetry" = true;
        "julia.symbolCacheDownload" = true;
        "julia.environmentPath" = ".";
        # "julia.usePlotPane" = false;

        "terminal.integrated.defaultProfile.linux" = "nushell";
      };
    };
  };
}
