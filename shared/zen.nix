{ inputs, ... }: {
  imports = [ inputs.zen-browser.homeModules.twilight ];
  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    # Правильное имя опции для политик — "policies"
    policies = {
      DisableAppUpdate = true;
      DisableTelemetry = true;

      ExtensionSettings = {
        "{eb8c4a94-e603-49ef-8e81-73d3c4cc04ff}" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/gruvbox-dark-theme/latest.xpi";
        };
      };
    };
  };
}
