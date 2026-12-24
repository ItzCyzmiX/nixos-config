{ inputs, ... }: {
  nix.settings = {
    substituters = [
      "https://nix-gaming.cachix.org"
      "https://cache.nixos.org"
      "https://sonora.cachix.org"

    ];

    trusted-public-keys = [
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="

    ];
  };
  nixpkgs = {
    overlays = [ inputs.spotx-nix.overlays.default ];
  };
}
