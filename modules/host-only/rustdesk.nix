{
  flake.modules.nixos.hosts-rustdesk = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ rustdesk-flutter ];
  };
}
