{
  flake.modules.nixos.boot = { pkgs, ... }: {
    boot = {
      # Use latest kernel and set kernel cmdline
      kernelPackages = pkgs.linuxPackages_latest;
      kernelParams = [
        "loglevel=4"
        "udev.log-priority=4"
        "threadirqs"
        "nowatchdog"
        "usbcore.autosuspend=1"

        # Intel iGPU kernel args
        "i915.enable_psr=1"
        "i915.enable_fbc=1"
        "i915.enable_dc=2"
      ];
    };
  };
}
