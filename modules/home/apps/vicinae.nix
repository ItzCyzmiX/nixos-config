{
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.vicinae.homeManagerModules.default ];

  programs.vicinae = {
    enable = true;
    package = pkgs.vicinae;
    systemd = {
      enable = true;
      autoStart = true;
    };
    settings = {
      faviconService = "twenty";
      font.normal = {
        size = 11;
        normal = "Inter Nerd Font";
      };
      theme.dark.name = "vicinae-dark";
      rootSearch.searchFiles = false;
      closeOnFocusLoss = false;
      pop_to_root_on_close = true;
      launcher_window = {
        opacity = 1.0;
        client_side_decorations.rounding = 0;
        layer_shell.enabled = false;
      };
      tray.enabled = false;
    };
    extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
      nix
    ];
  };
}
