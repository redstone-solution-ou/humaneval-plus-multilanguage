local M = {}

--- Return true if all numbers in the list `numbers` are below `threshold`.
---
--- Examples:
---   M.below_threshold({1, 2, 4, 10}, 100) --> true
---   M.below_threshold({1, 20, 4, 10}, 5)  --> false
---
---@param numbers number[]
---@param threshold integer
---@return boolean
function M.below_threshold(numbers, threshold)
  for _, number in ipairs(numbers) do
    if number >= threshold then
      return false
    end
  end
  return true
end

return M
