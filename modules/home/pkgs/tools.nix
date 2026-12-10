{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wl-screenrec
    libnotify
    btop
    fastfetch
    jq
    pulseaudio
    starship
    unzip
    wget
    grim
    slurp
    wl-clipboard
    hyprpicker
  ];
}
