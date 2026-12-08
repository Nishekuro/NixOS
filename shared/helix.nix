{pkgs, ...}: {
  programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      nil
      nixd
      alejandra
      wl-clipboard
      rust-analyzer
      rustfmt
      tinymist
      markdown-oxide
      marksman
      taplo
    ];

    settings = {
      editor = {
        default-yank-register = "+";
        clipboard-provider = "wayland";
        color-modes = true;
        trim-trailing-whitespace = true;
        lsp.display-progress-messages = true;
        cursor-shape.insert = "bar";
        auto-save.after-delay.enable = true;
        soft-wrap.enable = true;
        continue-comments = false;
        line-number = "relative";
        gutters.line-numbers.min-width = 2;
        gutters.layout = ["line-numbers" "spacer" "diff"];

        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "error";
        };

        indent-guides = {
          render = true;
          character = "▏";
          skip-levels = 1;
        };
      };
    };

    languages = {
      language-server = {
        tinymist = {
          command = "tinymist";
          config = {
            formatterProseWrap = "sentence";
            lint.enabled = true;
            lint.when = "onType";
            preview.background = {
              enabled = true;
              # typstExtraArgs = ["main.typ"];
              args = ["--data-plane-host=127.0.0.1:5001" "--invert-colors=never"];
            };
          };
        };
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
          language-servers = ["markdown-oxide" "ltex-ls-plus"];
        }
        {
          name = "rust";
          auto-format = true;
          formatter.command = "rustfmt";
          language-servers = ["rust-analyzer"];
        }
        {
          name = "typst";
          auto-format = true;
          # formatter.command = "typstyle";
          language-servers = ["tinymist" "ltex-ls-plus"];
          roots = ["flake.nix"];
        }
        {
          name = "toml";
          auto-format = true;
          language-servers = ["taplo"];
        }
      ];
    };
  };
}
