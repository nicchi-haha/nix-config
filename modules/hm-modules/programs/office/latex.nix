{
  flake.homeModules.latex = { pkgs, ... }: {
    home.packages = with pkgs; [
      texliveFull
      typst
    ];

    xdg.configFile."latexmk/latexmkrc".text = ''
      $pdf_mode = 4;
      $aux_dir = 'aux_files';
      $out_dir = 'output';
      $pdf_previewer = 'start zathura';
    '';
  };
}
