{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    btop
    fastfetch
    jq
    pulseaudio # CLI tools like pactl
    starship
    unzip
    wget
  ];
}
