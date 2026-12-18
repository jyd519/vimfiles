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
