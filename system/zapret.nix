{ config, lib, pkgs, ... }:

{
  services.zapret-discord-youtube = {
    enable = true;
    configName = "general(ALT)";

    gameFilter = "null";

    listExclude = [ "ubisoft.com" "origin.com" ];
  };
}
