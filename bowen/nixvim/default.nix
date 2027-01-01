{ pkgs, ... }:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    globals.mapleader = " ";

    colorschemes.tokyonight = {
      enable = true;
      settings.style = "night";
    };

    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
      smartindent = true;
    };

    plugins = {
      nvim-autopairs.enable = true;
      wakatime.enable = true;

      lsp = {
        enable = true;

        servers = {
          nixd.enable = true;
          lua_ls.enable = true;
        };
      };

      gitsigns = {
        enable = true;
        settings.current_line_blame = true;
      };

      telescope = {
        enable = true;

        keymaps = {
          "<leader>sf" = {
            action = "find_files";
            options.desc = "Search Files";
          };
          "<leader>sg" = {
            action = "live_grep";
            options.desc = "Search by Grep (Live)";
          };
        };

        extensions.fzf-native.enable = true;
      };

      treesitter = {
        enable = true;
        nixGrammars = true;
        settings = {
          indent.enable = true;
          highlight.enable = true;
        };
      };

      neo-tree = {
        enable = true;
        settings = {
          closeIfLastWindow = true;
          window.width = 40;
        };
      };

    };

    keymaps = [
      {
        mode = "n";
        key = "\\";
        action = "<cmd>Neotree toggle<cr>";
        options.desc = "Toggle File Explorer";
      }

      {
        mode = "n";
        key = "gd";
        action = "<cmd>lua vim.lsp.buf.definition()<cr>";
        options.desc = "Go to Definition";
      }
      {
        mode = "n";
        key = "K";
        action = "<cmd>lua vim.lsp.buf.hover()<cr>";
        options.desc = "LSP Hover";
      }

      {
        mode = "n";
        key = "<leader>f";
        action = "<cmd>lua vim.lsp.buf.format()<cr>";
        options.desc = "Format Document";
      }

      {
        mode = "n";
        key = "<leader><leader>";
        action = "<cmd>lua require('telescope.builtin').buffers()<cr>";
        options.desc = "Open Buffers";
      }

      {
        mode = "n";
        key = "<leader>rn";
        action = "<cmd>lua vim.lsp.buf.rename()<cr>";
        options.desc = "Rename Variable";
      }

      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>noh<cr>";
        options.desc = "Clear highlights";
      }

      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w>h";
        options.desc = "Go to Left Window";
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w>j";
        options.desc = "Go to Lower Window";
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w>k";
        options.desc = "Go to Upper Window";
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w>l";
        options.desc = "Go to Right Window";
      }
    ];

    extraPackages = with pkgs; [
      ripgrep
      nixfmt
    ];

  };
}
