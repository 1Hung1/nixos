{ config, ... }:
{
  flake.modules.homeManager.hosts-git = {
    # Enable and setup git
    programs.git = {
      settings = {
        user.name = config.flake.meta.owner.git-name;
        user.email = config.flake.meta.owner.email;
      };
    };
  };
}
