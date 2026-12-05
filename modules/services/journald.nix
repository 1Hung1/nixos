{
  flake.modules.nixos.services-journald = {
    services.journald.settings.Journal = {
      SystemMaxUse = "75M";
      SystemKeepFree = "1G";
      RuntimeMaxUse = "40M";
      MaxRetentionSec = "7day";
    };
  };
}
