{
  pkgs,
  lib,
  ...
}: {
  stylix = {
    enable = true;
    enableReleaseChecks = false;
    base16Scheme = lib.mkDefault "${pkgs.base16-schemes}/share/themes/gruvbox-dark-soft.yaml";
    polarity = lib.mkDefault "dark";

    cursor = {
      package = pkgs.phinger-cursors;
      name = "phinger-cursors-light";
      size = 32;
    };

    fonts = {
      serif = {
        package = pkgs.liberation_ttf;
        name = "Liberation Serif";
      };
      sansSerif = {
        package = pkgs.inter;
        name = "Inter";
      };
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono NFM";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        terminal = 11.7;
        applications = 12;
        desktop = 12;
      };
    };
  };

  specialisation.light.configuration = {
    system.nixos.tags = ["light-theme"];
    stylix = {
      polarity = "light";
      base16Scheme = "${pkgs.base16-schemes}/share/themes/one-light.yaml";
    };
  };

  security.sudo.extraRules = [
    {
      users = ["n"];
      commands = [
        {
          command = "/nix/var/nix/profiles/system/specialisation/light/bin/switch-to-configuration";
          options = ["NOPASSWD"];
        }
        {
          command = "/nix/var/nix/profiles/system/bin/switch-to-configuration";
          options = ["NOPASSWD"];
        }
      ];
    }
  ];
}
