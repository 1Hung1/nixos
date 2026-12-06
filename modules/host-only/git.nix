{
  flake.modules.homeManager.hosts-git = { osConfig, pkgs, ... }: {
    # Enable and setup git
    programs.git = {
      settings = {
        user.name = osConfig.flake.meta.owner.name;
        user.email = osConfig.flake.meta.owner.email;
        credential.helper = [
          ""
          "!${pkgs.writeShellScript "git-credential-github" ''
            if [ "$1" = get ]; then
              printf 'username=${osConfig.flake.meta.owner.git-name}\n'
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
