{ pkgs, inputs, ... }:

{
  # System side of Hyprland; user config is in modules/home/pkgs/desktop.nix
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  environment.systemPackages = [ pkgs.uwsm ];
}
