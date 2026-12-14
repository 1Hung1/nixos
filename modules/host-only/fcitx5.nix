{
  flake.modules.homeManager.hosts-fcitx5 = { pkgs, ... }: {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5.addons = with pkgs; [
        qt6Packages.fcitx5-unikey
        fcitx5-gtk
      ];
    };
    programs.umbriel.settings = {
      general.autostart = [ "fcitx5" ];
      environment = {
        QT_IM_MODULE = "wayland;fcitx5";
        XMODIFIERS = "@im=fcitx";
        GTK_IM_MODULE = "fcitx";
      };
    };
  };
}
