{
  flake.modules.nixos.programs-nix-ld = { pkgs, ... }: {
    # Enable nix-ld
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        wayland
        mesa
        vulkan-loader
        alsa-lib
        libxkbcommon
        libpulseaudio
        libx11
        libva
        pipewire
      ];
    };
  };
}
