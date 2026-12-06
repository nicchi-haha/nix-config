{
  flake.nixosModules.cache = {
    nix.settings = {
      substituters = [
        "https://cache.nixos-cuda.org"
        "https://sonora.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
      ];
    };
  };
}
