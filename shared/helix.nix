{
  pkgs,
  ltex,
  ...
}: {
  programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      nil
      nixd
      alejandra
      markdown-oxide
      marksman
    ];

    settings = {
      editor = {
        indent-guides = {
          render = true;
          character = "▏"; # "▏" "│", "┊", "⸽", " "
          skip-levels = 1; # не рисовать нулевой уровень — чище
        };

        default-yank-register = "+";
        clipboard-provider = "wayland";
        color-modes = true;
        trim-trailing-whitespace = true;
        lsp.display-progress-messages = true;
        cursor-shape.insert = "bar";
        auto-save.after-delay.enable = true;
        soft-wrap.enable = true;
        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "error";
        };
      };
    };

    languages = {
      languages-server.ltex-ls-plus = {
        command = "${ltex.socket}/bin/ltex-socket";
        config.ltex = ltex.config;
      };
      language = [
        {
          name = "nix";
          auto-format = true;
          formatter.command = "alejandra";
          language-servers = ["nixd" "nil"];
        }
        {
          name = "markdown";
          language-servers = ["ltex-ls-plus"];
        }
      ];
    };
  };
}
