{ pkgs, ... }:
{
  xdg.configFile."kitty/themes/monoglow.conf" = {
    source = ./themes/monoglow.conf;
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
      background_opacity = 0.9;
    };

    extraConfig = "include themes/monoglow.conf";

  };
}
