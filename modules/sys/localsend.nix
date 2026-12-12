{ ... }:

{
  # LocalSend's default port (the package itself is in modules/home/apps/localsend.nix)
  networking.firewall = {
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
  };
}
