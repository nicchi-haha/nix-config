{
  flake.nixosModules.plasma = { pkgs, ... }: {
    # KDE makes me angry!! Where does my fonts go??
    services.desktopManager.plasma6.enable = true;
    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      aurorae
      plasma-browser-integration
      ark
      elisa
      gwenview
      okular
      kate
      ktexteditor
      khelpcenter
      dolphin
      baloo-widgets
      dolphin-plugins
      spectacle
      krdp
    ];

    programs.kde-pim.enable = false;
    services.power-profiles-daemon.enable = false;
  };
}
