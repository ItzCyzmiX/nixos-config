{ ... }: {
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };
  # for Nautilus
  services.gvfs.enable = true;
  programs.dconf.enable = true;
}
