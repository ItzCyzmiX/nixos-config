{ pkgs, ... }:

{
  # programs.hyprland (NixOS-only) now lives in modules/sys/hyprland.nix
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.variables = [ "--all" ];
    package = null;
    portalPackage = null;
  };

  home.packages = with pkgs; [
    # Hyprland ecosystem
    awww
    hypridle
    hyprlock
    hyprshutdown
    mpvpaper
    quickshell

    # Files and images
    kdePackages.dolphin
    qimgv
  ];
}
