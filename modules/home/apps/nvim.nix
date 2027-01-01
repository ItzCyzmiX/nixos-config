{ pkgs, inputs, ... }: {
  imports = [ inputs.lazyvim.homeManagerModules.default ];
  programs.lazyvim = {
    enable = true;
    extras = {
      lang.nix.enable = true;
      lang.rust.enable = true;
      lang.clangd.enable = true;
      lang.go.enable = true;
    };
    extraPackages = with pkgs; [
      nixd
      golangci-lint
      nixfmt
      gopls
    ];
    treesitterParsers = with pkgs.vimPlugins.nvim-treesitter.grammarPlugins; [
      cpp
    ];

    config = {
      options = ''
        vim.opt.relativenumber = false
      '';
    };
    plugins = {
      dashboard = inputs.lazyvim.lib.lazyConfig {
        plugin = "folke/snacks.nvim";
        opts.dashboard = {
          preset.header = builtins.readFile ./ascii.txt;
          sections = [
            { section = "header"; }
          ];
        };
      };
      colorscheme = ''
        return {
          {
            "wnkz/monoglow.nvim",
            lazy = false,
            priority = 1000,
            opts = {
             on_colors = function(colors)
                colors.glow = "#fd1b7c"
              end,
            },
          },
          {
          "LazyVim/LazyVim",
            opts = {
              colorscheme = "monoglow-lack"
            },
          },
        }
      '';
    };
  };
}
