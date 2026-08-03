{ pkgs, ... }: {
  programs.vscodium = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        foam.foam-vscode              # wiki-links, graph view
        julialang.language-julia      # Julia REPL, LSP, интерактивность
        # vscodevim.vim              # опционально: vim keybindings
        jjk.jjk
      ];

    };
  };
}
