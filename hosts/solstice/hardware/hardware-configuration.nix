{
  flake.modules.nixos.solstice =
    {
      modulesPath,
      pkgs,
      ...
    }:
    {
      imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

      swapDevices = [
        {
          device = "/dev/mapper/linux-swap";
        }
      ];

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
      hardware.cpu.intel.updateMicrocode = true;
    };
}
