{
  flake.modules.nixos.programs-cli = { pkgs, ... }: {
    # System programs/executables go here
    environment.systemPackages = with pkgs; [
      helix
      btop
      wget
      curl
      git
      fastfetch
    ];
    programs.zsh.enable = true;
  };
}
