## clipboard问题

通过ssh连接到远程服务器，在`tmux`中使用`neovim`时无法复制文本到本机系统。

```vim
" 1) tmux设置
" set -s set-clipboard on

" 2) nvim设置

" 最简单的配置
let g:clipboard='osc52'

set clipboard=unnamedplus   " 可选
augroup highlight_yank
    autocmd!
    au TextYankPost * silent! lua vim.highlight.on_yank { higroup='IncSearch', timeout=200 }
augroup END

" 更复杂的配置
" :h osc52
vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
    ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
  },
  paste = {
    ['+'] = nil,
    ['*'] = nil,
  },
}
```

## 兼容本机，tmux，ssh的配置

```lua
local is_wsl = vim.fn.has("wsl") == 1
local is_ssh = vim.env.SSH_CONNECTION ~= nil
local is_tmux = vim.env.TMUX ~= nil

if is_wsl or is_ssh then
  if is_tmux then
    vim.g.clipboard = "osc52"
  else
    local osc52 = require("vim.ui.clipboard.osc52")

    local function paste_internal()
      return {
        vim.fn.getreg('"', 1, true),
        vim.fn.getregtype('"'),
      }
    end

    vim.g.clipboard = {
      name = "OSC 52 (copy only)",
      copy = {
        ["+"] = osc52.copy("+"),
        ["*"] = osc52.copy("*"),
      },
      paste = {
        ["+"] = paste_internal,
        ["*"] = paste_internal,
      },
    }
  end
end

vim.opt.clipboard = "unnamedplus"
```
