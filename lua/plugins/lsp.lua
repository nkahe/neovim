
-- LSP settings.

-- Enable LSP server: add server name to opts.servers with config or just set true.
-- Those servers are always installed, enabled and configured when opening file that
-- supports them.
--
-- Add non-server LSP tools like linters: add name to ensure_installed.
--
-- Keymaps defined later on Snacks.

return {
  "neovim/nvim-lspconfig",
  enabled = true,
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    'saghen/blink.cmp',
    {
      -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
      -- used for completion, annotations and signatures of Neovim apis.
      "folke/lazydev.nvim",
      ft = "lua",
      opts = {
        library = {
          "lazy.nvim",
          -- Load luvit types when the `vim.uv` word is found
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          { path = "snacks.nvim", words = { "Snacks" } },
        },
      },
    },
    { "mason-org/mason.nvim",
      opts = {
        -- Make different Nvim configs use same language servers.
        install_root_dir = vim.fn.expand("~/.local/share/nvim/mason"),
      },
    },
    "mason-org/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- "nvim-mini/mini.nvim"  -- if want to use mini.completion.
    -- Autoformatting
    "stevearc/conform.nvim",
  },
  -- NOTE: Just setting true installs and enables.
  -- Configure but don't autoinstall: manual_install = true.
  -- Use LSP server name, not language name. Names can be searched with Mason.
  opts = {
    servers = {
      bashls = true,
      lua_ls = {
        settings = {
          Lua = {
            -- Recognizes "require" etc.
            runtime = { version = 'LuaJIT' },
            -- Make LSP to know about global vim variable.
            diagnostics = {
              globals = { "vim" },
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true),
              ignoreDir = { "node_modules", ".git", "build", ".cache" },
              -- or
              -- checkThirdParty = false,
            }
          },
        },
      },
      -- Currently not in use.
      -- basedpyright = {
      --   settings = {
      --     basedpyright = {
      --       analysis = {
      --         --  tells basedpyright to auto-detect the .venv in the project root,
      --         --  so it will find uv-installed packages for type checking. 
      --         autoSearchPaths = true,
      --         useLibraryCodeForTypes = false,
      --       },
      --     },
      --   },
      -- },
      pyright = {
        settings = {
          python = {
            analysis = {
              -- diagnosticSeverityOverrides = {
              diagnosticMode = "workspace",
              -- add common directories (like src, project root, etc.) to import resolution.
              autoSearchPaths = true,
              -- Only rely on stubs.
              useLibraryCodeForTypes = false,
              extraPaths = { "./src" },
              -- LibreOffice UNO modules (com.sun.star.*) are provided at runtime.
              diagnosticSeverityOverrides = {
                reportMissingImports = "none",
                reportMissingModuleSource = "none",
              },
            },
          },
        },
      }, -- pyright
      ruff = true,
      ts_ls = true,
    } --servers
  }, -- opts

  config = function(_, opts)
    -- Non-LSP tools which are always installed but nothing else done with them.
    local ensure_installed = {
      "stylua",
    }

    local servers_to_install = vim.tbl_filter(
      function(key)
        local t = opts.servers[key]
        if type(t) == "table" then
          return not t.manual_install
        else
          return t
        end
      end, vim.tbl_keys(opts.servers)
    )

    vim.list_extend(ensure_installed, servers_to_install)
    require("mason-tool-installer").setup({
      ensure_installed = ensure_installed,
      auto_update = true
    })

    -- If using mini.completion instead of Blink.
    -- capabilities = function()
    --   local MiniCompletion = require("mini.completion")
    --   return MiniCompletion.get_lsp_capabilities()
    -- end

    -- local MiniCompletion = require("mini.completion")
    -- local capabilities = MiniCompletion.get_lsp_capabilities()
    local blink_capabilities = require('blink.cmp').get_lsp_capabilities()

    -- Set global capabilities for all LSP servers
    vim.lsp.config("*", { capabilities = blink_capabilities, })

    -- Configure and enable each LSP server
    for name, config in pairs(opts.servers) do
      if config == true then
        config = {}
      end

      -- Only call vim.lsp.config if there are server-specific settings.
      if next(config) ~= nil then
        -- Remove manual_install flag as it's not an LSP config field.
        local lsp_config = vim.tbl_deep_extend("force", {}, config)
        lsp_config.manual_install = nil
        vim.lsp.config(name, lsp_config)
      end

      vim.lsp.enable(name)
    end

    --  This function gets run when an LSP attaches to a particular buffer.
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
      callback = function(event)
        local client = assert(
          vim.lsp.get_client_by_id(event.data.client_id), "must have valid client"
        )

        local settings = opts.servers[client.name]
        if type(settings) ~= "table" then
          settings = {}
        end

        -- Set keymap for current buffer.
        local map = function(mode, lhs, rhs, opts)
          opts.buffer = event.buf
          vim.keymap.set(mode, lhs, rhs, opts)
        end

        -- Some LSP mappings.
        -- 
        -- Many  mappings are in snacks.lua and 'gd' is in keymaps.lua since
        -- it supports ctags too.
        map("n", "<leader>cl", function() Snacks.picker.lsp_config() end, { desc = "Lsp Info" })
        -- Mapped with mini.basics
        -- map("n", "gr", vim.lsp.buf.references, { desc = "References", nowait = true })
        -- map("n", "gI", vim.lsp.buf.implementation, { desc = "Goto Implementation" })
        -- vim.keymap.set("n", "gT", vim.lsp.buf.type_definition, { buffer = 0 })
        -- -- TODO: mappings from g?
        -- map("n", "gD", vim.lsp.buf.declaration, { desc = "Goto Declaration" })
        -- map("n", "K", function() return vim.lsp.buf.hover() end, { desc = "Hover" })
        -- map("n", "gK", function() return vim.lsp.buf.signature_help() end, { desc = "Signature Help" })
        map("n", "ct", vim.lsp.buf.type_definition, { desc = "Goto T[y]pe Definition" })
        map("i", "<c-k>", function() return vim.lsp.buf.signature_help() end, { desc = "Signature Help" })
        map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
        map({ "n", "x" }, "<leader>cc", vim.lsp.codelens.run, { desc = "Run Codelens" })
        map("n", "<leader>cC", function() vim.lsp.codelens.enable(true) end, { desc = "Refresh Codelens" })
        map("n", "<leader>cR", function() Snacks.rename.rename_file() end, { desc = "Rename File" })
        map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename" })
        -- map("n", "<leader>cA", LazyVim.lsp.action.source, { desc = "Source Action" })

        map("n", "<a-n>", function() Snacks.words.jump(vim.v.count1, true) end, {
          desc = "Next Reference",
          silent = true,
          callback = function() return Snacks.words.is_enabled() end,
        })

        map("n", "<a-p>", function() Snacks.words.jump(-vim.v.count1, true) end, {
          desc = "Prev Reference",
          silent = true,
          callback = function() return Snacks.words.is_enabled() end,
        })

        -- Detach LSP from buffer
        map("n", "<leader>cD", function()
          for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
            vim.lsp.buf_detach_client(0, client.id)
          end
          vim.notify("LSP detached from current buffer", vim.log.levels.INFO)
        end, { desc = "Detach LSP from buffer" })

      end,
    })  -- vim.api.nvim_create_autocmd

  end -- config
}
