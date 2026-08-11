# system/llm.nix
{ pkgs, ... }:
let
  qwen3-gguf = pkgs.fetchurl {
    url = "https://huggingface.co/unsloth/Qwen3-8B-GGUF/resolve/main/Qwen3-8B-Q4_K_M.gguf?download=true";
    name = "Qwen_Qwen3-8B-Q4_K_M.gguf";
    hash = "sha256-VP/6BQB46YQRZjnIPftktaptTNR04Biwdnd8Yyu8zM0=";
  };

  nomic-gguf = pkgs.fetchurl {
    url = "https://huggingface.co/nomic-ai/nomic-embed-text-v1.5-GGUF/resolve/main/nomic-embed-text-v1.5.Q8_0.gguf?download=true";
    name = "nomic-embed-text-v1.5.Q8_0.gguf";
    hash = "sha256-PiQ0IWSz2UmRupaS/cDdCOP9c2Lgqsw5appcVKVEw7c=";
  };

  # Оборачиваем файлы в директории — требование mistralrs
  qwen3-model-dir = pkgs.runCommand "qwen3-model-dir" {} ''
    mkdir -p $out
    ln -s ${qwen3-gguf} $out/Qwen_Qwen3-8B-Q4_K_M.gguf
  '';
  nomic-model-dir = pkgs.runCommand "nomic-model-dir" {} ''
    mkdir -p $out
    ln -s ${nomic-gguf} $out/nomic-embed-text-v1.5.Q8_0.gguf
  '';

  mistral-qwen = pkgs.writeShellScriptBin "mistral-qwen" ''
    exec ${pkgs.mistral-rs}/bin/mistralrs serve \
      --port 8080 \
      --host 127.0.0.1 \
      --no-ui \
      text \
      --model-id "${qwen3-model-dir}" \
      --format gguf \
      -f "Qwen_Qwen3-8B-Q4_K_M.gguf" \
      --pa-memory-fraction 0.5 \
      "$@"
  '';

  mistral-nomic = pkgs.writeShellScriptBin "mistral-nomic" ''
    exec ${pkgs.mistral-rs}/bin/mistralrs serve \
      --port 8081 \
      --host 127.0.0.1 \
      --no-ui \
      embedding \
      --model-id "${nomic-model-dir}" \
      --format gguf \
      -f "nomic-embed-text-v1.5.Q8_0.gguf" \
      "$@"
  '';
in
{
  environment.systemPackages = [
    pkgs.mistral-rs
    mistral-qwen
    mistral-nomic
  ];
}
