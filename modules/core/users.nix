{ pkgs, ... }:

{
  users.users.cyzmix = {
    isNormalUser = true;
    description = "CyzmiX";
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };
}
