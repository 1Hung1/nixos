{
  flake.modules.homeManager.terminal = {
    # foot terminal settings
    programs.foot = {
      enable = true;
      server = {
        enable = true;
        systemdTarget = "graphical-session.target";
      };
    };

    xdg.configFile."foot/foot.ini".text = ''
      include=~/.config/foot/themes/noctalia

      [main]
      font=Lilex Nerd Font Mono:size=12
      font-bold=Lilex Nerd Font Mono:style=Bold:size=12
      font-italic=Lilex Nerd Font Mono:style=Italic:size=12
      font-bold-italic=Lilex Nerd Font Mono:style=Bold Italic:size=12

      [cursor]
      style=block
      blink=no

      [csd]
      preferred=server

      [colors-dark]
      alpha=0.65
      blur=yes
    '';
  };
}
