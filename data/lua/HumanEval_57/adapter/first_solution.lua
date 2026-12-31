local M = {}

--- Return true if the list elements are monotonically increasing or decreasing.
---
--- Examples:
---   M.monotonic({1, 2, 4, 20})  --> true
---   M.monotonic({1, 20, 4, 10}) --> false
---   M.monotonic({4, 1, 0, -10}) --> true
---
---@param numbers number[]
---@return boolean
function M.monotonic(numbers)
  local increasing, decreasing = true, true
  for i = 2, #numbers do
    if numbers[i] < numbers[i - 1] then
      increasing = false
    elseif numbers[i] > numbers[i - 1] then
      decreasing = false
    end
  end
  return increasing or decreasing
end

return M
