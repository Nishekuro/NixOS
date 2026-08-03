{
  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      editor = {
        default-yank-register = "+";
        clipboard-provider = "wayland";
        color-modes = true;
        trim-trailing-whitespace = true;
        lsp.display-progress-messages = true;
        cursor-shape.insert = "bar";
        auto-save.after-delay.enable = true;
        whitespace.render = "all";
        soft-wrap.enable = true;
        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "error";};
        };
    };
  };
}


# [language-server.rust-analyzer]
# command = "rust-analyzer"

# [language-server.ltex-ls-plus]
# command = "ltex-ls-plus"
# config.ltex.enabled = "typst"
# config.ltex.language = "ru-RU"
# config.ltex.additionalRules.motherTongue = "en-US"

# [language-server.tinymist]
# command = "tinymist"
# config.lint.enabled = true
# config.preview.background.enabled = true
# config.preview.background.args = [
#   "--data-plane-host=127.0.0.1:5000",
#   "--invert-colors=auto",
#   "--open",
# ]

# [[language]]
# name = "rust"
# language-servers = [ "rust-analyzer" ]

# [[language]]
# name = "toml"
# language-servers = [ "tombi" ]

# [[language]]
# name = "typst"
# language-servers = [
#   "tinymist",
#   "ltex-ls-plus",
# ]
# auto-format = true

