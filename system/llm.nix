{ pkgs, ... }:
let
  mistral-rs-cuda = pkgs.mistral-rs.override {
    acceleration = "cuda";
    cudaCapability = "8.9";
  };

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

  # Скачиваем tokenizer для nomic декларативно (build-time)
  nomic-tokenizer = pkgs.fetchurl {
    url = "https://huggingface.co/nomic-ai/nomic-embed-text-v1.5/resolve/main/tokenizer.json";
    name = "tokenizer.json";
    hash = "sha256-0kGmDV6PBMwbKz6e96SSGye/Um2fYFCrkPkmeh+eXGY="; # ← Оставь пустым, Nix сам вычислит и подскажет реальный хэш
  };

  qwen3-model-dir = pkgs.runCommand "qwen3-model-dir" {} ''
    mkdir -p $out
    ln -s ${qwen3-gguf} $out/Qwen_Qwen3-8B-Q4_K_M.gguf
  '';

  # Кладём tokenizer.json внутрь nomic-model-dir
  nomic-model-dir = pkgs.runCommand "nomic-model-dir" {} ''
    mkdir -p $out
    ln -s ${nomic-gguf} $out/nomic-embed-text-v1.5.Q8_0.gguf
    cp ${nomic-tokenizer} $out/tokenizer.json
  '';

mistral-qwen = pkgs.writeShellScriptBin "mistral-qwen" ''
  exec ${mistral-rs-cuda}/bin/mistralrs serve \
    --port 8080 \
    --host 127.0.0.1 \
    --no-ui \
    text \
    --model-id "${qwen3-model-dir}" \
    --format gguf \
    -f "Qwen_Qwen3-8B-Q4_K_M.gguf" \
    --dtype f16 \
    --device-layers "0:36" \
    --pa-context-len 512 \
    --max-seq-len 512 \
    "$@"
'';

mistral-nomic = pkgs.writeShellScriptBin "mistral-nomic" ''
  exec ${mistral-rs-cuda}/bin/mistralrs serve \
    --port 8081 \
    --host 127.0.0.1 \
    --no-ui \
    embedding \
    --model-id "${nomic-model-dir}" \
    --format gguf \
    -f "nomic-embed-text-v1.5.Q8_0.gguf" \
    --device-layers "0:2" \
    "$@"
'';

in
{
  environment.systemPackages = [
    mistral-rs-cuda
    mistral-qwen
    mistral-nomic
  ];
}
