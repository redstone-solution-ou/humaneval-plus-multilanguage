local M = {}

--- From a given list of integers, generate a list of the rolling maximum
--- element found until the given moment in the sequence.
---
--- Examples:
---   rolling_max({1, 2, 3, 2, 3, 4, 2}) --> {1, 2, 3, 3, 3, 4, 4}
---
---@param numbers integer[]
---@return integer[]
function M.rolling_max(numbers)
  local result = {}
  local running_max = numbers[1]
  for i, n in ipairs(numbers) do
    if n > running_max then
      running_max = n
    end
    result[i] = running_max
  end
  return result
end

return M
