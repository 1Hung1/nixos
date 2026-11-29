{
  flake.modules.nixos.hosts-minimal-firmware =
    { pkgs, ... }:
    let
      minimalLinuxFirmware = pkgs.runCommand "linux-firmware-minimal" { } ''
        mkdir -p $out/lib/firmware/i915
        mkdir -p $out/lib/firmware/mediatek

        cp ${pkgs.linux-firmware}/lib/firmware/i915/adlp_dmc.bin \
          $out/lib/firmware/i915/

        cp ${pkgs.linux-firmware}/lib/firmware/i915/adlp_guc_70.bin \
          $out/lib/firmware/i915/

        cp ${pkgs.linux-firmware}/lib/firmware/i915/tgl_huc.bin \
          $out/lib/firmware/i915/

        cp ${pkgs.linux-firmware}/lib/firmware/mediatek/WIFI_MT7902_patch_mcu_1_1_hdr.bin \
          $out/lib/firmware/mediatek/

        cp ${pkgs.linux-firmware}/lib/firmware/mediatek/WIFI_RAM_CODE_MT7902_1.bin \
          $out/lib/firmware/mediatek/

        cp ${pkgs.linux-firmware}/lib/firmware/mediatek/BT_RAM_CODE_MT7902_1_1_hdr.bin \
          $out/lib/firmware/mediatek/
      '';
    in
    {
      hardware.enableRedistributableFirmware = false;
      hardware.wirelessRegulatoryDatabase = true;

      hardware.firmware = [
        minimalLinuxFirmware
        pkgs.sof-firmware
        pkgs.ipw2200-firmware
        pkgs.rtl8192su-firmware
        pkgs.rt5677-firmware
        pkgs.rtl8761b-firmware
        pkgs.zd1211fw
        pkgs.alsa-firmware
        pkgs.libreelec-dvb-firmware
      ];
    };
}
