{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    nwg-look
    kdePackages.qt6ct
    qt6Packages.qt6ct
    qt6.qtwayland
  ];
}
