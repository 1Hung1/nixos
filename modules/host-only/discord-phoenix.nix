{ config, ... }:
{
  flake.modules.nixos.hosts-discord = { inputs, ... }: {
    # import nixcord module
    imports = [ inputs.nixcord.nixosModules.nixcord ];

    # add discord phoenix to the allowed unfree packages list
    # nixpkgs.config.allowUnfreePackages = [ "discord-phoenix" ];

    # setup and install nixcord and discord phoeni
    programs.nixcord = {
      enable = true;
      user = config.flake.meta.owner.system-name;

      # Phoenix + Sunbird is the only client we want; don't install regular
      # Discord (and don't trip the "no Vencord/Equicord" warning).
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
