{
  flake.modules.nixos.solstice = {
    boot.initrd.luks.devices."cryptroot" = {
      device = "/dev/nvme0n1p2";
      crypttabExtraOpts = [
        "tpm2-device=auto"
      ];
    };
  };
}
