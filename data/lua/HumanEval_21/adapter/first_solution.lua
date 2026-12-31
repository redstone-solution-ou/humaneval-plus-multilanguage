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
  local min, max = numbers[1], numbers[1]
  for _, x in ipairs(numbers) do
    if x < min then min = x end
    if x > max then max = x end
  end

  local range = max - min
  local result = {}
  for i, x in ipairs(numbers) do
    result[i] = (x - min) / range
  end
  return result
end

return M
