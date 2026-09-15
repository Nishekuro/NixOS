{...}: {
  programs = {
    carapace = {
      enable = true;
      enableNushellIntegration = true;
    };

    direnv = {
      enable = true;
      silent = true;
      nix-direnv.enable = true;
      enableNushellIntegration = true;
      enableGitIntegration = true;
    };

    nushell = {
      enable = true;
      settings.show_banner = false;
      shellAliases = {
        BT = "bluetuith";
        # ask = "aichat";
        # qwen = "mistralrs serve --port 8080 --no-ui text -m Qwen/Qwen3-8B --isq q4k";
        # qwenE = "mistralrs serve --port 8081 -no-ui embedding -m Qwen/Qwen3-Embedding-0.6B --cpu";
      };

      extraConfig = ''
        $env.config.buffer_editor = "hx"
        $env.config.edit_mode = "helix"

        $env.ORIGINAL_PROMPT = $env.PROMPT_COMMAND

        $env.PROMPT_COMMAND = {||
          if not ("DIRENV_DIR" in $env) {
            do $env.ORIGINAL_PROMPT
          } else {
            let rel_path = $env.PWD | path relative-to  ($env.DIRENV_DIR | str substring 1..)

            let rel_path = if ($rel_path | is-empty)  {
              $rel_path
            } else {
              $"/($rel_path)"
            }

            $"($env.DIRENV_DIR | path basename)($rel_path)"
          }
        }
      '';
    };
  };
}
