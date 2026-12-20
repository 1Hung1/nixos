{ config, ... }:
{
  flake.modules.nixos.system = {
    # set time zone and locale (change if needed)
    time.timeZone = "Asia/Ho_Chi_Minh";
    i18n.defaultLocale = "en_US.UTF-8";

    # set keybooard settings
    services.xserver.xkb = {
      layout = "us,us";
      options = "caps:escape";
    };

    system.stateVersion = config.flake.meta.stateVersion;
  };
}
