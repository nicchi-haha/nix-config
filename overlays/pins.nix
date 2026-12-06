{ moduleWithSystem, inputs, ... }:
{
  flake.nixosModules.pins = moduleWithSystem (
    { system, ... }:
    let
      pkgs-stable = import inputs.nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixpkgs.overlays = [
        (self: super: {
          discord = pkgs-stable.discord;
        })
      ];
    }
  );
}
