{...}: {
  services.zapret-discord-youtube = {
    enable = true;
    configName = "general (ALT5)";
    gameFilter = "all";
    # youtubeWs = "disabled";
    ipv6 = false;

    listGeneral = [
      "googlevideo.com"
      "ytimg.com"
      "ggpht.com"
      "rutracker.org"
      "rutracker.net"
      "rutracker.nl"
    ];
    listExclude = [
      "cache.nixos.org"
      "cachix.org"
    ];
  };
}
