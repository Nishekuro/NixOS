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
      typstyle
      markdown-oxide
      marksman
      tombi
    ];

    settings = {
      editor = {
        indent-guides = {
          render = true;
          character = "▏";
          skip-levels = 1;
        };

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
        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "error";
        };
      };
    };

    languages = {
      language-server = {
        tinymist = {
          command = "tinymist";
          config = {
            formatterProseWrap = true;
            lint.enabled = true;
            projectResolution = "lockDatabase";
            outputPath = "$dir/$name";
            exportPdf = "never"; # Или "never", если принципиально нужен только ручной вызов
            preview.background = {
              enabled = true;
              args = ["--data-plane-host=127.0.0.1:5001" "--invert-colors=auto"];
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
        }
        {
          name = "toml";
          auto-format = true;
          language-servers = ["tombi"];
        }
      ];
    };
  };
}
