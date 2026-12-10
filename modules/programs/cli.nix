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
  };
}
