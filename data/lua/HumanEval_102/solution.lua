local M = {}

--- Returns the biggest even integer in the inclusive range [x, y].
--- If there is no such number, returns -1.
---
--- Examples:
---   choose_num(12, 15) --> 14
---   choose_num(13, 12) --> -1
---
---@param x integer a positive integer, the lower bound of the range
---@param y integer a positive integer, the upper bound of the range
---@return integer
function M.choose_num(x, y)
  local largest_even = y - y % 2
  if largest_even < x then
    return -1
  end
  return largest_even
end

return M
