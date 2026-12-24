{ pkgs, inputs, ... }: {
  imports = [ inputs.lazyvim.homeManagerModules.default ];
  programs.lazyvim = {
    enable = true;
    extras = {
      lang.nix.enable = true;
      lang.rust.enable = true;
    };
    extraPackages = with pkgs; [
      nixd
      nixfmt
    ];
    config = {
      options = ''
        vim.opt.relativenumber = false
      '';
    };
    plugins = {
      colorscheme = ''
        return {
          {
            "vague-theme/vague.nvim",
            lazy = false,
            priority = 1000,
            opts = { 
              transparent = true,
            },
          },
         {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "vague",
            },
          },
        }
      '';
    };
  };
}
