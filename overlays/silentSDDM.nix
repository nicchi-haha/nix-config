{ inputs, ... }: {
  flake.nixosModules.silentSDDM = { pkgs, ... }: {
    imports = [ inputs.silentSDDM.nixosModules.default ];
    programs.silentSDDM = {
      enable = true;
      theme = "silvia";
      wayland = {
        enable = true;
        compositor = "kwin";
      };

      backgrounds = {
        akari = ../wallpapers/125269756_p0.png;
        shimeji = ../wallpapers/124285991_p0-edit.png;
      };

      settings = {
        General = {
          enable-animations = true;
        };
        LoginScreen = {
          background = "124285991_p0-edit.png";
          blur = 50;
        };
        LockScreen = {
          background = "124285991_p0-edit.png";
          blur = 0;
          saturation = 0;
        };
      };
    };

    services.displayManager.sddm.settings = {
      Theme = {
        CursorTheme = "Adwaita";
        CursorSize = 24;
      };
    };

    environment.systemPackages = with pkgs; [ adwaita-icon-theme ];
  };
}
