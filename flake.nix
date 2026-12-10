{
  description = "cyx";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs =
    { self, nixpkgs }:
    {
      nixosConfigurations.cyx = nixpkgs.lib.nixosSystem {
        modules = [ ./hosts/cyx ];
      };
    };
}
