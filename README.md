# railscasts.nvim

A Neovim/Lua port of the classic Railscasts colorscheme.

Converted from [justincampbell/vim-railscasts](https://github.com/justincampbell/vim-railscasts), which is based on the original [vim-railscasts](https://github.com/jpo/vim-railscasts) by Nick Moffitt, which was inspired by Josh O'Rourke's Vim clone of the Railscast TextMate theme.

## Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  'justincampbell/railscasts.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd([[colorscheme railscasts]])
  end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  'justincampbell/railscasts.nvim',
  config = function()
    vim.cmd([[colorscheme railscasts]])
  end
}
```

### Using [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'justincampbell/railscasts.nvim'
```

Then in your `init.lua` or `init.vim`:

```lua
colorscheme railscasts
```

## Manual Installation

Clone this repository into your Neovim config directory:

```bash
git clone https://github.com/justincampbell/railscasts.nvim \
  ~/.config/nvim/pack/plugins/start/railscasts.nvim
```

## Usage

After installation, activate the colorscheme with:

```lua
vim.cmd([[colorscheme railscasts]])
```

Or in Vimscript:

```vim
colorscheme railscasts
```

## Features

- Full Neovim support with Lua
- True color (GUI) support
- Syntax highlighting for:
  - Ruby (with special handling for Rails patterns)
  - Python
  - XML/HTML
  - Diffs
  - Mail files
  - And more!

## License

WTFPL - See original [vim-railscasts](https://github.com/jpo/vim-railscasts) for details.
