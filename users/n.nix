{ ... }: {
  home.username = "n";
  home.homeDirectory = "/home/n";
  programs.bash.shellAliases.nrs = "sudo nixos-rebuild switch --flake ~/.nixos";
}
