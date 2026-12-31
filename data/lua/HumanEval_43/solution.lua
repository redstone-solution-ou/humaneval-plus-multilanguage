local M = {}

--- Reports whether two distinct elements of a list of integers sum to zero.
--- Elements are distinct when they are at different positions in the list.
---
--- Examples:
---   M.pairs_sum_to_zero({1, 3, 5, 0})         --> false
---   M.pairs_sum_to_zero({1, 3, -2, 1})        --> false
---   M.pairs_sum_to_zero({1, 2, 3, 7})         --> false
---   M.pairs_sum_to_zero({2, 4, -5, 3, 5, 7})  --> true
---   M.pairs_sum_to_zero({1})                  --> false
---
---@param numbers integer[]
---@return boolean
function M.pairs_sum_to_zero(numbers)
  local seen = {}
  for _, n in ipairs(numbers) do
    if seen[-n] then
      return true
    end
    seen[n] = true
  end
  return false
end

return M
