
return {
  "olimorris/codecompanion.nvim",
  enabled = true,
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "franco-ruggeri/codecompanion-spinner.nvim",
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

    },

    display = {
      action_palette = { provider = "snacks" }
    },

    extensions = {
        spinner = {},
    },

    interactions = {
      chat = {
        adapter = {
          name = "copilot",
          -- Setting model to "auto" didn't work.
          model = "gpt-4.1"
          -- model = "gpt-4o"
        },
        -- adapter = {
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
