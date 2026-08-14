{
  services.syncthing = {
    enable = true;
    user = "n";
    openDefaultPorts = true;
    systemService = true;
    devices.rn10p.id = "RLPG6DZ-GBQNGEW-5GU5E2G-BCP52X6-E3ME3JW-26FEG5E-4P2VEPY-YTLXTQ7";
    # guiAddress = "";
    dataDir = "/home/n/.syncthing";
    configDir = "/home/n/.config";

    settings = {
      options = {
        urAccepted = 3;
        globalAnnounceEnabled = true;
        localAnnounceEnabled = true;
        relaysEnabled = true;
        startBrowser = false; # GUI в браузере не открывать
      };

      folders = {
        notes = {
          devices = ["rn10p"];
          path = "/home/n/notes";
          versioning.type = "staggered";
          ignorePatterns = [
            ".obsidian"
            ".trash"
            "*.canvas"
            "*.base"
          ];
        };
      };
    };
  };
}
