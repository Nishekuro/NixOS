{...}: {
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        email = "denj.n3.0@gmail.com";
        name = "nishekuro";
      };
      ui = {
        editor = "hx";
        diff-editor = ":builtin";
      };
    };
  };
}
