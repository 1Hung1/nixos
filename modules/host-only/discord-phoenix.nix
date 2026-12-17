{ config, ... }:
{
  flake.modules.nixos.hosts-discord = { inputs, ... }: {
    # import nixcord module
    imports = [ inputs.nixcord.nixosModules.nixcord ];

    # setup and install nixcord and discord phoenix
    programs.nixcord = {
      enable = true;
      user = config.flake.meta.owner.system-name;
      discord.electron.enable = false;
      discord.phoenix = {
        enable = true;
        clientMod = "equicord";
      };
      config.plugins.equicordPhoenix = {
        betterSessions.enable = true;
        betterSettings.enable = true;
        betterYouTubeEmbeds.enable = true;
        consoleJanitor.enable = true;
        crashHandler.enable = true;
        clearUrls.enable = true;
        dearrow.enable = true;
        fakeNitro.enable = true;
        fixImagesQuality.enable = true;
        forceOwnerCrown.enable = true;
        fullSearchContext.enable = true;
        messageLogger.enable = true;
        messageLoggerEnhanced.enable = true;
        normalizeMessageLinks.enable = true;
        noTypingAnimation.enable = true;
        permissionsViewer.enable = true;
        previewMessage.enable = true;
        reactErrorDecoder.enable = true;
        readAllNotificationsButton.enable = true;
        relationshipNotifier.enable = true;
        searchFix.enable = true;
        serverInfo.enable = true;
        shikiCodeblocks.enable = true;
        showHiddenChannels.enable = true;
        showHiddenThings.enable = true;
        showTimeoutDuration.enable = true;
        translate.enable = true;
        translatePlus.enable = true;
        typingIndicator.enable = true;
        typingTweaks.enable = true;
        validReply.enable = true;
        validUser.enable = true;
        viewIcons.enable = true;
      };
    };
  };
}
