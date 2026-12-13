{ inputs, ... }: {
  imports = [
    inputs.nix-crab.homeModules.default
  ];

  programs.nix-crab = {
    luatools.enable = true;
    slssteam.manageConfig = true;
    cloudredirect.moon.enable = true;
  };
}
