{ ... }: {
  programs = {
    carapace = {
      enable = true;
      enableNushellIntegration = true;
    };
    nushell = {
      enable = true;
      settings.show_banner = false;
    };
  };
}
