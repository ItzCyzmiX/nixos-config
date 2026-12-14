{ pkgs, ... }:

{
  # programs.hyprland (NixOS-only) now lives in modules/sys/hyprland.nix
  wayland.windowManager.hyprland = {
    enable = true;
    systemd = {
      enable = false;
      variables = [ "--all" ];
    };
    package = null;
    portalPackage = null;
  };

  home.packages = with pkgs; [
    # Hyprland ecosystem
    awww
    hypridle
    hyprlock
    hyprshutdown
    quickshell

    # Files and images
    nautilus
    qimgv
  ];

}
