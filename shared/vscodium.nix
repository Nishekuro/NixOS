{ pkgs, ... }: {
  programs.vscodium = {
    enable = true;
    profiles.default = {
      enableExtensionUpdateCheck = false;
      extensions = with pkgs.vscode-extensions; [
        foam.foam-vscode              # wiki-links, graph view
        julialang.language-julia      # Julia REPL, LSP, интерактивность
        # vscodevim.vim              # опционально: vim keybindings
        jjk.jjk
      ];

    };
  };
}
