{
  flake.modules.nixos.programs-cli = { pkgs, ... }: {
    # System programs/executables go here
    environment.systemPackages = with pkgs; [
      btop
      wget
      curl
      git
      fastfetch
    ];
    programs.zsh.enable = true;

    # Disable documentation
    documentation = {
      nixos.enable = false;
      enable = false;
    };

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
      ];
    };

    # Enable appimage-run for AppImage support
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
