{ inputs, self, ... }:

{
  flake.nixosModules.user-yuki = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;

      users.yuki = self.homeModules.yuki;
    };
  };

  flake.homeModules.yuki =
    { config, pkgs, ... }:
    let
      dotfiles = config.lib.file.mkOutOfStoreSymlink ./dots;
    in
    {
      home.username = "yuki";
      home.homeDirectory = "/home/yuki";
      home.stateVersion = "26.05";

      imports = [
        # Desktop
        self.homeModules.hyprland
        self.homeModules.noctalia
        self.homeModules.polkit-agent
        self.homeModules.kitty
        self.homeModules.stylix-yuki

        self.homeModules.common
        self.homeModules.multimedia

        self.homeModules.dev-common
        self.homeModules.nvim
        self.homeModules.zsh
        self.homeModules.starship
        self.homeModules.pro-audio-common
        self.homeModules.yabridge

        self.homeModules.latex
        self.homeModules.office
        self.homeModules.fcitx5

        # Games
        self.homeModules.prismlauncher
      ];

      home.file.".config/noctalia".source = "${dotfiles}/config/noctalia";
      home.file.".config/hypr".source = "${dotfiles}/config/hypr";
      #home.file.".config/kdeglobals".source = "${dotfiles}/config/kdeglobals";
      home.file.".config/autostart/nm-applet.desktop".source =
        "${dotfiles}/config/autostart/nm-applet.desktop";

      programs.firefox.policies = import "${dotfiles}/_ff-policies.nix";

      home.packages = with pkgs; [
        osu-lazer-bin
        sonora
        # anki
      ];
    };
}
