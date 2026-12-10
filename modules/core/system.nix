{ config, ... }:
{
  flake.modules.nixos.system = { ... }: {
    # Set time zone and locale (change if needed)
    time.timeZone = "Asia/Ho_Chi_Minh";
    i18n.defaultLocale = "en_US.UTF-8";

    system.stateVersion = config.flake.meta.stateVersion;
  };
}
