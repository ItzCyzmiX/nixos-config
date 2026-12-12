{ config, ... }:

let
  repo = "${config.home.homeDirectory}/nixos-config/dotfiles";
  link = name: config.lib.file.mkOutOfStoreSymlink "${repo}/${name}";
in
{
  xdg.configFile = {
    "kitty".source = link "kitty";
    "nvim".source = link "nvim";
    "fish".source = link "fish";
    "quickshell".source = link "quickshell";

    "hypr/hyprland.lua".source = link "hypr/hyprland.lua";
    "hypr/config".source = link "hypr/config";
    "hypr/hypridle.conf".source = link "hypr/hypridle.conf";
    "hypr/hyprlock.conf".source = link "hypr/hyprlock.conf";
    "hypr/xdph.conf".source = link "hypr/xdph.conf";
  };
}
