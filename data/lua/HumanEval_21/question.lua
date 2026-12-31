local M = {}

--- Given a list of numbers (of at least two elements), apply a linear transform
--- to that list, such that the smallest number becomes 0 and the largest
--- becomes 1. Returns a new list.
---
--- Example:
---   M.rescale_to_unit({1.0, 2.0, 3.0, 4.0, 5.0}) --> {0.0, 0.25, 0.5, 0.75, 1.0}
---
---@param numbers number[]
---@return number[]
function M.rescale_to_unit(numbers)
  error("not implemented")
end

return M
