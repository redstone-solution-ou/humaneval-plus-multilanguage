local M = {}

--- Returns the 2nd smallest element of a list of integers.
--- Equal elements count only once.
--- Returns nil if there is no such element.
---
--- Examples:
---   next_smallest({1, 2, 3, 4, 5}) == 2
---   next_smallest({5, 1, 4, 3, 2}) == 2
---   next_smallest({}) == nil
---   next_smallest({1, 1}) == nil
---
---@param numbers integer[]
---@return integer|nil
function M.next_smallest(numbers)
  error("not implemented")
end

return M
