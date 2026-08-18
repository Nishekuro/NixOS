{pkgs, ...}: let
  ltexConfig = {
    enabled = ["typst" "markdown"]; # типы проверяемых файлов
    language = "ru-RU"; # приниманет не более одного языка

    # Словари исключений
    dictionary."ru-RU" = [
      "NixOS"
      "флейк"
      "дендритный"
    ];

    # Выключить правила проверки граматики
    disabledRules."ru-RU" = ["RU_QUOTES"];
  };

  ltexPkg = pkgs.ltex-ls-plus.override {
    jvmOptions = [
      "-Xms512m" # стартовый heap
      "-XX:+UseG1GC" # G1 сборщик мусора
      "-XX:+UseStringDeduplication" # дедупликация строк
      "-XX:+AlwaysPreTouch" # pre-touch heap, меньше latency
    ];
  };
in {
  programs.helix = {
    extraPackages = [ltexPkg];
    languages.language-server.ltex-ls-plus = {
      command = "ltex-ls-plus";
      config.ltex = ltexConfig;
    };
  };
}
# languages-server.ltex-ls-plus = {
#   command = "${ltex.socket}/bin/ltex-socket";
#   config.ltex = ltex.config;
# };

