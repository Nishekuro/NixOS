{pkgs, ...}: {
  # Единый конфиг, экспортируемый в helix.nix и vscodium.nix.
  config = {
    enabled = ["typst" "markdown" "latex"]; # типы проверяемых файлов
    language = "ru-RU"; # поддержка "ru-RU" и "en-US" вместе

    # Словари исключений
    dictionary = {
      "ru-RU" = ["NixOS" "флейк" "дендритный"];
      "en-US" = ["NixOS" "flake" "dendritic"];
    };

    # Выключить правила проверки граматики
    disabledRules = {
      "en-US" = ["EN_QUOTES"];
      "ru-RU" = ["RU_QUOTES"];
    };
  };

  home.packages = [
    pkgs.ltex-ls-plus.override
    {
      jvmOptions = [
        "-Xms512m" # стартовый heap
        "-Xmx1024m" # потолок heap
        "-XX:+UseG1GC" # G1 сборщик мусора
        "-XX:+UseStringDeduplication" # дедупликация строк
        "-XX:+AlwaysPreTouch" # pre-touch heap, меньше latency
      ];
    }
  ];
}
