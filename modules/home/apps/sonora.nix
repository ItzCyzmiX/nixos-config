{ inputs, ... }:

{
  # Binary cache settings live in modules/sys/sonora.nix
  imports = [
    inputs.sonora.homeManagerModules.default
  ];

  programs.sonora = {
    enable = true;
    settings = {
      playback.gapless = true;
    };
  };
}
