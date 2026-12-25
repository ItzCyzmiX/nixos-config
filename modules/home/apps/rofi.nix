{ pkgs, ... }:
let
  rofi-cliphist = pkgs.writeShellScriptBin "rofi-cliphist" ''
    if [ -z "$1" ]; then
      cliphist list
    else
      cliphist decode <<<"$1" | wl-copy
    fi
  '';
in
{
  home.packages = [ rofi-cliphist ];
  programs.rofi = {
    enable = true;
    theme = ./themes/ash-and-bone.rasi;

  };
}
