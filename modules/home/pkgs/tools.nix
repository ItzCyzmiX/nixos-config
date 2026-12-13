{ pkgs, ... }:

{
  home.packages = with pkgs; [
    xwayland-satellite
    wl-screenrec
    libnotify
    btop
    fastfetch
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
