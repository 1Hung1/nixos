{ config, ... }:
{
  flake.modules.homeManager.hosts-git = {
    # set git host-only settings
    programs.git = {
      settings = {
        user.name = config.flake.meta.owner.git-name;
        user.email = config.flake.meta.owner.email;
      };
    };
  };
}
