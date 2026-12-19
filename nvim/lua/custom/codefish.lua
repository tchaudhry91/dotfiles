-- codefish — the nvim pair agent.
--
-- Placement is intentionally left to codefish's default for now (a left
-- vsplit at `width`). We'll revisit the panel UX (float vs sidebar) after
-- trying it.
local M = {}

function M.setup()
  require('codefish').setup {
    keys = true,
    width = 45,
  }
end

return M
