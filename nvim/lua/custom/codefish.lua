-- codefish — the nvim pair agent.
--
-- The pair panel is codefish's default bottom drawer: full width x 12 lines,
-- toggleterm-style. <leader>p toggles it (mapped in init.lua alongside the
-- terminal's <leader>`), <leader>pa asks. `height` is the only knob here.
local M = {}

function M.setup()
  require('codefish').setup {
    keys = true,
    height = 12,
  }
end

return M
