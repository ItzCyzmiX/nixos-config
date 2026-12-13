{ ... }:
{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting
    '';

    shellAliases = {
      "zed" = "zeditor";
      "record" = "$HOME/.local/bin/record";
    };
  };
}
