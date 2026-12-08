{pkgs, ...}: let
  julia = pkgs.julia; # 1.10.x: с LS ведёт себя предсказуемее
in {
  home.packages = [julia]; # REPL в терминале — тот же бинарь, что в редакторе

  programs.vscodium = {
    enable = true; # package = pkgs.vscodium по умолчанию
    profiles.default = {
      extensions = [pkgs.vscode-extensions.julialang.language-julia];
      enableExtensionUpdateCheck = false; # версии расширений задаёт nixpkgs, не маркетплейс
      userSettings = {
        "julia.executablePath" = "${julia}/bin/julia";
        "julia.languageServerExecutablePath" = "${julia}/bin/julia";
        "julia.useJuliaup" = false; # juliaup нет и не будет
        "julia.trace.server" = "verbose"; # временно: Output → Julia Language Server
        "[julia]" = {
          "editor.defaultFormatter" = "julialang.language-julia";
          "editor.formatOnSave" = true;
        };
        "julia.format.indent" = 4;
        "editor.renderLineHighlight" = "none";
        "workbench.panel.defaultLocation" = "bottom";
        "workbench.panel.alignment" = "right";
        "terminal.integrated.defaultLocation" = "view";
        "julia.enablePlotNavigator" = true;
        "terminal.integrated.defaultProfile.linux" = "nu";
        "terminal.integrated.profiles.linux" = {
          "nu" = {
            "path" = "nu";
          };
        };
      };
    };
  };
}
