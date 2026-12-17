{
  flake.modules.homeManager.terminal = {
    # setup scm/source code management stuff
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
          };
          init.defaultBranch = "main";
          core.quotepath = "off";
          push.autoSetupRemote = true;
        };
      };
      difftastic = {
        enable = true;
        git.enable = true;
      };
    };
  };
}
