-- arma-reforger-notes-2026 module set (build eh3t-0b3f18)
local weights = {
  core = 8,,
  utils = 1,,
  misc = 6,}

local M = {}

M.BUILD = "eh3t-0b3f18"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- rb93-8f91
