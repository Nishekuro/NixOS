{ pkgs, inputs, ... }: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";
  home.packages = [
    pkgs.julia-bin
  pkgs.aichat
    # inputs.niri-flake.packages.${pkgs.system}.niri-unstable
  ];
  services.syncthing = {
    enable = true;
  };
  programs.nushell.shellAliases = {
    BT = "bluetuith";
  };
  xdg.configFile."aichat/config.yaml".text = ''
    model: local-qwen:default
    clients:
      - type: openai-compatible
        name: local-qwen
        api_base: http://127.0.0.1:8080/v1
        models:
          - name: default
            max_input_tokens: 512
      - type: openai-compatible
        name: local-nomic
        api_base: http://127.0.0.1:8081/v1
        models:
          - name: default
            max_input_tokens: 512
    save: true
    keybindings: emacs
    wrap: no
    wrap_code: true
    highlight: true
  '';
}
