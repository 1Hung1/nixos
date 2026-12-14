{
  flake.modules.homeManager.terminal = {
    # Enable and setup scm/source code management stuff
    programs = {
      git = {
        enable = true;
        settings = {
          alias = {
            a = "add";
            p = "push -v";
            pp = "pull -v";
            s = "status";
            c = "commit -m";
            co = "checkout -b";
          };
          init.defaultBranch = "main";
          core.quotepath = "off";
          push.autoSetupRemote = true;
        };
      };
      difftastic = {
        git.enable = true;
        enable = true;
      };
    };
  };
}
