{pkgs, ...}: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    clippy
    minicom
    typst
    bottom
    wf-recorder
    qbittorrent
    stix-two
    airshipper
    pdfcraft
    photocraft
    microfetch
  ];

  programs.ashell = {
    enable = true;
    systemd.enable = true;
    settings = {
      position = "Bottom";
      appearance = {
        font_name = "JetBrainsMono NFM";
        bar.serface = "solid";
      };
      animations.enabled = true;
    };
  };

  programs.fuzzel = {
    enable = true;
  };
}
