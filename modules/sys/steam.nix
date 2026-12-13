{ pkgs, inputs, ... }: {
  imports = [
    inputs.nix-gaming.nixosModules.platformOptimizations
    inputs.nix-crab.nixosModules.default
  ];

  programs = {
    gamemode.enable = true;
    steam = {
      enable = true;

      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = false;
      extraCompatPackages = [ pkgs.proton-ge-bin ];

      platformOptimizations.enable = true;

      extraPackages = with pkgs; [
        libkrb5
        keyutils
      ];
    };

  };

  programs.nix-crab = {
    slssteam-moon.enable = true;
    cloudredirect = {
      enable = true;
      moon.enable = true;
    };
  };
}
