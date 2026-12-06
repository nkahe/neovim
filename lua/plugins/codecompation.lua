
-- olimorris/codecompanion.nvim: AI Coding, Vim Style
-- https://github.com/olimorris/codecompanion.nvim

return {
  "olimorris/codecompanion.nvim",
  enabled = true,
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "zbirenbaum/copilot.lua",
    --   dependencies = {
    --     "copilotlsp-nvim/copilot-lsp", -- (optional) for NES functionality
    -- },

    -- bugs in Nvim 0.13
    -- "franco-ruggeri/codecompanion-spinner.nvim",
  },
  opts = {
    adapters = {
      acp = {
        codex = function()
          return require("codecompanion.adapters").extend("codex", {
            defaults = {
              auth_method = "chat-gpt", -- Can be "api-key" or "chat-gpt"
            },
            -- env = { OPENAI_API_KEY = "my-api-key" },
          })
        end,
      },
    }, -- adapters

    display = {
      action_palette = { provider = "snacks" }
    },
    -- extensions = {
    --     spinner = {},
    -- },

    interactions = {
      chat = {
          adapter = "copilot_acp",
          -- Chat works with "copilot" only if "model" is set instead of "auto". Doesn't
          -- mange to edit files so use ACP instead.
          -- adapter = "copilot",
          -- model = "auto"
          -- model = "gpt-4.1"
          -- model = "gpt-4o"
        -- {
        --   name = "codex",
        --   model = "auto"
        -- },
        -- adapter = {
        --   name = "ollama",
        --   model = "qwen2.5:7b-instruct", -- "codex", "gemini_cli", "opencode", "claude_code"
        -- },
        sessions = {
          enabled = true,
          autosave = true,
          continuous_save = true,
          save_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "codecompanion", "sessions"),
        },
        slash_commands = {
          ["file"] = {
            opts = {
              provider = "snacks",
            },
          },
          ["buffer"] = {
            opts = {
              provider = "snacks",
            },
          },
          ["help"] = {
            opts = {
              provider = "snacks",
            },
          },
        },
      },
    },

    rules = {
      opts = {
        chat = {
          -- Includes Claude etc. instruction files by default which confused
          -- local model.
          enabled = false,
        },
      },
    },
  },
  cmd = {
    "CodeCompanion",
    "CodeCompanionActions",
    "CodeCompanionChat",
    "CodeCompanionCodeReview",
  },
  keys = {
    { "<leader>aa", "<cmd>CodeCompanionActions<cr>", mode = "n", desc = "Action palette" },
    { "<leader>aa", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "Add to chat" },
    { "<leader>ac", "<cmd>CodeCompanionChat<cr>", mode = "n", desc = "Chat with CodeCompanion" },
    { "<leader>at", "<cmd>CodeCompanionChat Toggle<cr>", mode = "n", desc = "Toggle chat" },
    { "<leader>ar", "<cmd>CodeCompanionCodeReview<cr>", mode = "n", desc = "Review code" },
  }

}
