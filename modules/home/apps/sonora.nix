{ inputs, ... }:
{

  imports = [
    inputs.sonora.nixosModules.default
  ];

  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://sonora.cachix.org"
    ];

    trusted-public-keys = [
      "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
    ];
  };

  programs.sonora = {
    enable = true;
    settings = {
      playback.gapless = true;
    };
  };
}
