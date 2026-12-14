{ pkgs, ... }: {
  environment.systemPackages = [
    pkgs.fluxer-bin
  ];
}
