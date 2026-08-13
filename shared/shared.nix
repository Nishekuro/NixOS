{ pkgs, ... }: {
  programs.bash.enable = false;
  programs.home-manager.enable = true;
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    julia-bin
    aichat
  ];

  programs.nushell.shellAliases = {
    BT = "bluetuith";
    ask = "aichat";
  };

xdg.configFile."aichat/config.yaml".text = ''
  model: local-qwen:default
  clients:
    - type: openai-compatible
      name: local-qwen
      api_base: http://127.0.0.1:8080/v1
      models:
        - name: default
          max_input_tokens: 2048

    # Embedding модель с явным типом
    - type: openai-compatible
      name: local-embed
      api_base: http://127.0.0.1:8081/v1
      models:
        - name: default
          type: embedding
          max_input_tokens: 512

  # RAG configuration
  rag_embedding_model: local-embed:default
  rag_top_k: 5
  rag_chunk_size: 800
  rag_chunk_overlap: 100

  rag_template: |
    Ответь на вопрос, используя контекст. (запрос и контекст внутри XML-тегов)

    <context>
    __CONTEXT__
    </context>

    <rules>
    - Если не знаешь ответа, скажи об этом.
    - Если не уверен, попроси уточнения.
    - Отвечай на том же языке, что и вопрос.
    - Отвечай кратко, без воды.
    - Если ответ не в контексте, но ты знаешь — объясни это и дай свой ответ.
    - Не используй XML-теги в ответе.
    </rules>

    <user_query>
    __INPUT__
    </user_query>

  document_loaders:
    pdf: 'pdftotext $1 -'
    docx: 'pandoc --to plain $1'

  save: true
  keybindings: emacs
  wrap: no
  wrap_code: true
  highlight: true
  stream: true
  system_prompt: "/no_think Ты лаконичный ассистент. Отвечай коротко, по делу."

  roles:
    - name: code
      prompt: "/no_think Ты senior разработчик. Давай только код и краткие пояснения."
    - name: nixos
      prompt: "/no_think Ты NixOS-эксперт. Давай только декларативные конфиги."
    - name: rust
      prompt: "/no_think Ты Rust-эксперт. Идиоматичный код, zero-cost абстракции."
'';
}
