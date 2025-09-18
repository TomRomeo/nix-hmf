{
  pkgs,
  ...
}:
{
  vim = {
    options = {
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
    };
    theme = {
      enable = true;
      name = "rose-pine";
      style = "moon";
    };
    lsp.enable = true;
    keymaps = [
      {
        key = "<leader>ff";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope find_files<CR>";
        desc = "Find files with names";
      }
      {
        key = "<K>";
        mode = "n";
        silent = true;
        action = "<cmd>vim.lsp.buf.hover<CR>";
        desc = "Go to Definition";
      }
      {
        key = "gd";
        mode = "n";
        silent = true;
        action = "<cmd>lua vim.lsp.buf.definition()<CR>";
        desc = "Go to Definition";
      }
      {
        key = "<leader>ca";
        mode = "n";
        silent = true;
        action = "<cmd>lua vim.lsp.buf.code_action()<CR>";
        desc = "LSP Code Action";
      }
    ];
    statusline.lualine.enable = true;
    # autocomplete.nvim-cmp = {
    #   enable = true;
    # };
    autocomplete.blink-cmp = {
      enable = true;
      setupOpts = {
        keymap.preset = "default";
        sources.default = [ "lsp" ];
        completion = {
          trigger.show_on_insert = true;
          list.selection.preselect = false;
        };
        cmdline.completion.list.selection.preselect = false;
      };
    };
    languages = {
      enableTreesitter = true;
      go.enable = true;
      nix = {
        enable = true;
        format.enable = true;
        lsp = {
          server = "nixd";
          options = {
            "home-manager" = {
              expr = "(builtins.getFlake (\"git+file://\" + toString ./.)).homeConfigurations.tom.options";
            };
          };
        };
      };
    };
    telescope = {
      enable = true;
      extensions = [
        {
          name = "fzf";
          packages = [pkgs.vimPlugins.telescope-fzf-native-nvim];
          setup = {fzf = {fuzzy = true;};};
        }
      ];
    };
  };
}
