local M = {}

--- Returns a new list that has the same values as `list` at the even positions
--- (2, 4, 6, ...), while its values at the odd positions (1, 3, 5, ...) are the
--- values of the odd positions of `list`, sorted in ascending order.
---
--- Positions are the usual 1-based Lua positions. The name of the function comes
--- from 0-based indexing, where the sorted positions are the even ones
--- (0, 2, 4, ...). The input list is not modified.
---
--- Examples:
---   M.sort_even({1, 2, 3})     --> {1, 2, 3}
---   M.sort_even({5, 6, 3, 4})  --> {3, 6, 5, 4}
---
---@param list number[]
---@return number[]
function M.sort_even(list)
  error("not implemented")
end

return M
