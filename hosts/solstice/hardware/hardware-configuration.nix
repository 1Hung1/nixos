{
  flake.modules.nixos.solstice = { pkgs, ... }: {
    # Swap and hibernation setup
    swapDevices = [ { device = "/dev/mapper/linux-swap"; } ];
    boot.resumeDevice = "/dev/mapper/linux-swap";

    # Hardware configuration
    hardware.facter.reportPath = ./facter.json;
    hardware.graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
        vpl-gpu-rt
      ];
    };

    nixpkgs.hostPlatform = "x86_64-linux";
  };
}
