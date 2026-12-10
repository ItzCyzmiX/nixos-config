{ pkgs, ... }:

{
  # Lets Dolphin find applications outside of a Plasma session.
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
}
