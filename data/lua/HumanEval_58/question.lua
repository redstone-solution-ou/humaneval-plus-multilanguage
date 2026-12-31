local M = {}

--- Returns a new array with the unique elements that appear in both `l1` and
--- `l2`, sorted in ascending order. The elements are numbers or strings.
---
--- Examples:
---   M.common({1, 4, 3, 34, 653, 2, 5}, {5, 7, 1, 5, 9, 653, 121}) --> {1, 5, 653}
---   M.common({5, 3, 2, 8}, {3, 2}) --> {2, 3}
---
---@param l1 (number|string)[]
---@param l2 (number|string)[]
---@return (number|string)[]
function M.common(l1, l2)
  error("not implemented")
end

return M
