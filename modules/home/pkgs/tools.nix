{ pkgs, ... }:

{
  home.packages = with pkgs; [
    xwayland-satellite
    wl-screenrec
    libnotify
    btop
    jq
    pulseaudio
    unzip
    wget
    grim
    slurp
    wl-clipboard
    hyprpicker
  ];
}
