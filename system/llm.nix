{pkgs, ...}: let
  mistral-rs-cuda = pkgs.mistral-rs.override {
    acceleration = "cuda";
    cudaCapability = "8.9";
  };

  qwen3-gguf = pkgs.fetchurl {
    url = "https://huggingface.co/unsloth/Qwen3-8B-GGUF/resolve/main/Qwen3-8B-Q4_K_M.gguf?download=true";
    name = "Qwen3-8B-Q4_K_M.gguf";
    hash = "sha256-VP/6BQB46YQRZjnIPftktaptTNR04Biwdnd8Yyu8zM0=";
  };

  qwen3-model-dir = pkgs.runCommand "qwen3-model-dir" {} ''
    mkdir -p $out
    ln -s ${qwen3-gguf} $out/Qwen3-8B-Q4_K_M.gguf
  '';

  # === Embedding модель ===
  qwen3-embed-config = pkgs.fetchurl {
    url = "https://modelscope.cn/models/Qwen/Qwen3-Embedding-0.6B/resolve/master/config.json";
    name = "config.json";
    hash = "sha256-Wh6OsuwmZ317SC9xXwhlnCtevz/RpKDvrq8iCSJADyE=";
  };

  qwen3-embed-tokenizer = pkgs.fetchurl {
    url = "https://modelscope.cn/models/Qwen/Qwen3-Embedding-0.6B/resolve/master/tokenizer.json";
    name = "tokenizer.json";
    hash = "sha256-3vdvsIaXHHhnuCnCOiYmHjjZ104CE5JTs4rrnfi0tQo=";
  };

  qwen3-embed-weights = pkgs.fetchurl {
    url = "https://modelscope.cn/models/Qwen/Qwen3-Embedding-0.6B/resolve/master/model.safetensors";
    name = "model.safetensors";
    hash = "sha256-BDfkXJRWOwnhPLemRHj8QGlHqTyzSn4Fhw/I3NSOI/0=";
  };

  qwen3-embed-tokenizer-config = pkgs.fetchurl {
    url = "https://modelscope.cn/models/Qwen/Qwen3-Embedding-0.6B/resolve/master/tokenizer_config.json";
    name = "tokenizer_config.json";
    hash = "sha256-JTFT0HOM60xmjS7/lXcU3SvqC1bedyqf3M2Wy/UX5qA=";
  };

  # НОВЫЕ ФАЙЛЫ
  qwen3-embed-modules = pkgs.fetchurl {
    url = "https://modelscope.cn/models/Qwen/Qwen3-Embedding-0.6B/resolve/master/modules.json";
    name = "modules.json";
    hash = "sha256-Id2zA3pV6/RUnrXB3ETD8o8QtW7H8TNckv2Q5bMNiKw=";
  };

  qwen3-embed-pooling-config = pkgs.fetchurl {
    url = "https://modelscope.cn/models/Qwen/Qwen3-Embedding-0.6B/resolve/master/1_Pooling/config.json";
    name = "pooling-config.json";
    hash = "sha256-N78ZP6EB8ZEBv62cMdPrD3huJHt7Hly38AfXMO7R3b0=";
  };

  qwen3-embed-model-dir = pkgs.runCommand "qwen3-embed-model-dir" {} ''
    mkdir -p $out/1_Pooling
    cp ${qwen3-embed-config} $out/config.json
    cp ${qwen3-embed-tokenizer} $out/tokenizer.json
    cp ${qwen3-embed-weights} $out/model.safetensors
    cp ${qwen3-embed-tokenizer-config} $out/tokenizer_config.json
    cp ${qwen3-embed-modules} $out/modules.json
    cp ${qwen3-embed-pooling-config} $out/1_Pooling/config.json
  '';

  mistral-qwen = pkgs.writeShellScriptBin "mistral-qwen" ''
    exec ${mistral-rs-cuda}/bin/mistralrs serve \
      --port 8080 --host 127.0.0.1 --no-ui \
      text \
      --model-id "${qwen3-model-dir}" \
      --format gguf \
      -f "Qwen3-8B-Q4_K_M.gguf" \
      --dtype f16 \
      --device-layers "0:36" \
      --pa-context-len 2048 \
      --max-seq-len 2048 \
      "$@"
  '';

  mistral-qwen-embed = pkgs.writeShellScriptBin "mistral-qwen-embed" ''
    exec ${mistral-rs-cuda}/bin/mistralrs serve \
      --port 8081 --host 127.0.0.1 --no-ui \
      embedding \
      --model-id "${qwen3-embed-model-dir}" \
      --arch qwen3 \
      --format plain \
      --cpu \
      --isq 8 \
      --max-seq-len 512 \
      "$@"
  '';
in {
  environment.systemPackages = [
    mistral-rs-cuda
    mistral-qwen
    mistral-qwen-embed
  ];
}
