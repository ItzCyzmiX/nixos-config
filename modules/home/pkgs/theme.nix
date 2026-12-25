{
  pkgs,
  inputs,
  config,
  ...
}:
let
  vague-gtk = pkgs.stdenvNoCC.mkDerivation {
    pname = "vague-gtk";
    version = "unstable";
    src = inputs.vague-gtk-src;

    dontBuild = true;
    installPhase = ''
      mkdir -p $out/share/themes/Vague
      cp -r Vague/. $out/share/themes/Vague/
    '';
  };
in
{
  gtk = {
    enable = true;
    theme = {
      name = "Vague";
      package = vague-gtk;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  # Required for GTK 4
  xdg.configFile."gtk-4.0/gtk.css".source = "${vague-gtk}/share/themes/Vague/gtk-4.0/gtk.css";

  # Ensure no settings are overridden
  xdg.configFile."gtk-3.0/settings.ini".force = true;
  xdg.configFile."gtk-4.0/settings.ini".force = true;

  # Ensures Wayland/Hyprland apps respect dark mode and theme name
  dconf.settings."org/gnome/desktop/interface" = {
    gtk-theme = "Vague";
    color-scheme = "prefer-dark";
  };

  home.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };

  # https://wiki.hypr.land/useful-utilities/uwsm/?utm_source=chatgpt.com#nixos-uwsm
  xdg.configFile."uwsm/env".source =
    "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh";

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.catppuccin-cursors.mochaDark;
    name = "catppuccin-mocha-dark-cursors";
    size = 28;
  };

  home.packages = with pkgs; [
    nwg-look
    qt6Packages.qt6ct
    qt6.qtwayland
  ];
}
