{
  flake.modules.nixos.solstice = {
    services.logind.settings.Login = {
      HandleLidSwitch = "ignore";
    };
  };
}
