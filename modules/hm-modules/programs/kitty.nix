{
  flake.homeModules.kitty = {
    programs.kitty = {
      enable = true;
      settings = {
        enable_audio_bell = "no";
        confirm_os_window_close = 0;
        dynamic_background_opacity = "yes";
        hide_window_decorations = "yes";
      };
    };
  };
}
