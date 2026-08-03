{ pkgs, ... }: {
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        decorations = "none";
        padding = { x = 2; y = 2; };
      };
      terminal.shell.program = "${pkgs.nushell}/bin/nu";
    };
  };
}
