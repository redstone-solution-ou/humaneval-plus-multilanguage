local M = {}

--- Check whether any two numbers in the given list are closer to each other
--- than the given threshold.
---
--- Examples:
---   M.has_close_elements({1.0, 2.0, 3.0}, 0.5) --> false
---   M.has_close_elements({1.0, 2.8, 3.0, 4.0, 5.0, 2.0}, 0.3) --> true
---
---@param numbers number[]
---@param threshold number
---@return boolean
function M.has_close_elements(numbers, threshold)
  for i = 1, #numbers - 1 do
    for j = i + 1, #numbers do
      if math.abs(numbers[i] - numbers[j]) < threshold then
        return true
      end
    end
  end
  return false
end

return M
