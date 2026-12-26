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
            "mellow-theme/mellow.nvim",
            lazy = false,
            priority = 1000,
          },
          {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "mellow"
            },
          },
        }
      '';
    };
  };
}
