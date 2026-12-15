{
  flake.homeModules.prismlauncher =
    { pkgs, ... }:
    let
      prismlauncher = (
        pkgs.prismlauncher.override {
          jdks = with pkgs; [ temurin-jre-bin-25 ];
        }
      );
    in
    {
      home.packages = [
        prismlauncher
      ];
    };
}
