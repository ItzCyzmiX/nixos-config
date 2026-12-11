{ ... }:

{
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    pd.enable = true;
    settings = {
      TLP_AUTO_SWITCH = 1;
      TLP_PROFILE_AC = "BAL";
      TLP_PROFILE_BAT = "SAV";
      START_CHARGE_THRESH_BAT0 = 75;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
  };
  services.upower.enable = true;
}
