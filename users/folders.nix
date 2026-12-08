{config, ...}: let
  home = config.home.homeDirectory;
  xdgHidden = "${home}/.local/share/xdg";

  customDirs = [
    "books"
    "dev"
    "notes"
    "stud"
    "tmp"
    "wiki"
    "skills"
  ];
in {
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    documents = "${home}/docs";
    download = "${home}/dl";
    music = "${home}/music";
    pictures = "${home}/pics";
    videos = "${home}/vids";
    templates = "${home}/tmpls";

    # Ненужные в Niri папки прячем с глаз долой
    desktop = "${xdgHidden}/desktop";
    publicShare = "${xdgHidden}/public";

    # Ваши дополнительные папки регистрируем в XDG как пользовательские
    extraConfig = {
      XDG_BOOKS_DIR = "${home}/books";
      XDG_DEV_DIR = "${home}/dev";
      XDG_NOTES_DIR = "${home}/notes";
      XDG_STUD_DIR = "${home}/stud";
      XDG_WIKI_DIR = "${home}/wiki";
      XDG_TMP_DIR = "${home}/tmp";
      XDG_SKILLS_DIR = "${home}/skills";
    };
  };

  # 2. Гарантированное создание ваших папок при nh os switch
  home.file = builtins.listToAttrs (map (dir: {
      name = "${dir}/.keep";
      value = {text = "";};
    })
    customDirs);

  # 3. Переменные окружения (доступны в Nushell через $env.BOOKS_DIR и т.д.)
  home.sessionVariables = {
    BOOKS_DIR = "${home}/books";
    DEV_DIR = "${home}/dev";
    NOTES_DIR = "${home}/notes";
    STUD_DIR = "${home}/stud";
    WIKI_DIR = "${home}/wiki";
    TMP_DIR = "${home}/tmp";
    SKILLS_DIR = "${home}/skills";
  };

  # 4. Закладки в боковой панели файловых менеджеров и окнах выбора файлов
  gtk.gtk3.bookmarks = [
    "file://${home}/dev development"
    "file://${home}/stud studies"
    "file://${home}/notes notes"
    "file://${home}/skills skills"
    "file://${home}/books books"
    "file://${home}/dl downloads"
    "file://${home}/tmp tmp"
  ];
}
