local M = {}

--- Returns the unique elements of a list, sorted in ascending order.
---
--- The elements are either all numbers or all strings. The result is a new
--- list: the input list is not modified.
---
--- Example:
---   unique({5, 3, 5, 2, 3, 3, 9, 0, 123}) --> {0, 2, 3, 5, 9, 123}
---
---@generic T: number|string
---@param list T[]
---@return T[]
function M.unique(list)
  error("not implemented")
end

return M
