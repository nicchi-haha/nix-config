{
  flake.nixosModules.gdm = {
    services.displayManager.gdm.enable = true;
  };

  flake.nixosModules.ly = {
    services.displayManager.ly = {
      enable = true;
      settings = {
        session_log = ".local/state/ly-session.log";
      };
    };
  };

  flake.nixosModules.plasma-login-manager = {
    services.displayManager.plasma-login-manager.enable = true;
  };

  flake.nixosModules.sddm = # Requires relative path for wallpaper
    { pkgs, ... }:
    let
      sddm-astronaut =
        (pkgs.sddm-astronaut.override {
          embeddedTheme = "japanese_aesthetic";
          themeConfig = {
            Background = "Backgrounds/.wallpaper-login.png";
            Font = "Noto Sans";
          };
        }).overrideAttrs
          (oldAttrs: {
            installPhase = oldAttrs.installPhase + ''
              chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds
              cp ${../../../wallpapers/124285991_p0-edit.png} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/.wallpaper-login.png
            '';
          });
    in
    {
      environment.systemPackages = [
        sddm-astronaut
        pkgs.adwaita-icon-theme # Cursor theme
      ];
      services.displayManager.sddm = {
        enable = true;
        theme = "sddm-astronaut-theme";
        wayland.enable = true;
        wayland.compositor = "kwin";
        extraPackages = [ sddm-astronaut ];

        settings = {
          Theme = {
            CursorTheme = "Adwaita";
            CursorSize = 24;
          };
        };
      };
    };
}
