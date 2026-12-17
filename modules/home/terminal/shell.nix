{
  flake.modules.homeManager.terminal = {
    # shell configuration
    programs = {
      zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
      };
      oh-my-posh = {
        enable = true;
        enableZshIntegration = true;
        useTheme = "hul10";
      };
    };
  };
}
