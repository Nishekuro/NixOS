{pkgs, ...}: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    clippy
    minicom
    typst
    bottom
    discord
    wf-recorder
    qbittorrent
    stix-two
    airshipper
  ];
}
