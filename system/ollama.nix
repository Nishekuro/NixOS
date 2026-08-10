{ config, pkgs, ... }:

{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;   # ← вместо acceleration
    environmentVariables = {
      OLLAMA_HOST = "127.0.0.1:11434";
      OLLAMA_NUM_PARALLEL = "1";
      OLLAMA_MAX_LOADED_MODELS = "1";
      CUDA_VISIBLE_DEVICES = "0";   # гарантирует использование дискретной NVIDIA
    };
  };

  environment.systemPackages = with pkgs; [ ollama config.hardware.nvidia.package ];
}
