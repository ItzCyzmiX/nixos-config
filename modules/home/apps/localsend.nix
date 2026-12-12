{ pkgs, ... }:

{
  # Firewall port lives in modules/sys/localsend.nix
  home.packages = [ pkgs.localsend ];
}
