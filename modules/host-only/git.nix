{ config, ... }:
let
  inherit (config.flake.meta.owner) name email git-name;
in
{
  flake.modules.homeManager.hosts-git = { osConfig, pkgs, ... }: {
    # Enable and setup git
    programs.git = {
      settings = {
        user.name = name;
        user.email = email;
        credential.helper = [
          ""
          "!${pkgs.writeShellScript "git-credential-github" ''
            if [ "$1" = get ]; then
              printf 'username=${git-name}\\n'
              printf 'password='
              tr -d '\\r\\n' < ${osConfig.age.secrets.github-token.path}
              printf '\\n\\n'
            fi
          ''}"
        ];
      };
    };
  };
}
