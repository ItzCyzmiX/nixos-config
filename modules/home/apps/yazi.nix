{ ... }:

{

  programs.yazi.enable = true;

  xdg.mimeApps = {
    enable = true;
    defaultApplications."inode/directory" = "yazi.desktop";
  };
}
