{ config, ... }:
{
  flake.modules.nixos.hosts-discord = { inputs, ... }: {
    # import nixcord module
    imports = [ inputs.nixcord.nixosModules.nixcord ];

    # setup and install nixcord and discord phoenix
    programs.nixcord = {
      enable = true;
      user = config.flake.meta.owner.system-name;
      discord.enable = false;
      discord.phoenix = {
        enable = true;
        patch.enable = true;
        sunbird = {
          enable = true;
          config = {
            plugins = {
              clear-urls.enable = true;
              desktop-themes.enable = true;
              fakenitro.enable = true;
              fix-embeds.enable = true;
              message-logger.enable = true;
              no-ads.enable = true;
              no-telemetry.enable = true;
              read-all.enable = true;
              translate.enable = true;
            };
          };
        };
      };
    };
  };
}
