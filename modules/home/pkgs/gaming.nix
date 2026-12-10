{ pkgs, inputs, ... }:

{
  environment.systemPackages = [
    inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.wine-tkg
  ];
  programs.gamemode.enable = true;

}
