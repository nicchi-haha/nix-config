{ moduleWithSystem, ... }:

{
  # Sonora is merged, waiting for nixos-unstable to update
  # TODO: Remove sonora flake input and cachix once it arrives in nixos-unstable
  flake.homeModules.sonora = moduleWithSystem (
    { inputs', pkgs, ... }: {
      home.packages = [
        inputs'.sonora.packages.default
        # pkgs.sonora
      ];
    }
  );
}
