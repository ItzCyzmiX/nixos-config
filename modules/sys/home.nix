{
  config,
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = { inherit inputs; };

    users.cyzmix = {
      home.username = "cyzmix";
      home.homeDirectory = "/home/cyzmix";
      home.stateVersion = "26.11";

      programs.home-manager.enable = true;
      imports = [
        ../home
      ];
    };
  };
}
