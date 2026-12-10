# Host-specific settings for "cyx". Everything reusable lives in ../../modules.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  networking.hostName = "cyx";

  # Keep this at the release used for the initial installation.
  system.stateVersion = "26.11";
}
