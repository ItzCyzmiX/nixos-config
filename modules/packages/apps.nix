{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (discord.override {
      withVencord = true;
      withOpenASAR = true;
    })
    lutris
    vlc
  ];
}
