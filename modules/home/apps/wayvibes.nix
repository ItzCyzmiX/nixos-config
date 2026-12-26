# home.nix
{ inputs, ... }: {
  imports = [
    inputs.wayvibes.nixosModules.default
  ];

  services = {
    wayvibes = {
      enable = true;
      soundpack = "/home/cyzmix/wayvibes/soundpacks/nkcream - Omer Merchant/nkcream - Copy/";
      volume = 5;
    };
  };
}
