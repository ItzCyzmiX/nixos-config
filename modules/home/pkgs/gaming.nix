{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.umu-launcher
    (pkgs.bottles.override { removeWarningPopup = true; })
    # inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.wine-tkg
  ];
  programs.gamemode.enable = true;

}
