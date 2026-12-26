{ ... }: {
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt6ct";

    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    NIXOS_OZONE_WL = "1";
  };
  # for Nautilus
  services.gvfs.enable = true;
  programs.dconf.enable = true;
}
