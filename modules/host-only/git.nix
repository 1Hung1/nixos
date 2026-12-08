{ config, ... }:
{
  flake.modules.homeManager.hosts-git = { osConfig, pkgs, ... }: {
    # Enable and setup git
    programs.git = {
      settings = {
        user.name = config.flake.meta.owner.system-name;
        user.email = config.flake.meta.owner.email;
        credential.helper = [
          ""
          "!${pkgs.writeShellScript "git-credential-github" ''
            if [ "$1" = get ]; then
              printf 'username=${config.flake.meta.owner.git-name}\n'
              printf 'password='
              tr -d '\r\n' < ${osConfig.age.secrets.github-token.path}
              printf '\n\n'
            fi
          ''}"
        ];
      };
    };
  };
}
