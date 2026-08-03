{ pkgs, lib, ... }:

{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda.overrideAttrs (oldAttrs: {
      # Добавляем полный CUDA toolkit с nvcc
      nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [
        pkgs.cudaPackages.cuda_nvcc
        pkgs.cudaPackages.cuda_cudart
        pkgs.cudaPackages.cuda_cccl
        pkgs.cudaPackages.libcublas
      ];
    });

    environmentVariables = {
      OLLAMA_HOST = "127.0.0.1:11434";
      OLLAMA_KEEP_ALIVE = "10m";
      __NV_PRIME_RENDER_OFFLOAD = "1";
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    };
  };

  environment.systemPackages = [ pkgs.ollama ];
}
