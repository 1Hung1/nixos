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
              always-expand-roles.enable = true;
              clear-urls.enable = true;
              dearrow.enable = true;
              disable-call-idle.enable = true;
              desktop-themes.enable = true;
              fakenitro.enable = true;
              emoji-spam.enable = true;
              fix-embeds.enable = true;
              gif-provider-switcher.enable = true;
              hide-composer-buttons.enable = true;
              message-logger.enable = true;
              member-count.enable = true;
              message-latency.enable = true;
              no-accidental-calls.enable = true;
              no-ads.enable = true;
              no-f1.enable = true;
              no-telemetry.enable = true;
              permissions-viewer.enable = true;
              read-all.enable = true;
              platform-indicators.enable = true;
              relationship-notifier.enable = true;
              scroll-speed-fix.enable = true;
              session-notifier.enable = true;
              show-timeout-duration.enable = true;
              show-me-your-name.enable = true;
              translate.enable = true;
              valid-user.enable = true;
              view-icons.enable = true;
              voice-indicator.enable = true;
            };
          };
        };
      };
    };
  };
}
