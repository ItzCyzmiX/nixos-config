{ inputs, ... }: {
  imports = [
    inputs.nix-crab.nixosModules.default
  ];

  programs.nix-crab = {
    slssteam-moon.enable = true;

    cloudredirect = {
      enable = true;
      moon.enable = true;
    };
  };

}
