{
  flake.modules.nixos.hosts-waydroid = {pkgs, ...}: {
    virtualization.waydroid = {
      enable = true;
      package = pkgs.waydroid-nftables;
    };

    # Enable clipboard sharing
    environment.systemPackages = [pkgs.wl-clipboard];
  };
}
