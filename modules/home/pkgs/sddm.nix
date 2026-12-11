{ inputs, ... }:

{
  imports = [ inputs.silentSDDM.nixosModules.default ];

  programs.silentSDDM = {
    enable = true;
    wayland.enable = true;
    theme = "default";
    backgrounds = {
      "buildingsjp" = ../../../assets/wallpapers/buildingsjp.jpg;
    };
    profileIcons = {
      "cyzmix" = ../../../assets/pfp.png;
    };
    settings = {
      "LoginScreen.LoginArea.Avatar" = {
        shape = "circle";
      };
      "LoginScreen" = {
        background = "buildingsjp.jpg";
      };
      "LockScreen" = {
        background = "buildingsjp.jpg";
      };
    };

  };
}
