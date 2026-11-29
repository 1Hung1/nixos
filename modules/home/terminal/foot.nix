{
  flake.modules.homeManager.terminal = {
    # foot terminal settings
    programs.foot.enable = true;

    xdg.configFile."foot/foot.ini".text = ''
      include=~/.config/foot/themes/noctalia

      [main]
      font=JetBrainsMono Nerd Font Mono:size=12
      font-bold=JetBrainsMono Nerd Font Mono:style=Bold:size=12
      font-italic=JetBrainsMono Nerd Font Mono:style=Italic:size=12
      font-bold-italic=JetBrainsMono Nerd Font Mono:style=Bold Italic:size=12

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
