{
  pkgs,
  lib,
  ...
}: {
  vim = {
    viAlias = true;
    vimAlias = false;

    options = {
      mouse = "a";
      shiftwidth = 2;
      tabstop = 2;
      showmode = false;
    };
    searchCase = "smart";
    undoFile.enable = true;

    treesitter.enable = true;
    lazy.enable = false;
    autopairs.nvim-autopairs.enable = true;

    theme = {
      enable = true;
      name = "gruvbox";
      style = "dark";
    };

    extraPlugins = {
      auto-dark-mode-nvim = {
        package = pkgs.vimPlugins.auto-dark-mode-nvim;
        setup = "require('auto-dark-mode').setup {}";
      };
      diagflow-nvim = {
        package = pkgs.vimPlugins.diagflow-nvim;
        setup = "require('diagflow').setup({
        show_borders = true,
        })";
      };
    };

    binds.whichKey = {
      enable = true;
    };
    statusline.lualine.enable = true;

    snippets.luasnip.enable = true;
    autocomplete.blink-cmp = {
      enable = true;
      mappings = {
        confirm = "<C-y>";
        close = "<C-e>";
        next = "<Tab>";
        previous = "<S-Tab>";
      };
    };

    session.nvim-session-manager = {
      enable = true;
      setupOpts.autoload_mode = "CurrentDir";
    };

    lsp = {
      enable = true;
      formatOnSave = true;
      inlayHints.enable = true;
      lspconfig.enable = true;
      servers = {
        luau-lsp = {
          cmd = lib.mkDefault [
            (lib.getExe pkgs.luau-lsp)
            "lsp"
          ];
          filetypes = ["luau"];
          root_markers = [
            ".git"
            ".luaurc"
          ];
          settings.luau-lsp = {
            types.definitionFiles = ["noctalia.d.luau"];
          };
        };
      };
    };

    visuals = {
      nvim-web-devicons.enable = true;
      fidget-nvim.enable = true;
    };

    notes.todo-comments.enable = true;

    ui = {
      borders.enable = true;
      # Temporary workaround for NotAShelf/nvf#1894 (nvim 0.13 removed msg.msg.timeout & msg.cmd.height from ui2)
      ui2.enable = false;
    };
    luaConfigRC.ui2-workaround =
      /*
      lua
      */
      ''
        vim.opt.messagesopt:append({ 'maxheight:50', 'timeout:4000' })
        require('vim._core.ui2').enable({
          enable = true,
          msg = {
            dialog = { height = 0.5 },
            msg = { height = 0.5 },
            pager = { height = 1 },
            targets = 'cmd',
          },
        })
      '';

    vendoredKeymaps.enable = false;

    clipboard = {
      enable = true;
      providers.wl-copy.enable = true;
      registers = "unnamedplus";
    };

    diagnostics = {
      enable = true;
      nvim-lint.enable = true;
    };

    debugger = {
      nvim-dap = {
        enable = true;
        ui.enable = true;
      };
    };

    utility = {
      images.image-nvim = {
        enable = true;
        setupOpts.backend = "kitty";
      };
      motion = {
        leap = {
          enable = true;
          mappings = {
            leapBackwardTill = "<leader>sX";
            leapBackwardTo = "<leader>sS";
            leapForwardTill = "<leader>sx";
            leapForwardTo = "<leader>ss";
          };
        };
      };
    };

    terminal.toggleterm = {
      enable = true;
      mappings.open = "<c-t>";
      setupOpts.direction = "float";
    };

    languages = {
      enableExtraDiagnostics = true;
      enableFormat = true;
      enableTreesitter = true;

      nix = {
        enable = true;
        lsp.servers = ["nixd"];
      };
      rust = {
        enable = true;
        format.enable = true;
      };
      typescript.enable = true;
      fish.enable = true;
      elixir.enable = true;
      bash.enable = true;
      go.enable = true;
      make.enable = true;
      env.enable = true;
      html = {
        enable = true;
        format.type = ["prettier"];
      };
      json.enable = true;
      just.enable = true;
      lua.enable = true;
      markdown.enable = true;
      python.enable = true;
      # sql.enable = true;
      css.enable = true;
      toml.enable = true;
      clang.enable = true;
    };

    binds.whichKey.register = lib.mkForce {
      "<leader>s" = "[S]earch";
    };
    telescope = {
      enable = true;
      extensions = [
        {
          name = "fzf";
          packages = [pkgs.vimPlugins.telescope-fzf-native-nvim];
          setup.fzf.fuzzy = true;
        }
      ];
      setupOpts = {
        defaults.color_devicons = true;
        pickers.find_files.mappings = {
          i."<C-h>" = lib.generators.mkLuaInline "function() _G.toggle_telescope_hidden() end";
          n."<C-h>" = lib.generators.mkLuaInline "function() _G.toggle_telescope_hidden() end";
        };
      };
      mappings = {
        findFiles = "<leader>f";
        diagnostics = "<leader>sd";
        liveGrep = "<leader>sg";
        helpTags = "<leader>sh";
        open = "<leader>so";
      };
    };
    luaConfigRC.telescope-hidden =
      /*
      lua
      */
      ''
        function _G.toggle_telescope_hidden()
          local actions_state = require('telescope.actions.state')
          local picker = actions_state.get_current_picker()
          vim.g.telescope_hidden = not vim.g.telescope_hidden
          local opts = {
            prompt_title = vim.g.telescope_hidden and 'Find Files (hidden)' or 'Find Files',
            default_text = actions_state.get_current_line(),
          }
          if picker and picker.cwd then
            opts.cwd = picker.cwd
          end
          if vim.g.telescope_hidden then
            local base_cmd = (require('telescope.config').pickers.find_files or {}).find_command
            local cmd = type(base_cmd) == 'table' and vim.deepcopy(base_cmd) or { 'fd', '--type', 'file' }
            vim.list_extend(cmd, { '--hidden', '--no-ignore' })
            for _, dir in ipairs({ '.git', '.devenv', '.direnv', '.cache', 'node_modules', 'dist', 'build', 'target', 'result', '.mypy_cache' }) do
              vim.list_extend(cmd, { '--exclude', dir })
            end
            opts.find_command = cmd
          end
          require('telescope.builtin').find_files(opts)
        end
      '';
    comments.comment-nvim = {
      enable = true;
      mappings.toggleSelectedLine = "<leader>c";
      mappings.toggleCurrentLine = "<leader>c";
    };
    keymaps = [
      {
        key = "<leader>q";
        mode = "n";
        silent = true;
        action = ":Telescope quickfix<CR>";
      }
      {
        key = "grd";
        mode = "n";
        action = ":Telescope lsp_definitions<CR>";
      }
      {
        key = "grr";
        mode = "n";
        action = ":Telescope lsp_references<CR>";
      }
      {
        key = "grs";
        mode = "n";
        action = ":Telescope lsp_document_symbols<CR>";
      }
      {
        key = "<Esc>";
        mode = "n";
        action = ":nohlsearch<CR>";
      }
      {
        key = "<leader>d";
        mode = "n";
        action = ":lua vim.diagnostic.open_float()<CR>";
      }
    ];
  };
}
