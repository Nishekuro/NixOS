{ ... }: {
  home.username = "n";
  home.homeDirectory = "/home/n";
  programs.nushell.shellAliases = {
    nrs = "sudo nixos-rebuild switch --flake /home/n/.nixos";
  };
}
