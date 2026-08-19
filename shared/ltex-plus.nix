# shared/ltex-plus.nix
{pkgs, ...}: let
  ltexConfig = {
    enabled = ["typst" "markdown"];
    language = "ru-RU";
    dictionary."ru-RU" = ["NixOS" "флейк" "дендритный"];
    disabledRules."ru-RU" = ["RU_QUOTES"];
  };

  ltexPkg = pkgs.ltex-ls-plus.override {
    jvmOptions = [
      "-Xms512m"
      "-XX:+UseG1GC"
      "-XX:+UseStringDeduplication"
      "-XX:+AlwaysPreTouch"
    ];
  };
in {
  # --- HELIX ---
  programs.helix = {
    extraPackages = [ltexPkg];
    languages.language-server.ltex-ls = {
      # ИСПРАВЛЕНО: бинарник называется ltex-ls
      command = "ltex-ls";
      config.ltex = ltexConfig;
    };
  };

  # --- VSCODIUM ---
  programs.vscodium = {
    enable = true;
    # ИСПРАВЛЕНО: используем default, чтобы VSCodium подхватил конфиг без ручного переключения
    profiles.default = {
      enableExtensionUpdateCheck = false;
      extensions = with pkgs.vscode-extensions; [
        # valentjn.vscode-ltex # Каноничный и стабильный путь к LTeX+ в nixpkgs
        ltex-plus.vscode-ltex-plus
        foam.foam-vscode
      ];
      userSettings = {
        "ltex.ltex-ls.path" = "${ltexPkg}";
        "ltex.enabled" = ltexConfig.enabled;
        "ltex.language" = ltexConfig.language;
        "ltex.dictionary" = ltexConfig.dictionary;
        "ltex.disabledRules" = ltexConfig.disabledRules;
      };
    };
  };
}
