{ pkgs, ... }:
{
  xdg.configFile."kitty/themes/vague.conf" = {
    source = ./themes/vague.conf;
    force = true;
  };

  programs.kitty = {
    enable = true;
    package = pkgs.kitty;

    settings = {
      enable_audio_bell = false;
      font_size = 20;
      window_padding_width = 18;
      cursor_trail = 1;
      background_opacity = 0.76;
    };

    extraConfig = "include themes/vague.conf";

  };
}
