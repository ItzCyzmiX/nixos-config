{ ... }:
{
  programs.home-manager.enable = true;

  home.username = "cyzmix";
  home.homeDirectory = "/home/cyzmix";
  home.stateVersion = "26.11";

  home.sessionPath = [ "$HOME/.local/bin" ];
  imports = [
    ./default.nix
  ];
}
