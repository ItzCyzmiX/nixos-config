{ ... }:
{
  home.username = "cyzmix";
  home.homeDirectory = "/home/cyzmix";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  imports = [
    ./default.nix
  ];
}
