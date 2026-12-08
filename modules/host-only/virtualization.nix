{ config, ... }:
{
  flake.modules.nixos.hosts-virt = { ... }: {
    # Add our user to libvirtd group
    users.groups.libvirtd.members = [ config.flake.meta.owner.system-name ];

    # Enable libvirtd and virt-manager
    virtualisation.libvirtd = {
      enable = true;
      enableKVM = true;
    };
    programs.virt-manager.enable = true;

    # Enable copy and paste between host and guest
    services.spice-vdagentd.enable = true;
  };
}
