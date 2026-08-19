{pkgs, ...}: {
  programs.vscodium = {
    enable = true;
    profiles.default = {
      enableExtensionUpdateCheck = false;
      extensions = with pkgs.vscode-extensions; [
        julialang.language-julia # Julia REPL, LSP, интерактивность
        jjk.jjk
      ];
    };
  };
}
