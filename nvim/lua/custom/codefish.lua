-- codefish — the nvim pair agent.
--
-- My layout: the left column is shared by nvim-tree (top) and the codefish
-- panel (bottom), so switching between them never moves the split. If the tree
-- is not visible, fall back to codefish's default left vsplit.
local M = {}

function M.setup()
  require('codefish').setup {
    keys = true,
    width = 45,
    height = 12,
    open = function(buf)
      local ok, tree = pcall(require, 'nvim-tree.view')
      if ok and tree.is_visible() then
        local tree_win = tree.get_winnr()
        if tree_win and vim.api.nvim_win_is_valid(tree_win) then
          vim.api.nvim_set_current_win(tree_win)
          vim.cmd 'belowright split'
          local win = vim.api.nvim_get_current_win()
          vim.api.nvim_win_set_buf(win, buf)
          vim.api.nvim_win_set_height(win, 12)
          vim.wo[win].number = false
          vim.wo[win].relativenumber = false
          vim.wo[win].signcolumn = 'no'
          vim.wo[win].list = false
          vim.wo[win].wrap = true
          vim.wo[win].linebreak = true
          return win
        end
      end
      return nil -- let codefish use its default placement
    end,
  }
end

return M
