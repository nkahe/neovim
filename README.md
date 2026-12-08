# My Neovim configuration

![Screenshot](images/screenshot.png)

This is my Neovim configuration. [Neovim](https://neovim.io/) is cross-platform, more modern version of classic Vim text editor. Used for editing text, code and markdown. Configuration adds more modern feature set including things like LSP-completion, AI- and VS Code integration, enhances usability, efficiency, appearance and things that suit my workflow.

Plugins are lazy loaded as needed using Lazy.nvim plugin manager. Startup is done under 50 ms. Some configurations are from [LazyVim](https://www.lazyvim.org) distribution which is mentioned in comments. However, it isn't used as a distribution.

## Features

- Neovim options and misc configuration
- Custom key mappings
- Autocommands i.e. code executed at certain events
- User commands
- Lot of plugin configurations
- LSP configuration
- Custom theme and few custom plugins
- Can be used with VSCode using *VSCode Neovim* -extension

## Requirements

Neovim >= 0.11.2 (needs to be built with LuaJIT)
Git >= 2.19.0 (for partial clones support)
a Nerd Font(v3.0 or greater) (optional, but needed to display some icons)
tree-sitter-cli and a C compiler for nvim-treesitter.
curl for blink.cmp (completion engine)
live grep: ripgrep
find files: fd
a terminal or Neovim GUI that support true color and undercurl:
- Neovide
- Konsole / Yakuake ≥ 22.04 (Linux)
- kitty (Linux & Macos)
- alacritty, wezterm, ghostty (Linux, Macos & Windows)
- iterm2 (Macos)

## File Structure

    nvim/
    ├── init.lua                      - Bootstrapping configuration
    ├── after
    │   └── ftplugin                  - Filetype plugins
    │       ├── filetype1.lua
    │       └── **
    └── lua
        ├── config
        │   ├── util                  - Utility functions
        │   ├── autocmds.lua          - Custom autocommands
        │   ├── keymaps.lua           - Key mappings for this config.
        │   ├── shared-keymaps.lua    - Key mappings shared between different Neovim configs.
        │   ├── lazy.lua              - Lazy.nvim plugin manager settings.
        │   ├── options.lua           - Neovim options
        │   ├── commands.lua          - User commands used in command mode.
        │   └── vscode.lua            - Settings used only when running embedded to VSCode.
        └── plugins
            ├── local                 - Local custom plugin
            │   ├── neoceanic/        - Custom colorscheme
            │   ├── **
            │   ├── spec2.lua
            ├── spec1.lua             - Plugin specifications
            ├── **
            └── spec2.lua


## Plugins

- Plugin manager: Lazy.nvim

### Collection of plugins

- [folke/snacks.nvim: 🍿 A collection of QoL plugins for Neovim](https://github.com/folke/snacks.nvim)
- [nvim-mini/mini.nvim: Library of 40+ independent Lua modules improving Neovim experience with minimal effort](https://github.com/nvim-mini/mini.nvim)

### User interface

- Colorscheme: Neoceanic - Custom colorscheme based on NvChad/base46's Oceanic Next.
- Terminal color scheme using KDE Breeze theme colors for embedded terminal.
- BufferLine
- Lualine
- Nvim-web-devicons
- Custom-plugin: Toggle window to center floating position
- Wrapped.nvim

### Editor

- ctrl-g
- Dial
- Flash.nvim
- [FylerOrg/fyler.nvim: edit file system like a buffer with tree view](https://github.com/FylerOrg/fyler.nvim)
- Grug-FAR
- Kitty terminal integration: kitty-navigator.nvim
- Nvim-rip-substitute
- Recover.vim
- snacks.picker
- Trouble
- Vim-insert-append-single-character
- Vim-Suda
- Which-Key

### Syntax parsing

- nvim-treesitter
- nvim-treesitter-textobjects
- ts-comments

### LSP completion and linting

- inc-rename.nvim
- Nvim-lspconfig
- Blink completion engine
- Mason.nvim
- mason-lspconfig.nvim
- mason-tool-installer.nvim

### Version control

- Neogit -git-client
- GitSigns
- CodeDiff
- Snacks.git

### Coding

- conform formatter
- lazydev.nvim
- ts-comments.nvim

### AI

- CodeCompanion
- Copilot.lua
- Copilot-chat

### Markdown and notetaking

- Markview
- Markdown-Plus
- Markdown-preview
- [obsidian-nvim/obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)
- todotxt.nvim
- Wrapwidth
- - Dynamic terminal title for Yakuake terminal.

## License

This configuration is a combination of:
- code derived from the LazyVim project
- my own original configuration

### LazyVim-derived parts

Portions of configurations are based on the LazyVim project, which is licensed under the Apache License 2.0.
Copyright © LazyVim contributors

Those parts remain licensed under the Apache License, Version 2.0.
See the LICENSE file or https://www.apache.org/licenses/LICENSE-2.0 for details.

### My own configuration

All other parts of this repository that are not derived from LazyVim are released into the public domain. You may use, modify, and redistribute them without restriction.
