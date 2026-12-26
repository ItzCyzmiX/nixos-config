{ pkgs, ... }:
{
  xdg.configFile."kitty/themes/ash-and-bone.conf" = {
    source = ./themes/ash-and-bone.conf;
    force = true;
  };

  programs.kitty = {
    enable = true;
    package = pkgs.kitty;

    settings = {
      enable_audio_bell = false;
      font_size = 22;
      window_padding_width = 18;
      cursor_trail = 1;
      background_opacity = 0.67;
    };

    extraConfig = "include themes/ash-and-bone.conf";

  };
}
