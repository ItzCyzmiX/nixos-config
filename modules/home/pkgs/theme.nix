{ pkgs, ... }:
{
  home.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.catppuccin-cursors.mochaDark;
    name = "catppuccin-mocha-dark-cursors";
    size = 26;
  };

  home.packages = with pkgs; [
    nwg-look
    kdePackages.qt6ct
    qt6Packages.qt6ct
    qt6.qtwayland
  ];
}
