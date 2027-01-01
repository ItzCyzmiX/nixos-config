{ ... }:

{

  programs.tmux = {
    enable = true;
    mouse = true;
    baseIndex = 1;
    extraConfig = ''
      # transparent bar
      set -g status-style "bg=default,fg=#6b6b6b"

      # windows
      set -g window-status-style "bg=default,fg=#6b6b6b"
      set -g window-status-current-style "bg=default,fg=#e0e0e0,bold"

      # session name
      set -g status-left-style "bg=default,fg=#a8a8a8,bold"

      # pane borders
      set -g pane-border-style "fg=#333333"
      set -g pane-active-border-style "fg=#a8a8a8"

      # messages and copy-mode selection
      set -g message-style "bg=default,fg=#e0e0e0"
      set -g mode-style "bg=#333333,fg=#e0e0e0"

      set -g status-position top
      set -g status-right ""

    '';
  };
}
