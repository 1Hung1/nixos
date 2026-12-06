{
  flake.modules.nixos.user-password = { config, ... }: {
    users.users.${config.flake.meta.owner.system-name}.hashedPasswordFile =
      config.age.secrets.login-password-hash.path;
  };
}
