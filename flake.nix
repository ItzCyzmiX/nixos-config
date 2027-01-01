{
  description = "cyx";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sonora = {
      url = "github:sonorahq/sonora/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-gaming.url = "github:fufexan/nix-gaming";

    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # fixed by nuexq
    nix-crab.url = "path:/home/cyzmix/nix-crab";

    vague-gtk-src = {
      url = "github:vague-theme/vague-gtk";
      flake = false;
    };
    lazyvim.url = "github:pfassina/lazyvim-nix";

    bar = {
      url = "git+https://tangled.org/cyzmix.tngl.sh/bar";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cordial = {
      url = "git+https://github.com/luohoa97/cordial";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      username = "cyzmix";
    in
    {
      nixosConfigurations.cyx = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs username; };
        modules = [ ./hosts/cyx ];
      };

      homeConfigurations."cyzmix@cyx" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };
        extraSpecialArgs = { inherit inputs username; };
        modules = [ ./modules/home/home.nix ];
      };
    };
}
