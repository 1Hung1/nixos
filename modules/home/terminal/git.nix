{
  flake.modules.homeManager.terminal = {
    # Enable and setup git
    programs.git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        push.autoSetupRemote = true;
      };
    };
  };
}
