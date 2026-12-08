{pkgs, ...}: let
  # Путь к схемам GSettings, чтобы не было ошибки "No schemas installed"
  schemaPath = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}";

  themeToggle = pkgs.writeShellScriptBin "theme-toggle" ''
    export XDG_DATA_DIRS="${schemaPath}:$XDG_DATA_DIRS"

    if grep -q "light-theme" /run/current-system/nixos-version; then
      sudo /nix/var/nix/profiles/system/bin/switch-to-configuration test
      ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
    else
      sudo /nix/var/nix/profiles/system/specialisation/light/bin/switch-to-configuration test
      ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
    fi

    # Мгновенный перезапуск панели ashell для применения новых цветов
    systemctl --user restart ashell.service
  '';
in {
  home.username = "n";
  home.homeDirectory = "/home/n";

  home.packages = [themeToggle];
  imports = [
    ./folders.nix
  ];
}
