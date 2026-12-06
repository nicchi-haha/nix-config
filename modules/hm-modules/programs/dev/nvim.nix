{
  flake.homeModules.nvim = { lib, pkgs, ... }: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = true;

      plugins = with pkgs.vimPlugins; [
        nvim-lspconfig
        blink-cmp
        conform-nvim
        auto-save-nvim
        vimtex
        typst-preview-nvim
      ];

      initLua =
        let
          vimConfig = ''
            vim.opt.mouse = "a"

            vim.opt.expandtab = true
            vim.opt.smartindent = true
            vim.opt.tabstop = 2
            vim.opt.shiftwidth = 2

            vim.opt.clipboard = "unnamedplus"

            vim.opt.number = true

            vim.diagnostic.config({ virtual_text = false, virtual_lines = { current_line = true }, }) 
          '';

          lsp = ''
            vim.lsp.enable({
              'nixd',
              'html',
              'cssls',
              'tailwindcss',
              'texlab',
              'tinymist',
              'vtsls'
            })
          '';

          blink = ''
            require('blink.cmp').setup({
              keymap = { preset = 'enter' },

              completion = { documentation = { auto_show = true } }
            })
          '';

          conform = ''
            require('conform').setup({
              formatters_by_ft = {
                html = { "prettier" },
                nix = { "nixfmt" },
                tex = { "latexindent" },
                typst = { "typstyle" },
                typescript = { "prettier" },
                json = { "prettier" },
                javascript = { "prettier" },
                javascriptreact = { "prettier" }
              },
            })
          '';

          autosave = ''
            require('auto-save').setup({
              enabled = false,
            })
          '';

          vimtex = ''
            vim.g.vimtex_view_method = "zathura"
          '';

          typst-preview = ''
            require('typst-preview').setup({
              dependencies_bin = {
                tinymist = 'tinymist'
              }
            })
          '';

          keymap = lib.mkAfter ''
            vim.keymap.set("n", "<leader>cf", require("conform").format)
            vim.keymap.set("n", "<leader>n", "<cmd>ASToggle<CR>", {})
          '';
        in
        lib.mkMerge [
          vimConfig
          lsp
          blink
          conform
          autosave
          keymap
          typst-preview
          vimtex
        ];

      extraPackages = with pkgs; [
        nixd
        vscode-html-languageserver
        vscode-css-languageserver
        tailwindcss-language-server
        texlab
        tinymist
        typescript
        vtsls

        # Formatters
        prettier
        nixfmt
        texlivePackages.latexindent
        typstyle
      ];
    };
  };
}
