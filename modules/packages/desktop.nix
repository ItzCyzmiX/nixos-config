{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Hyprland ecosystem
    awww
    hypridle
    hyprlock
    hyprshutdown
    mpvpaper
    quickshell
    rofi
    uwsm
    wl-screenrec
    # Terminal and notifications
    kitty
    libnotify
    # Theming
    catppuccin-cursors.mochaDark
    nwg-look
    kdePackages.qt6ct
    qt6Packages.qt6ct
    qt6.qtwayland
    # Files and images
    kdePackages.dolphin
    qimgv
  ];
}
