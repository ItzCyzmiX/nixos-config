{ pkgs, ... }:

{

  # Lets Dolphin find applications outside of a Plasma session.
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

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

    # Cursor
    catppuccin-cursors.mochaDark

    # Files and images
    kdePackages.dolphin
    qimgv
  ];
}
