local M = {}

--- Return the maximum element of a list of numbers.
---
--- Examples:
---   max_element({1, 2, 3}) --> 3
---   max_element({5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}) --> 123
---
---@param numbers number[] a non-empty list of integers or floats
---@return number
function M.max_element(numbers)
  local max = numbers[1]
  for i = 2, #numbers do
    if numbers[i] > max then
      max = numbers[i]
    end
  end
  return max
end

return M
