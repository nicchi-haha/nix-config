{ inputs, ... }: {
  flake.nixosModules.stylix-yuki = { pkgs, ... }: {
    imports = [ inputs.stylix.nixosModules.stylix ];
    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/rose-pine.yaml";
      icons = {
        enable = true;
        package = pkgs.papirus-icon-theme;
        dark = "Papirus-Dark";
        light = "Papirus-Light";
      };
      cursor = {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
        size = 24;
      };
      autoEnable = false;

      fonts.packages = with pkgs; [ noto-fonts noto-fonts-cjk-sans vista-fonts ];
      fonts.sansSerif.name = "Noto Sans";
      fonts.monospace.name = "Consolas";
      fonts.sizes.terminal = 11;
      fonts.sizes.applications = 11;
      fonts.sizes.desktop = 10;
      opacity.terminal = 0.95;
    };
  };

  flake.homeModules.stylix-yuki = { pkgs, ... }: {
    home.packages = with pkgs; [ darkly ];
    stylix = {
      targets = {
        kitty.enable = true;
        neovim.enable = true;
        gtk.enable = true;
        gtk.flatpakSupport.enable = true;
        qt.enable = true;

        kde = {
          enable = true;
          applicationStyle = "darkly";
          decorationTheme = "Darkly";
          decorations = "org.kde.darkly";
          widgetStyle = "Darkly";
          plasmaWorkspacePackage = pkgs.kdePackages.plasma-workspace;
        };
      };
    };

    programs.zsh.autosuggestion.highlight = "fg=15";
  };
}
